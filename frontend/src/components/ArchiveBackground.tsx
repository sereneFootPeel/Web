import { useEffect, useRef } from 'react'
import * as THREE from 'three'
import { RoomEnvironment } from 'three/addons/environments/RoomEnvironment.js'
import { columnStrength, idleWave, settlingWave } from '../rhine/motion'
import { onDenied } from '../archiveTone'

const COLUMN_SPACING = 5.2
const ROW_SPACING = 0.62
const LANES = Array.from({ length: 13 }, (_, index) => index - 3)
const ROW_START = -24
const ROW_END = 44

// 开场镜头在 shot = 29.1、detail = 0 时已经停稳：
// yaw 59°、elevation 19°、距离 140、垂直跨度 7.33。
const AIM = new THREE.Vector3(-1.091, -0.045, 0.481)
const DISTANCE = 140
const BASE_SPAN = 7.33
const YAW = THREE.MathUtils.degToRad(59)
const ELEVATION = THREE.MathUtils.degToRad(19)

const KEY_LENGTH = 5
const KEY_HEIGHT = 3.7
const KEY_DEPTH = 0.4
const KEY_HEAD = 1.85
const KEY_TAIL_DEPTH = 0.22

function createKeyGeometry(inset = 0) {
  const straight = KEY_DEPTH / 2 - inset
  const steppedHead = -KEY_DEPTH / 2 + inset
  const steppedTail = KEY_DEPTH / 2 - KEY_TAIL_DEPTH + inset
  const front = -KEY_LENGTH / 2 + inset
  const back = KEY_LENGTH / 2 - inset
  const step = -KEY_LENGTH / 2 + KEY_HEAD
  const shape = new THREE.Shape()
  shape.moveTo(front, steppedHead)
  shape.lineTo(inset > 0 ? step - inset : step, steppedHead)
  shape.lineTo(inset > 0 ? step + inset : step, steppedTail)
  shape.lineTo(back, steppedTail)
  shape.lineTo(back, straight)
  shape.lineTo(front, straight)
  shape.closePath()
  const lift = inset > 0 ? inset : 0
  const geometry = new THREE.ExtrudeGeometry(shape, {
    depth: KEY_HEIGHT - lift * 2,
    bevelEnabled: inset === 0,
    bevelThickness: 0.012,
    bevelSize: 0.012,
    bevelSegments: 1,
  })
  geometry.rotateX(-Math.PI / 2)
  geometry.translate(0, lift, 0.04)
  return geometry
}

function tintByHeight(material: THREE.Material, shade: { value: number }) {
  material.onBeforeCompile = (shader: {
    vertexShader: string
    fragmentShader: string
    uniforms: Record<string, { value: unknown }>
  }) => {
    shader.uniforms.uShade = shade
    shader.vertexShader = `varying float vPanelHeight;\n${shader.vertexShader}`
    shader.vertexShader = shader.vertexShader.replace(
      '#include <begin_vertex>',
      '#include <begin_vertex>\nvPanelHeight = position.y / 3.7;',
    )
    shader.fragmentShader = `uniform float uShade;\nvarying float vPanelHeight;\n${shader.fragmentShader}`
    shader.fragmentShader = shader.fragmentShader.replace(
      '#include <color_fragment>',
      '#include <color_fragment>\ndiffuseColor.rgb *= mix(vec3(0.68, 0.56, 0.44), vec3(1.0, 0.98, 0.94), smoothstep(0.1, 1.0, vPanelHeight));',
    )
    shader.fragmentShader = shader.fragmentShader.replace(
      '#include <emissivemap_fragment>',
      `#include <emissivemap_fragment>
       float fromBelow = pow(1.0 - clamp(vPanelHeight, 0.0, 1.0), 1.85);
       totalEmissiveRadiance += vec3(1.15, 0.18, 0.07) * uShade * fromBelow;`,
    )
  }
}

const IDLE_AMP = 0.22
const ACTIVE_AMP = 0.925
const IDLE_SPEED = 0.42
const ACTIVE_SPEED = 1.9 * (10 / 9)

