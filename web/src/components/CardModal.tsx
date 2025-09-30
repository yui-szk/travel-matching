import {useEffect, useState} from "react"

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

interface CardModalProps {
    card: Card
    onClose: () => void
}

export function CardModal({card, onClose}: CardModalProps) {
    const [isVisible, setIsVisible] = useState(false)

    useEffect(() => {
        setIsVisible(true)
    }, [])

    const handleClose = () => {
        setIsVisible(false)
        setTimeout(onClose, 200)
    }

    return (
        <div
            className={`fixed inset-0 bg-black/50 flex items-center justify-center p-4 z-[100] transition-opacity duration-200 ${
                isVisible ? "opacity-100" : "opacity-0"
            }`}
            onClick={handleClose}
        >
            <div
                className={`bg-white rounded-2xl max-w-md w-full max-h-[80vh] overflow-y-auto transition-all duration-200 ${
                    isVisible ? "scale-100 opacity-100" : "scale-90 opacity-0"
                }`}
                onClick={(e) => e.stopPropagation()}
            >
                <div className="relative">
                    <img
                        src={card.image_url || "/placeholder.svg"}
                        alt={card.title}
                        className="w-full h-48 object-cover rounded-t-2xl"
                    />
                    <button
                        onClick={handleClose}
                        className="absolute top-4 right-4 bg-white/80 hover:bg-white rounded-full p-2 transition-colors"
                    >
                        <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2}
                                  d="M6 18L18 6M6 6l12 12"/>
                        </svg>
                    </button>
                </div>

                <div className="p-6">
                    <h2 className="text-2xl font-bold text-gray-800 mb-2">{card.title}</h2>
                    <p className="text-gray-600 mb-4">{card.summary}</p>
                    <p className="text-gray-700 mb-4">{card.description}</p>

                    <div className="space-y-2 text-sm text-gray-600">
                        <div className="flex items-center">
                            <svg className="w-4 h-4 mr-2" fill="currentColor" viewBox="0 0 24 24">
                                <path
                                    d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5c-1.38 0-2.5-1.12-2.5-2.5s1.12-2.5 2.5-2.5 2.5 1.12 2.5 2.5-1.12 2.5-2.5 2.5z"/>
                            </svg>
                            {card.address}
                        </div>
                        <div className="flex items-center">
                            <svg className="w-4 h-4 mr-2" fill="currentColor" viewBox="0 0 24 24">
                                <path
                                    d="M3.9 12c0-1.71 1.39-3.1 3.1-3.1h4V7H6.99C4.58 7 2.6 8.98 2.6 11.39v1.22C2.6 15.02 4.58 17 6.99 17H11v-1.9H7c-1.71 0-3.1-1.39-3.1-3.1z"/>
                                <path
                                    d="M13 7v1.9h4c1.71 0 3.1 1.39 3.1 3.1s-1.39 3.1-3.1 3.1H13V17h4.01C19.42 17 21.4 15.02 21.4 12.61v-1.22C21.4 8.98 19.42 7 17.01 7H13z"/>
                            </svg>
                            <a
                                href={card.website_url}
                                target="_blank"
                                rel="noopener noreferrer"
                                className="text-blue-500 hover:underline"
                            >
                                詳細を見る
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    )
}
