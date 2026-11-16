import { useEffect, useMemo, useState } from 'react'
import { philosophyApi, type SchoolNode } from '../api/philosophy'

let nodesCache: SchoolNode[] | null = null
let nodesPromise: Promise<SchoolNode[]> | null = null

export function loadSchoolNodes() {
  if (nodesCache) return Promise.resolve(nodesCache)
  if (!nodesPromise) {
    nodesPromise = philosophyApi
      .schoolNodes()
      .then((nodes) => {
        nodesCache = nodes
        return nodes
      })
      .catch((error) => {
        nodesPromise = null
        throw error
      })
  }
  return nodesPromise
}

export function useSchoolIndex() {
  const [nodes, setNodes] = useState<SchoolNode[]>(() => nodesCache ?? [])

  useEffect(() => {
    let cancelled = false
    loadSchoolNodes()
      .then((data) => {
        if (!cancelled) setNodes(data)
      })
      .catch(() => {})
    return () => {
      cancelled = true
    }
  }, [])

  return useMemo(() => new Map(nodes.map((node) => [node.id, node])), [nodes])
}
