import type {Content, LikeContent} from "../types/types";

interface LikedListScreenProps {
    likedCards: LikeContent[]
    onCardClick: (card: Content | LikeContent) => void
}

export function LikedListScreen({likedCards, onCardClick}: LikedListScreenProps) {
    return (
        <div className="h-full bg-gray-50 flex flex-col">
            <div className="bg-white shadow-sm p-4 mb-6">
                <h1 className="text-xl font-bold text-gray-800">Like一覧</h1>
            </div>

            <div className="flex-1 px-4 overflow-y-auto">
                {likedCards.length === 0 ? (
                    <div className="text-center py-8">
                        <p className="text-gray-500">まだLikeしたコンテンツがありません</p>
                    </div>
                ) : (
                    <div className="grid grid-cols-2 gap-4">
                        {likedCards.map((card) => (
                            <div
                                key={card.id}
                                onClick={() => onCardClick(card)}
                                className="bg-white rounded-lg shadow-sm overflow-hidden cursor-pointer hover:shadow-md transition-shadow"
                            >
                                <div className="aspect-square relative overflow-hidden">
                                    <img
                                        src={card.image_url || "/placeholder.svg"}
                                        alt={card.title}
                                        className="w-full h-full object-cover"
                                    />
                                </div>
                                <div className="p-3">
                                    <h3 className="font-semibold text-sm text-gray-800 truncate">{card.title}</h3>
                                    <p className="text-xs text-gray-500 mt-1 truncate">{card.location}</p>
                                </div>
                            </div>
                        ))}
                    </div>
                )}
            </div>
        </div>
    )
}