function restHeight(row: number, lane: number, time: number) {
  return settlingWave(row - 12, 26.56) * columnStrength(lane, 2) + idleWave(row, lane, time)
}

/**
 * 连续的浪。phase 只往前走，幅度变化不会把档案盒瞬移到新位置。
 * 相邻 lane 的波峰要错开大约四格：多行一起晃时如果峰谷对齐，画面会同时落到波峰上，看起来像突然变平。
 */
function waveShape(row: number, lane: number, phase: number) {
  const along = row + lane * 4
  const primary = Math.sin(along * 0.5 + phase)
  const secondary = Math.sin(along * 0.31 - phase * 0.67 + 1.3)
  return primary * 0.75 + secondary * 0.25
}

/** 镜头里越靠右，这个值越大。由画面投影粗略拟合。 */
function screenRight(row: number, lane: number) {
  return row * 0.086 + lane * 0.44
}

const HOLD_SECONDS = 2.1
/**
 * 收回时长。曲线用匀速线性（见 fadeCurve）：整段斜率一致，没有任何一段比别处陡，
 * 所以不会出现“前面不动、某一刻突然塌下去”。时间拉长，整体更缓。
 */
const FADE_SECONDS = 4.5
/** 同时在晃的几行，开始收回的时间至少错开这么多，避免一起塌下去。 */
const RELEASE_STAGGER = 0.9
const MAX_HOLD_SECONDS = 7
const RISE_RATE = 3.4
/**
 * 屏幕投影：固定 lane、变化 row ≈ 水平横行；固定 row、变化 lane ≈ 斜向纵列。
 * 因此“一行”必须锁 lane。幅度只平滑靠拢目标，不能把 spread/能量瞬间打回 0。
 * 全部的行都可以被抽到。
 */
const DEFAULT_WAVE_LANES = [...LANES]
const WAVE_KEY = '__archiveWaveV2'
const WAVE_STORAGE_KEY = 'archive-wave-v2'

type LaneWave = {
  phase: number
  /** 当前幅度 0..1 */
  level: number
  /** 1=升起并保持，0=按缓动曲线收回 */
  target: number
  holdLeft: number
  /** 开始收回那一刻的幅度 */
  fadeFrom: number
  fadeLeft: number
}

type WaveRuntime = {
  idlePhase: number
  lanePhases: Map<number, number>
  waves: Map<number, LaneWave>
  waveLanes: number[]
  lastStep: number
  lastTrigger: number
  lastPersist: number
}

function emptyRuntime(): WaveRuntime {
  return {
    idlePhase: 0,
    lanePhases: new Map(),
    waves: new Map(),
    waveLanes: DEFAULT_WAVE_LANES,
    lastStep: 0,
    lastTrigger: 0,
    lastPersist: 0,
  }
}

function persistRuntime(runtime: WaveRuntime) {
  try {
    sessionStorage.setItem(WAVE_STORAGE_KEY, JSON.stringify({
      t: Date.now(),
      idlePhase: runtime.idlePhase,
      lanes: [...runtime.waves.entries()],
      phases: [...runtime.lanePhases.entries()],
    }))
  } catch {
    // 隐私模式等写不进去时，内存里的状态仍然有效
  }
}

function restoreRuntime(runtime: WaveRuntime) {
  try {
    const raw = sessionStorage.getItem(WAVE_STORAGE_KEY)
    if (!raw) return
    const data = JSON.parse(raw) as {
      t?: number
      idlePhase?: number
      lanes?: Array<[number, LaneWave]>
      phases?: Array<[number, number]>
    }
    if (!data || !Array.isArray(data.lanes)) return
    runtime.idlePhase = data.idlePhase || 0
    for (const [lane, wave] of data.lanes) {
      if (!wave || typeof wave.level !== 'number' || typeof wave.phase !== 'number') continue
      const fading = !wave.target
      runtime.waves.set(Number(lane), {
        phase: wave.phase,
        level: wave.level,
        target: fading ? 0 : 1,
        holdLeft: typeof wave.holdLeft === 'number' ? wave.holdLeft : HOLD_SECONDS,
        fadeFrom: typeof wave.fadeFrom === 'number' ? wave.fadeFrom : wave.level,
        fadeLeft: typeof wave.fadeLeft === 'number' ? wave.fadeLeft : fading ? FADE_SECONDS : 0,
      })
    }
    for (const [lane, phase] of data.phases ?? []) {
      if (typeof phase === 'number') runtime.lanePhases.set(Number(lane), phase)
    }
    // 不按离开的时间快进。快进会在一次恢复里把还在晃的行直接结算掉，看起来像瞬间变平。
  } catch {
    // 坏数据直接忽略，从静止态开始
  }
}

