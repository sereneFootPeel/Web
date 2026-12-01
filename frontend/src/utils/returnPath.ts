type ReturnLocation = {
  pathname: string
  search: string
  hash: string
  state?: unknown
}

export const PROFILE_PATH = '/user/profile'

function explicitReturnPath(value: string | null | undefined): string | null {
  if (!value) return null
  const path = value.trim()
  if (!path.startsWith('/') || path.startsWith('//') || path.includes('\\') || path.includes('://')) {
    return null
  }
  const pathname = path.split(/[?#]/)[0]
  if (pathname === '/' || pathname === '/login' || pathname === '/register') return null
  return path
}

export function resolveReturnPath(location: ReturnLocation): string | null {
  const fromQuery = explicitReturnPath(new URLSearchParams(location.search).get('redirect'))
  if (fromQuery) return fromQuery

  const from = (location.state as { from?: { pathname?: string; search?: string; hash?: string } | string } | null)?.from
  if (typeof from === 'string') return explicitReturnPath(from)
  if (from && typeof from.pathname === 'string') {
    return explicitReturnPath(`${from.pathname}${from.search ?? ''}${from.hash ?? ''}`)
  }
  return null
}

export function destinationAfterAuth(location: ReturnLocation): string {
  return resolveReturnPath(location) ?? PROFILE_PATH
}

export function authPathWithReturn(pathname: '/login' | '/register', returnTo: string | null | undefined): string {
  const safe = explicitReturnPath(returnTo)
  if (!safe) return pathname
  return `${pathname}?redirect=${encodeURIComponent(safe)}`
}

export function loginPathFromHere(location: ReturnLocation): string {
  if (location.pathname === '/login' || location.pathname === '/register') {
    return authPathWithReturn('/login', resolveReturnPath(location))
  }
  return authPathWithReturn('/login', `${location.pathname}${location.search}${location.hash}`)
}
