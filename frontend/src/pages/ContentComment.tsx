import { useEffect, useState, type FormEvent, type MouseEvent } from 'react'
import { useParams, Link, useNavigate } from 'react-router-dom'
import { philosophyApi, apiDeleteComment, apiPostComment } from '../api/philosophy'
import { useAuth } from '../contexts/AuthContext'
import { useDialog } from '../contexts/DialogContext'
import { useLanguage } from '../contexts/LanguageContext'
import { CommentCard } from '../components/CommentCard'
import { ContentCard } from '../components/ContentCard'

type ContentData = {
  id: number
  title?: string | null
  content?: string | null
  contentEn?: string | null
  likeCount: number
  commentCount: number
  isLiked: boolean
  school?: { id: number; displayName: string; parent?: { id: number; displayName: string } }
  philosopher?: { id: number; displayName: string; dateRange?: string }
}

type CommentItem = {
  id: number
  body: string
  createdAt: string | null
  user?: { id: number; username: string }
}

type ApiCommentItem = {
  id: number
  body: string
  createdAt: string | null
  user?: { id: number; username: string }
}

export function ContentComment() {
  const { id } = useParams<{ id: string }>()
  const navigate = useNavigate()
  const { authenticated, user } = useAuth()
  const { language, t } = useLanguage()
  const { confirm } = useDialog()
  const [content, setContent] = useState<ContentData | null>(null)
  const [comments, setComments] = useState<CommentItem[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)
  const [commentText, setCommentText] = useState('')
  const [submitting, setSubmitting] = useState(false)

  const contentId = id ? parseInt(id, 10) : NaN

  const loadData = async () => {
    if (!contentId || isNaN(contentId)) {
      setError(t('无效的内容', 'Invalid content'))
      setLoading(false)
      return
    }
    setLoading(true)
    setError(null)
    try {
      const [contentRes, commentsRes] = await Promise.all([
        philosophyApi.contentById(contentId),
        philosophyApi.commentsByContentId(contentId),
      ])
      if (contentRes.success && contentRes.content) {
        setContent(contentRes.content)
      } else {
        setError(t('内容不存在', 'Content not found'))
      }
      if (commentsRes.success && Array.isArray(commentsRes.comments)) {
        setComments((commentsRes.comments as ApiCommentItem[]).map((item) => ({
          id: item.id,
          body: item.body,
          createdAt: item.createdAt ?? null,
          user: item.user,
        })))
      }
    } catch (e) {
      setError(e instanceof Error ? e.message : t('加载失败', 'Load failed'))
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    loadData()
  }, [contentId])

  useEffect(() => {
    if (!loading && window.location.hash === '#comments') {
      document.getElementById('comments')?.scrollIntoView({ behavior: 'smooth' })
    }
  }, [loading])

  const handleSubmitComment = async (e: FormEvent) => {
    e.preventDefault()
    if (!authenticated) {
      navigate(`/login?redirect=${encodeURIComponent(`/content/${contentId}`)}`)
      return
    }
    const text = commentText.trim()
    if (!text) return
    setSubmitting(true)
    try {
      await apiPostComment(contentId, text)
      setCommentText('')
      await loadData()
    } catch (err) {
      setError(err instanceof Error ? err.message : t('评论失败', 'Comment failed'))
    } finally {
      setSubmitting(false)
    }
  }

  const canDeleteComment = (commentUserId?: number) => !!user && (user.role === 'ADMIN' || user.id === commentUserId)

  const handleDeleteComment = async (commentId: number, e: MouseEvent<HTMLButtonElement>) => {
    e.preventDefault()
    e.stopPropagation()
    if (!(await confirm(t('删除这条评论？', 'Delete this comment?')))) return
    try {
      await apiDeleteComment(commentId)
      await loadData()
    } catch (err) {
      setError(err instanceof Error ? err.message : t('删除失败', 'Delete failed'))
    }
  }

  const formatDate = (s: string | null) => {
    if (!s) return ''
    try {
      const d = new Date(s)
      return d.toLocaleDateString(language === 'en' ? 'en-US' : 'zh-CN', {
        year: 'numeric',
        month: 'short',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit',
      })
    } catch {
      return s
    }
  }

  if (loading) {
    return (
      <div
        className="max-w-2xl mx-auto py-8 min-h-[50vh] flex items-center justify-center"
        style={{ background: 'transparent', color: '#111827' }}
      >
        <span style={{ color: '#6b7280' }}>{t('加载中...', 'Loading...')}</span>
      </div>
    )
  }

  if (error || !content) {
    return (
      <div
        className="max-w-2xl mx-auto py-8"
        style={{ background: 'transparent', color: '#111827' }}
      >
        <p style={{ color: '#374151' }}>{error || t('内容不存在', 'Content not found')}</p>
        <Link
          to="/"
          className="inline-block mt-4 text-sm underline"
          style={{ color: '#111827' }}
        >
          {t('返回首页', 'Back to home')}
        </Link>
      </div>
    )
  }

  return (
    <div
      className="max-w-2xl mx-auto py-6"
      style={{ background: 'transparent', color: '#111827' }}
    >
      <button
        type="button"
        onClick={() => navigate(-1)}
        className="inline-flex items-center gap-2 text-sm mb-6 hover:opacity-70 transition-opacity"
        style={{ color: '#374151', background: 'none', border: 'none', cursor: 'pointer', padding: 0 }}
      >
        <i className="fa fa-arrow-left" />
        {t('返回', 'Back')}
      </button>

      <div className="mb-8">
        <ContentCard item={content} showLikeButton t={t} navigateOnClick={false} />
      </div>

      <section id="comments" className="border-t pt-6" style={{ borderColor: '#e5e7eb' }}>
        <h2 className="text-lg font-semibold mb-4" style={{ color: '#111827' }}>
          {t('评论', 'Comments')} ({content.commentCount})
        </h2>

        {authenticated ? (
          <form onSubmit={handleSubmitComment} className="mb-8">
            <textarea
              value={commentText}
              onChange={(e) => setCommentText(e.target.value)}
              placeholder={t('写下你的评论...', 'Write your comment...')}
              rows={3}
              maxLength={5000}
              className="comment-input w-full px-4 py-3 rounded-lg border resize-none text-[15px] outline-none"
              style={{
                borderColor: 'var(--border-primary)',
                background: 'var(--bg-primary)',
                color: '#111827',
              }}
            />
            <div className="flex justify-end mt-2">
              <button
                type="submit"
                disabled={submitting || !commentText.trim()}
                className="px-3 py-1 rounded-md text-sm font-medium disabled:opacity-50 transition-opacity"
                style={{ background: '#111827', color: '#ffffff' }}
              >
                {submitting ? t('发送中...', 'Sending...') : t('发表评论', 'Post comment')}
              </button>
            </div>
          </form>
        ) : (
          <p className="mb-6 text-sm" style={{ color: '#6b7280' }}>
            {t('登录后可发表评论', 'Log in to leave a comment')}{' '}
            <Link to={`/login?redirect=${encodeURIComponent(`/content/${contentId}`)}`} className="underline" style={{ color: '#111827' }}>
              {t('去登录', 'Log in')}
            </Link>
          </p>
        )}

        <div className="space-y-6">
          {comments.length === 0 ? (
            <p className="text-sm" style={{ color: '#6b7280' }}>
              {t('暂无评论', 'No comments yet')}
            </p>
          ) : (
            comments.map((c) => (
              <CommentCard
                key={c.id}
                comment={c}
                fallbackAuthor={t('匿名', 'Anonymous')}
                dateText={formatDate(c.createdAt)}
                canDelete={canDeleteComment(c.user?.id)}
                deleteTitle={t('删除', 'Delete')}
                onDelete={handleDeleteComment}
                style={{ borderColor: 'var(--border-primary)', background: 'var(--bg-tertiary)', border: '1px solid var(--border-primary)' }}
              />
            ))
          )}
        </div>
      </section>
    </div>
  )
}
