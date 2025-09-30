import type React from "react"
import {useRef, useState} from "react"

interface Card {
    id: number
    image_url: string
    title: string
    summary: string
    location: string
    address: string
    description: string
    website_url: string
}

interface SwipeCardProps {
    card: Card
    index: number
    onSwipe?: (direction: "left" | "right") => void
    onClick?: () => void
    onSkip?: () => void
    onLike?: () => void
}

export function SwipeCard({card, index, onSwipe, onClick, onSkip, onLike}: SwipeCardProps) {
    const [isDragging, setIsDragging] = useState(false)
    const [dragOffset, setDragOffset] = useState({x: 0, y: 0})
    const [isExiting, setIsExiting] = useState(false)
    const [isLiked, setIsLiked] = useState(false)
    const cardRef = useRef<HTMLDivElement>(null)
    const startPos = useRef({x: 0, y: 0})

    const handleMouseDown = (e: React.MouseEvent) => {
        if (index !== 0) return
        setIsDragging(true)
        startPos.current = {x: e.clientX, y: e.clientY}
    }

    const handleMouseMove = (e: React.MouseEvent) => {
        if (!isDragging || index !== 0) return
        const deltaX = e.clientX - startPos.current.x
        const deltaY = e.clientY - startPos.current.y
        setDragOffset({x: deltaX, y: deltaY})
    }

    const handleMouseUp = () => {
        if (!isDragging || index !== 0) return
        setIsDragging(false)

        const threshold = 100
        if (Math.abs(dragOffset.x) > threshold && onSwipe) {
            const direction = dragOffset.x > 0 ? "right" : "left"
            setIsExiting(true)
            setTimeout(() => {
                onSwipe(direction)
            }, 300)
        } else {
            setDragOffset({x: 0, y: 0})
        }
    }

    const handleTouchStart = (e: React.TouchEvent) => {
        if (index !== 0) return
        setIsDragging(true)
        const touch = e.touches[0]
        startPos.current = {x: touch.clientX, y: touch.clientY}
    }

    const handleTouchMove = (e: React.TouchEvent) => {
        if (!isDragging || index !== 0) return
        const touch = e.touches[0]
        const deltaX = touch.clientX - startPos.current.x
        const deltaY = touch.clientY - startPos.current.y
        setDragOffset({x: deltaX, y: deltaY})
    }

    const handleTouchEnd = () => {
        if (!isDragging || index !== 0) return
        setIsDragging(false)

        const threshold = 100
        if (Math.abs(dragOffset.x) > threshold && onSwipe) {
            const direction = dragOffset.x > 0 ? "right" : "left"
            setIsExiting(true)
            setTimeout(() => {
                onSwipe(direction)
            }, 300)
        } else {
            setDragOffset({x: 0, y: 0})
        }
    }

    const rotation = dragOffset.x * 0.1
    const leftOpacity = Math.max(0, Math.min(1, -dragOffset.x / 100))
    const rightOpacity = Math.max(0, Math.min(1, dragOffset.x / 100))

    const cardStyle = {
        transform: `translateX(${isExiting ? (dragOffset.x > 0 ? 300 : -300) : dragOffset.x}px) translateY(${dragOffset.y * 0.1}px) rotate(${rotation}deg) scale(${1 - index * 0.05})`,
        zIndex: 3 - index,
        top: `${index * 10}px`,
        transition: isDragging ? "none" : "transform 0.6s ease-out, opacity 0.6s ease-out",
        opacity: isExiting ? 0 : 1,
        cursor: index === 0 ? (isDragging ? "grabbing" : "grab") : "default",
    }

    const handleCardClick = (e: React.MouseEvent) => {
        // ボタンクリック時はカード詳細を開かない
        const target = e.target as HTMLElement
        // ボタンまたはその子要素（SVG、path）がクリックされた場合
        if (target.closest('button') || target.tagName === 'svg' || target.tagName === 'path') {
            return
        }
        if (onClick) {
            onClick()
        }
    }

    return (
        <div
            ref={cardRef}
            className="absolute inset-0"
            style={cardStyle}
            onMouseDown={handleMouseDown}
            onMouseMove={handleMouseMove}
            onMouseUp={handleMouseUp}
            onMouseLeave={handleMouseUp}
            onTouchStart={handleTouchStart}
            onTouchMove={handleTouchMove}
            onTouchEnd={handleTouchEnd}
            onClick={handleCardClick}
        >
            <div className="w-full h-full bg-white rounded-2xl shadow-xl overflow-hidden relative">
                {index === 0 && (
                    <>
                        <div
                            className="absolute inset-0 bg-gray-900/50 flex items-center justify-center z-10 transition-opacity duration-200"
                            style={{opacity: leftOpacity}}
                        >
                            <div className="text-white text-2xl font-bold bg-gray-800 px-6 py-3 rounded-full">イマイチ
                            </div>
                        </div>

                        <div
                            className="absolute inset-0 bg-pink-500/50 flex items-center justify-center z-10 transition-opacity duration-200"
                            style={{opacity: rightOpacity}}
                        >
                            <div
                                className="text-white text-2xl font-bold bg-pink-600 px-6 py-3 rounded-full flex items-center gap-2">
                                <svg className="w-6 h-6" fill="currentColor" viewBox="0 0 24 24">
                                    <path
                                        d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z"/>
                                </svg>
                                いいかも！
                            </div>
                        </div>
                    </>
                )}

                <div className="h-3/5 sm:h-2/3 relative overflow-hidden">
                    <img src={card.image_url || "/placeholder.svg"} alt={card.title}
                         className="w-full h-full object-cover"/>
                </div>

                <div className="h-2/5 sm:h-1/3 p-4 sm:p-5 flex flex-col justify-between relative">
                    <div>
                        <h3 className="text-xl font-bold text-gray-800 mb-1">{card.title}</h3>
                        <p className="text-sm text-gray-600 mb-2">{card.summary}</p>
                    </div>

                    <div className="flex items-center justify-between">
                        <div className="flex items-center text-xs text-gray-500">
                            <svg className="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 24 24">
                                <path
                                    d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z"/>
                            </svg>
                            {card.location}
                        </div>
                    </div>

                    {index === 0 && (
                        <>
                            {onSkip && (
                                <button
                                    onClick={(e) => {
                                        e.stopPropagation()
                                        // 左スワイプのアニメーションを実行
                                        setDragOffset({x: -100, y: 0})
                                        setIsExiting(true)
                                        setTimeout(() => {
                                            onSkip()
                                        }, 600)
                                    }}
                                    className="absolute bottom-2 left-2 bg-black/60 hover:bg-black/80 rounded-full p-2 transition-colors z-20"
                                    aria-label="イマイチ"
                                >
                                    <svg className="w-5 h-5 text-white" fill="none" stroke="currentColor"
                                         viewBox="0 0 24 24">
                                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2}
                                              d="M15 19l-7-7 7-7"/>
                                    </svg>
                                </button>
                            )}

                            {onLike && (
                                <button
                                    onClick={(e) => {
                                        e.stopPropagation()
                                        setIsLiked(true)
                                        // 右スワイプのアニメーションを実行
                                        setDragOffset({x: 100, y: 0})
                                        setIsExiting(true)
                                        setTimeout(() => {
                                            onLike()
                                        }, 600)
                                    }}
                                    className="absolute bottom-2 right-2 bg-black/60 hover:bg-black/80 rounded-full p-2 transition-colors z-20"
                                    aria-label="いいね"
                                >
                                    <svg className={`w-5 h-5 ${isLiked ? 'text-red-400' : 'text-gray-400'}`} fill="currentColor" viewBox="0 0 24 24">
                                        <path
                                            d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z"/>
                                    </svg>
                                </button>
                            )}
                        </>
                    )}
                </div>
            </div>
        </div>
    )
}
