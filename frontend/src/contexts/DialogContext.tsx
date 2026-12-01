import { createContext, useCallback, useContext, useEffect, useRef, useState, type ReactNode } from 'react'
import { useLanguage } from './LanguageContext'

type Pending =
  | { kind: 'alert'; message: string; resolve: () => void }
  | { kind: 'confirm'; message: string; resolve: (ok: boolean) => void }

type DialogApi = {
  alert: (message: string) => Promise<void>
  confirm: (message: string) => Promise<boolean>
}

const DialogContext = createContext<DialogApi | null>(null)

export function useDialog() {
  const ctx = useContext(DialogContext)
  if (!ctx) throw new Error('useDialog must be used within DialogProvider')
  return ctx
}

export function DialogProvider({ children }: { children: ReactNode }) {
  const { t } = useLanguage()
  const [current, setCurrent] = useState<Pending | null>(null)
  const currentRef = useRef<Pending | null>(null)
  const queue = useRef<Pending[]>([])
  const okRef = useRef<HTMLButtonElement>(null)

  const show = useCallback((item: Pending | null) => {
    currentRef.current = item
    setCurrent(item)
  }, [])

  const enqueue = useCallback((item: Pending) => {
    if (currentRef.current) {
      queue.current.push(item)
      return
    }
    show(item)
  }, [show])

  const alert = useCallback((message: string) => {
    return new Promise<void>((resolve) => {
      enqueue({ kind: 'alert', message, resolve })
    })
  }, [enqueue])

  const confirm = useCallback((message: string) => {
    return new Promise<boolean>((resolve) => {
      enqueue({ kind: 'confirm', message, resolve })
    })
  }, [enqueue])

  const finish = useCallback((ok: boolean) => {
    const active = currentRef.current
    if (!active) return
    if (active.kind === 'alert') active.resolve()
    else active.resolve(ok)
    show(queue.current.shift() ?? null)
  }, [show])

  useEffect(() => {
    if (!current) return
    okRef.current?.focus()
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') finish(false)
      if (e.key === 'Enter') finish(true)
    }
    window.addEventListener('keydown', onKey)
    return () => window.removeEventListener('keydown', onKey)
  }, [current, finish])

  return (
    <DialogContext.Provider value={{ alert, confirm }}>
      {children}
      {current && (
        <div
          className="fixed inset-0 z-[80] flex items-center justify-center p-4"
          style={{ background: 'color-mix(in srgb, var(--color-primary) 50%, transparent)' }}
          onClick={() => finish(current.kind === 'alert')}
        >
          <div
            role="dialog"
            aria-modal="true"
            className="glass-panel w-full max-w-xs rounded-lg px-5 py-4"
            onClick={(e) => e.stopPropagation()}
          >
            <p className="text-sm whitespace-pre-wrap" style={{ color: 'var(--text-primary)' }}>
              {current.message}
            </p>
            <div className="mt-4 flex justify-end gap-2">
              {current.kind === 'confirm' && (
                <button
                  type="button"
                  onClick={() => finish(false)}
                  className="px-3 py-1 text-sm"
                  style={{ color: 'var(--text-tertiary)' }}
                >
                  {t('取消', 'Cancel')}
                </button>
              )}
              <button
                ref={okRef}
                type="button"
                onClick={() => finish(true)}
                className="px-3 py-1 rounded-md text-sm font-medium"
                style={{ background: '#111827', color: '#ffffff' }}
              >
                {t('确定', 'OK')}
              </button>
            </div>
          </div>
        </div>
      )}
    </DialogContext.Provider>
  )
}