function getRuntime(): WaveRuntime {
  const host = globalThis as typeof globalThis & { [WAVE_KEY]?: WaveRuntime }
  if (!host[WAVE_KEY]) {
    host[WAVE_KEY] = emptyRuntime()
    restoreRuntime(host[WAVE_KEY])
  }
  const runtime = host[WAVE_KEY]
  if (!Array.isArray(runtime.waveLanes) || runtime.waveLanes.length === 0) runtime.waveLanes = DEFAULT_WAVE_LANES
  return runtime
}

const LANE_PHASE_GAP = 1.7

function phaseOf(lane: number) {
  const runtime = getRuntime()
  const stored = runtime.lanePhases.get(lane)
  if (stored !== undefined) return stored
  const phase = runtime.idlePhase + lane * LANE_PHASE_GAP
  runtime.lanePhases.set(lane, phase)
  return phase
}

function ampOf(level: number) {
  return IDLE_AMP + (ACTIVE_AMP - IDLE_AMP) * level
}

function speedOf(level: number) {
  return IDLE_SPEED + (ACTIVE_SPEED - IDLE_SPEED) * level
}

function stepWaves(dt: number) {
  const runtime = getRuntime()
  runtime.idlePhase += IDLE_SPEED * dt
  for (const [lane, phase] of runtime.lanePhases) {
    if (!runtime.waves.has(lane)) runtime.lanePhases.set(lane, phase + IDLE_SPEED * dt)
  }
  for (const [lane, wave] of runtime.waves) {
    if (wave.target >= 1) {
      wave.level += (1 - wave.level) * (1 - Math.exp(-RISE_RATE * dt))
      if (wave.level > 0.9) {
        wave.holdLeft = Math.max(0, wave.holdLeft - dt)
        if (wave.holdLeft <= 0) {
          wave.target = 0
          wave.fadeFrom = wave.level
          wave.fadeLeft = FADE_SECONDS
        }
      }
    } else {
      wave.fadeLeft = Math.max(0, wave.fadeLeft - dt)
      // 匀速线性收回：整段斜率一致，不会某一刻突然塌下去。
      wave.level = wave.fadeFrom * (wave.fadeLeft / FADE_SECONDS)
    }
    wave.phase += speedOf(wave.level) * dt
    runtime.lanePhases.set(lane, wave.phase)
    if (wave.target === 0 && wave.fadeLeft <= 0) runtime.waves.delete(lane)
  }
}

/** 从 level 升到 0.9（开始计保持时间）还要多久。 */
function riseSeconds(level: number) {
  return level >= 0.9 ? 0 : Math.log((1 - level) / 0.1) / RISE_RATE
}

/** 这一行还要多久开始收回；已在收回的行不算。 */
function releaseIn(wave: LaneWave) {
  return wave.target >= 1 ? riseSeconds(wave.level) + wave.holdLeft : -Infinity
}

function holdFor(runtime: WaveRuntime, lane: number, level: number) {
  let latest = -Infinity
  for (const [other, wave] of runtime.waves) {
    if (other !== lane) latest = Math.max(latest, releaseIn(wave))
  }
  const wanted = latest + RELEASE_STAGGER - riseSeconds(level)
  return Math.min(MAX_HOLD_SECONDS, Math.max(HOLD_SECONDS, wanted))
}

