import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { fetchWithCredentials } from '../api/client'
import { useAuth } from '../contexts/AuthContext'
import { useLanguage } from '../contexts/LanguageContext'
import { useSchoolIndex } from '../hooks/useSchoolIndex'
import type { SchoolNode } from '../api/philosophy'

export type ContentCardData = {
  id: number
  title?: string | null
  content?: string | null
  contentEn?: string | null
  likeCount?: number
  isLiked?: boolean
  school?: {
    id?: number
    displayName?: string
    name?: string
    nameEn?: string | null
    parent?: {
      id?: number
      displayName?: string
      name?: string
      nameEn?: string | null
    } | null
  } | null
  philosopher?: {
    id?: number
    displayName?: string
    name?: string
    nameEn?: string | null
    dateRange?: string | null
  } | null
}

type ContentCardProps = {
  item: ContentCardData
  showLikeButton?: boolean
  onLikeToggle?: (contentId: number, isLiked: boolean, likeCount: number) => void
  t?: (zh: string, en: string) => string
  /** 详情页已经在这条内容上，卡片不再跳转到自己。 */
  navigateOnClick?: boolean
}

type SchoolLabel = NonNullable<ContentCardData['school']> | NonNullable<NonNullable<ContentCardData['school']>['parent']>

function getLocalizedName(
  entity: { displayName?: string; name?: string; nameEn?: string | null } | null | undefined,
  language: 'zh' | 'en'
) {
  if (!entity) return ''
  if (language === 'en' && entity.nameEn) return entity.nameEn
  return entity.displayName || entity.name || ''
}

function getLocalizedText(data: ContentCardData, language: 'zh' | 'en') {
  if (language === 'en' && data.contentEn) return data.contentEn
  return data.content || data.contentEn || ''
}

function lineageLabel(
  school: { displayName?: string; name?: string; nameEn?: string | null },
  language: 'zh' | 'en',
) {
  if (language === 'en') return school.nameEn || school.displayName || school.name || ''
  return school.name || school.displayName || school.nameEn || ''
}

function schoolLineage(
  school: ContentCardData['school'],
  byId: Map<number, SchoolNode>,
): SchoolLabel[] {
  if (!school) return []

  if (school.id != null && byId.has(school.id)) {
    const chain: SchoolNode[] = []
    const seen = new Set<number>()
    let current: SchoolNode | undefined = byId.get(school.id)
    while (current && !seen.has(current.id)) {
      seen.add(current.id)
      chain.push(current)
      current = current.parentId != null ? byId.get(current.parentId) : undefined
    }
    return chain.reverse()
  }

  const fallback: SchoolLabel[] = []
  if (school.parent) fallback.push(school.parent)
  fallback.push(school)
  return fallback
}

export function ContentCard({
  item,
  showLikeButton = false,
  onLikeToggle,
  t = (zh) => zh,
  navigateOnClick = true,
}: ContentCardProps) {
  const { language } = useLanguage()
  const { authenticated } = useAuth()
  const navigate = useNavigate()
  const schoolsById = useSchoolIndex()
  const showLike = showLikeButton && authenticated
  const [isLiked, setIsLiked] = useState(item.isLiked ?? false)
  const [loading, setLoading] = useState(false)

  useEffect(() => {
    setIsLiked(item.isLiked ?? false)
  }, [item.isLiked])
  const localizedText = getLocalizedText(item, language).trim()
  const lineage = schoolLineage(item.school, schoolsById)
    .map((school) => ({ school, label: lineageLabel(school, language) }))
    .filter((entry) => entry.label)

  const handleCardClick = () => {
    navigate(`/content/${item.id}`)
  }

  const handleLikeClick = async (e: React.MouseEvent) => {
    e.stopPropagation()
    if (loading) return
    setLoading(true)
    try {
      const res = await fetchWithCredentials('/api/likes/toggle', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: `entityType=CONTENT&entityId=${item.id}`,
      })
      const data = await res.json()
      if (data.success) {
        setIsLiked(data.isLiked)
        onLikeToggle?.(item.id, data.isLiked, data.likeCount)
      } else if (data.message === '请先登录' || data.message?.includes('login')) {
        window.location.href = '/login?redirect=' + encodeURIComponent(window.location.pathname)
      }
    } finally {
      setLoading(false)
    }
  }

  return (
    <article
      role={navigateOnClick ? 'button' : undefined}
      tabIndex={navigateOnClick ? 0 : undefined}
      onClick={navigateOnClick ? handleCardClick : undefined}
      onKeyDown={navigateOnClick ? (e) => e.key === 'Enter' && handleCardClick() : undefined}
      className={`group relative rounded-lg border p-6 transition-all duration-300${navigateOnClick ? ' hover:shadow-md cursor-pointer' : ''}`}
      style={{ borderColor: 'var(--border-primary)', background: 'var(--bg-primary)' }}
    >
      <div className="flex items-start justify-between gap-3 mb-2">
        <div className="min-w-0 flex-1">
          <div className="flex flex-wrap items-center gap-x-1.5 gap-y-1">
            {lineage.map(({ school, label }, index) => (
              <span key={school.id ?? `${label}-${index}`} className="inline-flex items-center gap-1.5">
                {index > 0 ? (
                  <span className="text-xs" style={{ color: 'var(--text-tertiary)' }} aria-hidden="true">
                    ·
                  </span>
                ) : null}
                {school.id != null ? (
                  <Link
                    to={`/schools?schoolId=${school.id}`}
                    className="text-xs hover:underline"
                    style={{ color: 'var(--text-primary)' }}
                    onClick={(e) => e.stopPropagation()}
                  >
                    {label}
                  </Link>
                ) : (
                  <span className="text-xs" style={{ color: 'var(--text-primary)' }}>
                    {label}
                  </span>
                )}
              </span>
            ))}
          </div>
        </div>
        {showLike && (
          <button
            type="button"
            className="flex-shrink-0 flex items-center justify-center w-9 h-9 rounded-full transition-opacity duration-300 opacity-100 lg:opacity-0 lg:group-hover:opacity-100 hover:bg-red-50"
            onClick={handleLikeClick}
            title={isLiked ? t('取消点赞', 'Unlike') : t('点赞', 'Like')}
            disabled={loading}
          >
            {loading ? (
              <i className="fa-solid fa-spinner fa-spin text-sm text-gray-400" />
            ) : (
              <i
                className={
                  isLiked
                    ? 'fa-solid fa-heart text-red-500'
                    : 'fa-regular fa-heart text-gray-400 hover:text-red-500 transition-colors duration-200'
                }
              />
            )}
          </button>
        )}
      </div>

      {item.title && (
        <h4 className="font-semibold mb-2">
          {item.title}
        </h4>
      )}
      <p className="text-sm whitespace-pre-wrap">
        {localizedText || t('暂无内容', 'No content yet')}
      </p>
      {item.philosopher && (
        <p className="text-xs mt-3" style={{ color: 'var(--text-secondary)' }}>
          {item.philosopher.id != null ? (
            <Link
              to={`/philosophers?philosopherId=${item.philosopher.id}`}
              className="hover:underline hover:opacity-80 transition-opacity"
              onClick={(e) => e.stopPropagation()}
            >
              {getLocalizedName(item.philosopher, language)}
            </Link>
          ) : (
            getLocalizedName(item.philosopher, language)
          )}
          {item.philosopher.dateRange ? ` · ${item.philosopher.dateRange}` : ''}
        </p>
      )}
    </article>
  )
}
