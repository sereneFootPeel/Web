import { useEffect, useState, type FormEvent } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { forumApi } from '../api/forum'
import { useLanguage } from '../contexts/LanguageContext'

export function ForumCompose() {
  const { t } = useLanguage()
  const navigate = useNavigate()
  const [categoryId, setCategoryId] = useState('')
  const [title, setTitle] = useState('')
  const [body, setBody] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [submitting, setSubmitting] = useState(false)

  useEffect(() => {
    let cancelled = false
    forumApi.categories()
      .then((res) => {
        if (cancelled || !res.success) return
        const items = res.categories ?? []
        const match = items.find((item) => item.slug === 'general') ?? items[0]
        if (match) setCategoryId(String(match.id))
      })
      .catch((err: unknown) => {
        if (!cancelled) setError(err instanceof Error ? err.message : t('暂时无法发帖', 'Unable to post right now'))
      })
    return () => {
      cancelled = true
    }
  }, [t])

  const submit = async (event: FormEvent) => {
    event.preventDefault()
    if (!categoryId) {
      setError(t('暂时无法发帖', 'Unable to post right now'))
      return
    }
    setSubmitting(true)
    setError(null)
    try {
      const result = await forumApi.createThread({
        categoryId: Number(categoryId),
        title: title.trim(),
        body: body.trim(),
      })
      navigate(`/forum/${result.id}`, { replace: true })
    } catch (err) {
      setError(err instanceof Error ? err.message : t('发布失败', 'Failed to publish'))
    } finally {
      setSubmitting(false)
    }
  }

  return (
    <div className="mx-auto max-w-2xl">
      <Link
        to="/forum"
        className="mb-6 inline-flex items-center gap-2 text-sm transition-opacity hover:opacity-75"
        style={{ color: 'var(--text-tertiary)' }}
      >
        <i className="fa fa-arrow-left" aria-hidden="true" />
        <span>{t('返回', 'Back')}</span>
      </Link>

      <form onSubmit={submit} className="space-y-5">
        {error && (
          <div
            className="rounded-lg border px-4 py-3 text-sm"
            style={{ borderColor: 'rgba(185, 28, 28, 0.15)', background: 'rgba(254, 242, 242, 0.92)', color: '#b91c1c' }}
          >
            {error}
          </div>
        )}

        <input
          value={title}
          onChange={(event) => setTitle(event.target.value)}
          maxLength={80}
          placeholder={t('标题', 'Title')}
          className="w-full px-4 py-3 text-sm"
          required
        />

        <textarea
          value={body}
          onChange={(event) => setBody(event.target.value)}
          rows={12}
          maxLength={8000}
          placeholder={t('正文', 'Post')}
          className="w-full resize-y px-4 py-3 text-sm leading-7"
          required
        />

        <div className="flex flex-col-reverse gap-3 sm:flex-row sm:justify-end">
          <Link
            to="/forum"
            className="inline-flex items-center justify-center rounded-lg border px-4 py-2 text-sm font-medium transition-colors hover:opacity-90"
            style={{ borderColor: 'var(--border-primary)', color: 'var(--text-secondary)', background: 'rgba(255,255,255,0.5)' }}
          >
            {t('取消', 'Cancel')}
          </Link>
          <button
            type="submit"
            disabled={submitting || !categoryId}
            className="inline-flex items-center justify-center gap-1.5 rounded-lg px-4 py-2 text-sm font-medium transition-colors hover:opacity-90 disabled:cursor-not-allowed disabled:opacity-50"
            style={{ color: 'var(--text-primary)', backgroundColor: 'var(--bg-tertiary)', border: '1px solid var(--border-primary)' }}
          >
            <i className={`fa ${submitting ? 'fa-spinner fa-spin' : 'fa-pencil'}`} aria-hidden="true" />
            <span>{submitting ? t('发布中...', 'Publishing...') : t('发布', 'Publish')}</span>
          </button>
        </div>
      </form>
    </div>
  )
}
