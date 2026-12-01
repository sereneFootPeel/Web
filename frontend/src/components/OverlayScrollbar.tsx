import { useEffect, useRef, useState } from 'react'

const MIN_THUMB = 36

type Metrics = {
  thumbTop: number
  thumbHeight: number
  scrollable: boolean
}

function measure(): Metrics {
  const el = document.documentElement
  const overflow = el.scrollHeight - el.clientHeight
  if (overflow <= 1) {
    return { thumbTop: 0, thumbHeight: 0, scrollable: false }
  }
  const thumbHeight = Math.max(MIN_THUMB, (el.clientHeight / el.scrollHeight) * el.clientHeight)
  const track = el.clientHeight - thumbHeight
  return {
    thumbTop: track <= 0 ? 0 : (el.scrollTop / overflow) * track,
    thumbHeight,
    scrollable: true,
  }
}

export function OverlayScrollbar() {
  const [metrics, setMetrics] = useState<Metrics>({ thumbTop: 0, thumbHeight: 0, scrollable: false })
  const [hot, setHot] = useState(false)
  const over = useRef(false)
  const drag = useRef<{ startY: number; startScroll: number; thumbHeight: number } | null>(null)

  useEffect(() => {
    let frame = 0
    const update = () => {
      cancelAnimationFrame(frame)
      frame = requestAnimationFrame(() => setMetrics(measure()))
    }
    update()
    window.addEventListener('scroll', update, { passive: true })
    window.addEventListener('resize', update)
    const observer = new ResizeObserver(update)
    observer.observe(document.documentElement)
    observer.observe(document.body)
    return () => {
      cancelAnimationFrame(frame)
      window.removeEventListener('scroll', update)
      window.removeEventListener('resize', update)
      observer.disconnect()
    }
  }, [])

  useEffect(() => {
    const move = (event: PointerEvent) => {
      const session = drag.current
      if (!session) return
      const el = document.documentElement
      const overflow = el.scrollHeight - el.clientHeight
      const track = el.clientHeight - session.thumbHeight
      if (overflow <= 0 || track <= 0) return
      const next = session.startScroll + ((event.clientY - session.startY) / track) * overflow
      window.scrollTo(0, Math.min(overflow, Math.max(0, next)))
    }
    const end = () => {
      if (!drag.current) return
      drag.current = null
      if (!over.current) setHot(false)
    }
    window.addEventListener('pointermove', move)
    window.addEventListener('pointerup', end)
    window.addEventListener('pointercancel', end)
    return () => {
      window.removeEventListener('pointermove', move)
      window.removeEventListener('pointerup', end)
      window.removeEventListener('pointercancel', end)
    }
  }, [])

  if (!metrics.scrollable) return null

  const jumpTo = (clientY: number) => {
    const el = document.documentElement
    const overflow = el.scrollHeight - el.clientHeight
    const track = el.clientHeight - metrics.thumbHeight
    if (overflow <= 0 || track <= 0) return
    const ratio = Math.min(1, Math.max(0, (clientY - metrics.thumbHeight / 2) / track))
    window.scrollTo({ top: ratio * overflow })
  }

  return (
    <div
      aria-hidden
      className="overlay-scrollbar"
      onPointerEnter={() => {
        over.current = true
        setHot(true)
      }}
      onPointerLeave={() => {
        over.current = false
        if (!drag.current) setHot(false)
      }}
      onPointerDown={(event) => {
        if (event.target !== event.currentTarget) return
        jumpTo(event.clientY)
      }}
    >
      <div
        className={`overlay-scrollbar-thumb${hot ? ' is-visible' : ''}`}
        style={{ transform: `translateY(${metrics.thumbTop}px)`, height: metrics.thumbHeight }}
        onPointerDown={(event) => {
          event.preventDefault()
          event.stopPropagation()
          drag.current = {
            startY: event.clientY,
            startScroll: document.documentElement.scrollTop,
            thumbHeight: metrics.thumbHeight,
          }
          setHot(true)
        }}
      />
    </div>
  )
}