function stepOnce(now: number) {
  const runtime = getRuntime()
  if (now - runtime.lastStep < 8) return
  const dt = Math.min(0.05, runtime.lastStep ? (now - runtime.lastStep) / 1000 : 0.016)
  runtime.lastStep = now
  stepWaves(dt)
  if (now - runtime.lastPersist > 300) {
    runtime.lastPersist = now
    persistRuntime(runtime)
  }
}

function triggerWave() {
  const runtime = getRuntime()
  const now = performance.now()
  if (now - runtime.lastTrigger < 40) return
  runtime.lastTrigger = now
  const lanes = runtime.waveLanes
  const calm = lanes.filter((lane) => {
    const wave = runtime.waves.get(lane)
    return !wave || (wave.target === 0 && wave.level < 0.2)
  })
  const pool = calm.length > 0 ? calm : lanes
  const lane = pool[Math.floor(Math.random() * pool.length)]
  const existing = runtime.waves.get(lane)
  if (!existing) {
    runtime.waves.set(lane, {
      phase: phaseOf(lane),
      level: 0,
      target: 1,
      holdLeft: holdFor(runtime, lane, 0),
      fadeFrom: 0,
      fadeLeft: 0,
    })
  } else {
    existing.target = 1
    existing.holdLeft = Math.max(existing.holdLeft, holdFor(runtime, lane, existing.level))
    existing.fadeLeft = 0
  }
  persistRuntime(runtime)
}

function combinedOffset(row: number, lane: number) {
  const runtime = getRuntime()
  const wave = runtime.waves.get(lane)
  const phase = wave ? wave.phase : phaseOf(lane)
  const level = wave ? wave.level : 0
  return waveShape(row, lane, phase) * ampOf(level)
}

function verticalSpan(width: number, height: number) {
  const aspect = width / Math.max(1, height)
  if (aspect < 1.05) return Math.max(BASE_SPAN, 8.4 / aspect)
  return Math.max(BASE_SPAN, (BASE_SPAN * 16) / 9 / aspect)
}

/**
 * 其他页面的背景：一排排白色琴键，尺寸沿用原来的档案册。
 * 平时小幅慢慢走。每次点击、输入，或从页头切换页面，只随机一条横向琴键（一个 lane）波动；
 * 已在晃的行会避开，实在都忙才叠加；各行互不影响。
 */
