import { createContext, useContext, useEffect, useState, useCallback, useRef, type ReactNode } from 'react'
import { fetchWithCredentials } from '../api/client'
import { useAuth } from './AuthContext'

export type Language = 'zh' | 'en'

type LanguageContextValue = {
  language: Language
  setLanguage: (lang: Language) => Promise<void>
  t: (zh: string, en: string) => string
}

const LanguageContext = createContext<LanguageContextValue | null>(null)
const LANGUAGE_STORAGE_KEY = 'philosophy_language'

function readSavedLanguage(): Language | null {
  try {
    const saved = localStorage.getItem(LANGUAGE_STORAGE_KEY)
    if (saved === 'en' || saved === 'zh') return saved
  } catch {
    // ignore storage failures
  }
  return null
}

function rememberLanguage(lang: Language) {
  try {
    localStorage.setItem(LANGUAGE_STORAGE_KEY, lang)
  } catch {
    // ignore storage failures
  }
}

export function LanguageProvider({ children }: { children: ReactNode }) {
  const savedOnLoad = readSavedLanguage()
  const [language, setLanguageState] = useState<Language>(savedOnLoad ?? 'zh')
  const explicitChoice = useRef(savedOnLoad != null)
  const { authenticated, user } = useAuth()

  const refreshCurrentLanguage = useCallback(async () => {
    if (explicitChoice.current) return
    try {
      const r = await fetchWithCredentials('/language/current')
      const data = r.ok ? await r.json() : null
      if (data?.language === 'en' || data?.language === 'zh') {
        setLanguageState(data.language)
      }
    } catch {
      // ignore network failures; keep current UI language
    }
  }, [])

  useEffect(() => {
    if (explicitChoice.current) return
    void refreshCurrentLanguage()
  }, [refreshCurrentLanguage])

  useEffect(() => {
    if (explicitChoice.current) return
    if (user?.language === 'en' || user?.language === 'zh') {
      setLanguageState(user.language)
      return
    }
    if (!authenticated) {
      void refreshCurrentLanguage()
    }
  }, [authenticated, user?.language, refreshCurrentLanguage])

  const setLanguage = useCallback(async (lang: Language) => {
    explicitChoice.current = true
    rememberLanguage(lang)
    setLanguageState(lang)
    await fetchWithCredentials(`/language/set?lang=${lang}`)
  }, [])

  const t = useCallback((zh: string, en: string) => (language === 'en' ? en : zh), [language])

  const value: LanguageContextValue = { language, setLanguage, t }

  return <LanguageContext.Provider value={value}>{children}</LanguageContext.Provider>
}

export function useLanguage() {
  const ctx = useContext(LanguageContext)
  if (!ctx) throw new Error('useLanguage must be used within LanguageProvider')
  return ctx
}
