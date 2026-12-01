import React from 'react'
import ReactDOM from 'react-dom/client'
import { App } from './App'
import { AuthProvider } from './contexts/AuthContext'
import { DialogProvider } from './contexts/DialogContext'
import { LanguageProvider } from './contexts/LanguageContext'
import './style.css'

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <AuthProvider>
      <LanguageProvider>
        <DialogProvider>
          <App />
        </DialogProvider>
      </LanguageProvider>
    </AuthProvider>
  </React.StrictMode>,
)