export function ArchiveBackground() {
  const canvasRef = useRef<HTMLCanvasElement>(null)

  useEffect(() => {
    const canvas = canvasRef.current
    if (!canvas) return

    const renderer = new THREE.WebGLRenderer({
      canvas,
      antialias: true,
      alpha: false,
      powerPreference: 'high-performance',
      preserveDrawingBuffer: true,
    })
    renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 1.5))
    renderer.toneMapping = THREE.ACESFilmicToneMapping
    renderer.toneMappingExposure = 1.05
    renderer.outputColorSpace = THREE.SRGBColorSpace
    renderer.shadowMap.enabled = true
    renderer.shadowMap.type = THREE.PCFSoftShadowMap

    const scene = new THREE.Scene()
    scene.background = new THREE.Color('#eae5e1')
    const fog = new THREE.Fog('#eae5e1', DISTANCE + 5, DISTANCE + 25)
    scene.fog = fog

    const pmrem = new THREE.PMREMGenerator(renderer)
    const room = new RoomEnvironment()
    scene.environment = pmrem.fromScene(room, 0.04).texture
    scene.environmentIntensity = 0.48
    room.dispose()
    pmrem.dispose()

    const hemi = new THREE.HemisphereLight('#fffaf5', '#b4a18c', 0.65)
    scene.add(hemi)
    const shadeUniform = { value: 0 }
    let shade = 0
    let glowUntil = -1
    const restBackground = new THREE.Color('#eae5e1')
    const darkBackground = new THREE.Color('#4a3834')
    const restFloor = new THREE.Color('#d8c9b9')
    const darkFloor = new THREE.Color('#3e302c')
    const hemiSkyRest = new THREE.Color('#fffaf5')
    const dimSky = new THREE.Color('#6e5c54')
    const hemiGroundRest = new THREE.Color('#b4a18c')
    const underRed = new THREE.Color('#c44738')
    let coreMaterial: THREE.MeshStandardMaterial | null = null
    let keyMaterial: THREE.MeshPhysicalMaterial | null = null
    const key = new THREE.DirectionalLight('#fff7ed', 1.4)
    key.position.set(-6, 14, -5)
    key.castShadow = true
    key.shadow.mapSize.set(1024, 1024)
    key.shadow.camera.near = 0.1
    key.shadow.camera.far = 60
    key.shadow.camera.left = -28
    key.shadow.camera.right = 28
    key.shadow.camera.top = 20
    key.shadow.camera.bottom = -20
    key.shadow.bias = -0.0003
    key.shadow.normalBias = 0.035
    const fill = new THREE.DirectionalLight('#ffffff', 0.6)
    fill.position.set(7, 8, -10)
    const redLight = new THREE.DirectionalLight('#ff1a12', 0)
    redLight.position.set(AIM.x - 8, -12, AIM.z + 6)
    redLight.target.position.set(AIM.x, -1.2, AIM.z)
    scene.add(key, fill, redLight, redLight.target)

    const floorGeometry = new THREE.PlaneGeometry(200, 200)
    const floorMaterial = new THREE.MeshStandardMaterial({ color: '#d8c9b9', roughness: 0.95 })
    const floor = new THREE.Mesh(floorGeometry, floorMaterial)
    floor.rotation.x = -Math.PI / 2
    floor.position.y = -4.63
    floor.receiveShadow = true
    scene.add(floor)

    const view = new THREE.Vector3(
      -Math.sin(YAW) * Math.cos(ELEVATION),
      Math.sin(ELEVATION),
      Math.cos(YAW) * Math.cos(ELEVATION),
    )
    const camera = new THREE.PerspectiveCamera(3, 1, 5, 300)
    camera.position.copy(AIM).addScaledVector(view, DISTANCE)
    camera.lookAt(AIM)

    const cells: Array<{ lane: number; row: number }> = []
    for (const lane of LANES) {
      for (let row = ROW_START; row <= ROW_END; row++) cells.push({ lane, row })
    }

    const instances: THREE.InstancedMesh[] = []
    const geometries: THREE.BufferGeometry[] = []
    const materials: THREE.Material[] = []
    const dummy = new THREE.Object3D()
    const rayNear = new THREE.Vector3()
    const rayFar = new THREE.Vector3()
    let viewRight = 4
    let viewLeft = 1
    let lastFrame = performance.now()
    let running = true
    let animationId = 0
    const started = performance.now()

    const onClick = (event: MouseEvent) => {
      const target = event.target
      if (!(target instanceof Element)) return
      if (target.closest('button, [role="button"], input[type="button"], input[type="submit"], input[type="reset"], header a')) {
        triggerWave()
      }
    }

    const onInput = (event: Event) => {
      const target = event.target
      if (target instanceof HTMLTextAreaElement) {
        triggerWave()
        return
      }
      if (target instanceof HTMLInputElement) {
        const kind = target.type
        if (kind === 'button' || kind === 'submit' || kind === 'reset' || kind === 'checkbox' || kind === 'radio' || kind === 'file' || kind === 'range' || kind === 'color') return
        triggerWave()
        return
      }
      if (target instanceof HTMLElement && target.isContentEditable) triggerWave()
    }

    const resize = () => {
      const width = Math.max(1, window.innerWidth)
      const height = Math.max(1, window.innerHeight)
      renderer.setSize(width, height, false)
      camera.aspect = width / height
      camera.fov = THREE.MathUtils.radToDeg(2 * Math.atan(verticalSpan(width, height) / (2 * DISTANCE)))
      camera.updateProjectionMatrix()
      measureView()
    }

    const planeRight = (ndcX: number, ndcY: number) => {
      rayNear.set(ndcX, ndcY, 0).unproject(camera)
      rayFar.set(ndcX, ndcY, 1).unproject(camera)
      const dirY = rayFar.y - rayNear.y
      if (Math.abs(dirY) < 1e-5) return null
      const t = (-4.6 - rayNear.y) / dirY
      if (t < 0) return null
      const x = rayNear.x + (rayFar.x - rayNear.x) * t
      const z = rayNear.z + (rayFar.z - rayNear.z) * t
      return screenRight(z / ROW_SPACING + 15.5, x / COLUMN_SPACING + 2)
    }

    const measureView = () => {
      camera.updateMatrixWorld()
      let right = -Infinity
      let left = Infinity
      for (const ndcY of [-0.85, 0, 0.85]) {
        const atRight = planeRight(1, ndcY)
        const atLeft = planeRight(-1, ndcY)
        if (atRight !== null) right = Math.max(right, atRight)
        if (atLeft !== null) left = Math.min(left, atLeft)
      }
      if (right > left && Number.isFinite(right) && Number.isFinite(left)) {
        viewRight = right
        viewLeft = left
      }
    }

    const place = (time: number) => {
      if (instances.length === 0) return
      for (let index = 0; index < cells.length; index++) {
        const { lane, row } = cells[index]
        const height = restHeight(row, lane, time) + combinedOffset(row, lane)
        const ahead = restHeight(row + 1, lane, time) + combinedOffset(row + 1, lane)
        dummy.position.set((lane - 2) * COLUMN_SPACING, -4.6 + height, (row - 15.5) * ROW_SPACING)
        dummy.rotation.set((ahead - height) * 0.024, 0, 0)
        dummy.updateMatrix()
        for (const mesh of instances) mesh.setMatrixAt(index, dummy.matrix)
      }
      for (const mesh of instances) mesh.instanceMatrix.needsUpdate = true
    }

    const frame = (now: number) => {
      if (!running) return
      animationId = requestAnimationFrame(frame)
      const time = (now - started) / 1000
      const dt = Math.min(0.05, (now - lastFrame) / 1000)
      lastFrame = now
      measureView()
      stepOnce(now)
      place(time)
      const wantGlow = time < glowUntil ? 1 : 0
      const shadeRate = wantGlow > shade ? 2.8 : 1.35
      shade += (wantGlow - shade) * (1 - Math.exp(-shadeRate * dt))
      shadeUniform.value = shade
      redLight.intensity = shade * 1.8
      const overhead = 1 - shade * 0.82
      const background = scene.background
      if (background instanceof THREE.Color) background.copy(restBackground).lerp(darkBackground, shade * 0.78)
      fog.color.copy(restBackground).lerp(darkBackground, shade * 0.78)
      floorMaterial.color.copy(restFloor).lerp(darkFloor, shade * 0.78)
      hemi.color.copy(hemiSkyRest).lerp(dimSky, shade)
      hemi.groundColor.copy(hemiGroundRest).lerp(underRed, shade)
      hemi.intensity = 0.65 * overhead
      key.intensity = 1.4 * overhead
      fill.intensity = 0.6 * overhead
      scene.environmentIntensity = 0.48 * overhead
      if (coreMaterial) coreMaterial.envMapIntensity = 0.45 * overhead
      if (keyMaterial) keyMaterial.envMapIntensity = 0.6 * overhead
      renderer.render(scene, camera)
    }

    const stopDenied = onDenied(() => {
      glowUntil = (performance.now() - started) / 1000 + 3.2
    })

    resize()
    window.addEventListener('resize', resize)
    window.addEventListener('click', onClick, true)
    window.addEventListener('input', onInput, true)

    const shellInset = 0.045
    const coreGeometry = createKeyGeometry(shellInset)
    coreMaterial = new THREE.MeshStandardMaterial({
      color: '#f6eee4',
      roughness: 0.55,
      metalness: 0,
      envMapIntensity: 0.45,
    })
    tintByHeight(coreMaterial, shadeUniform)
    const core = new THREE.InstancedMesh(coreGeometry, coreMaterial, cells.length)
    core.frustumCulled = false
    core.castShadow = false
    core.receiveShadow = true
    instances.push(core)
    geometries.push(coreGeometry)
    materials.push(coreMaterial)
    scene.add(core)

    const keyGeometry = createKeyGeometry()
    keyMaterial = new THREE.MeshPhysicalMaterial({
      color: '#fff7ed',
      roughness: 0.28,
      metalness: 0,
      transmission: 0.78,
      thickness: 0.12,
      ior: 1.46,
      attenuationColor: '#eee6df',
      attenuationDistance: 2,
      transparent: false,
      clearcoat: 0.3,
      clearcoatRoughness: 0.25,
      envMapIntensity: 0.6,
    })
    tintByHeight(keyMaterial, shadeUniform)

    const glowHeight = 3.2
    const laneSpan = (LANES[LANES.length - 1] - LANES[0]) * COLUMN_SPACING + KEY_LENGTH
    const laneCenter = ((LANES[0] + LANES[LANES.length - 1]) / 2 - 2) * COLUMN_SPACING
    const glowGeometry = new THREE.PlaneGeometry(laneSpan, glowHeight)
    const glowMaterial = new THREE.MeshBasicMaterial({
      color: '#ff2416',
      transparent: true,
      depthWrite: false,
      toneMapped: false,
      blending: THREE.AdditiveBlending,
      side: THREE.DoubleSide,
    })
    glowMaterial.onBeforeCompile = (shader: {
      vertexShader: string
      fragmentShader: string
      uniforms: Record<string, { value: unknown }>
    }) => {
      shader.uniforms.uShade = shadeUniform
      shader.vertexShader = `varying float vGlow;\n${shader.vertexShader}`
      shader.vertexShader = shader.vertexShader.replace(
        '#include <begin_vertex>',
        `#include <begin_vertex>\nvGlow = pow(clamp(0.5 - position.y / ${glowHeight.toFixed(2)}, 0.0, 1.0), 1.65);`,
      )
      shader.fragmentShader = `uniform float uShade;\nvarying float vGlow;\n${shader.fragmentShader}`
      shader.fragmentShader = shader.fragmentShader.replace(
        '#include <color_fragment>',
        '#include <color_fragment>\ndiffuseColor.a *= uShade * vGlow * 0.72;',
      )
    }
    const gapCount = ROW_END - ROW_START
    const glow = new THREE.InstancedMesh(glowGeometry, glowMaterial, gapCount)
    glow.frustumCulled = false
    glow.renderOrder = 2
    const glowDummy = new THREE.Object3D()
    for (let row = ROW_START; row < ROW_END; row++) {
      glowDummy.position.set(laneCenter, -4.6 + glowHeight / 2, (row - 15.5) * ROW_SPACING + 0.35)
      glowDummy.updateMatrix()
      glow.setMatrixAt(row - ROW_START, glowDummy.matrix)
    }
    glow.instanceMatrix.needsUpdate = true
    scene.add(glow)
    const keys = new THREE.InstancedMesh(keyGeometry, keyMaterial, cells.length)
    keys.frustumCulled = false
    keys.castShadow = true
    keys.receiveShadow = true
    instances.push(keys)
    geometries.push(keyGeometry)
    materials.push(keyMaterial)
    scene.add(keys)
    place(0)
    animationId = requestAnimationFrame(frame)

    return () => {
      running = false
      cancelAnimationFrame(animationId)
      window.removeEventListener('resize', resize)
      window.removeEventListener('click', onClick, true)
      window.removeEventListener('input', onInput, true)
      stopDenied()
      for (const geometry of geometries) geometry.dispose()
      for (const material of materials) material.dispose()
      floorGeometry.dispose()
      floorMaterial.dispose()
      glowGeometry.dispose()
      glowMaterial.dispose()
      scene.environment?.dispose()
      renderer.dispose()
    }
  }, [])

  return (
    <canvas
      ref={canvasRef}
      aria-hidden
      className="pointer-events-none fixed inset-0 z-0 block h-full w-full"
    />
  )
}
