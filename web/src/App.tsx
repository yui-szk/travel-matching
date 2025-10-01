import {useEffect, useState} from 'react'
import {SwipeCard} from "./components/SwipeCard.tsx";
import {CardModal} from "./components/CardModal.tsx";
import {SearchScreen} from "./components/SearchScreen.tsx";
import {LikedListScreen} from "./components/LikedListScreen.tsx";
import {UserScreen} from "./components/UserScreen.tsx";
import './App.css'
import type {Content, LikeContent} from "./types/types.ts";
import {fetchContents, fetchLikeContents, createLikeRecord} from "./api/api.ts";


function App() {
    const [cards, setCards] = useState<Content[]>([])
    const [selectedCard, setSelectedCard] = useState<Content | null>(null)
    const [currentIndex, setCurrentIndex] = useState(0)
    const [likedCards, setLikedCards] = useState<LikeContent[]>([])
    const [activeTab, setActiveTab] = useState<'home' | 'search' | 'likes' | 'user'>('home')

    useEffect(() => {
        const loadContents = async () => {
            const contents = await fetchContents();
            setCards(contents);
        };
        loadContents();
    }, []);

    // Likeリストタブに遷移したときにLikeコンテンツを取得
    useEffect(() => {
        if (activeTab === 'likes') {
            const loadLikeContents = async () => {
                try {
                    const likeContents = await fetchLikeContents();
                    setLikedCards(likeContents);
                } catch (error) {
                    console.error('Failed to fetch like contents:', error);
                }
            };
            loadLikeContents();
        }
    }, [activeTab]);

    const handleSwipe = async (direction: "left" | "right") => {
        if (direction === "right") {
            console.log("Liked:", cards[0]?.title)
            if (cards[0]) {
                try {
                    // APIを呼び出してLikeを追加
                    await createLikeRecord({
                        user_id: 1, // HACK: 仮のユーザーID
                        content_id: cards[0].id
                    });

                    // API呼び出し成功時はローカル状態は更新しない
                    // Likeリストタブに遷移した時に最新データを取得する
                } catch (error) {
                    console.error('Failed to create like record:', error);
                }
            }
        } else {
            console.log("Passed:", cards[0]?.title)
        }

        setCards((prev) => prev.slice(1))
        setCurrentIndex((prev) => prev + 1)
    }

    const handleSkip = () => {
        console.log("Skipped:", cards[0]?.title)
        setCards((prev) => prev.slice(1))
        setCurrentIndex((prev) => prev + 1)
    }

    const handleLike = async () => {
        console.log("Liked via button:", cards[0]?.title)
        if (cards[0]) {
            try {
                // APIを呼び出してLikeを追加
                await createLikeRecord({
                    user_id: 1, // HACK: 仮のユーザーID
                    content_id: cards[0].id
                });

                // API呼び出し成功時はローカル状態は更新しない
                // Likeリストタブに遷移した時に最新データを取得する
            } catch (error) {
                console.error('Failed to create like record:', error);
            }
        }
        setCards((prev) => prev.slice(1))
        setCurrentIndex((prev) => prev + 1)
    }

    const handleCardClick = (card: Content | LikeContent) => {
        // Contentの場合のみ詳細モーダルを表示
        if ('category' in card) {
            setSelectedCard(card as Content)
        }
        // LikeContentの場合は何もしない（詳細情報が不足しているため）
    }

    const handleCloseModal = () => {
        setSelectedCard(null)
    }

    const handleRestart = async () => {
        const contents = await fetchContents();
        setCards(contents)
        setCurrentIndex(0)
    }

    const renderContent = () => {
        switch (activeTab) {
            case 'home':
                return (
                    <div className="h-full flex flex-col items-center justify-center p-4">
                        <div className="w-full max-w-md mx-auto lg:max-w-lg">
                            <div className="relative h-[400px] sm:h-[500px] md:h-[550px] lg:h-[600px] mb-6">
                                {cards.length === 0 ? (
                                    <div className="absolute inset-0 flex items-center justify-center">
                                        <div className="text-center text-gray-500">
                                            <p className="text-lg font-medium mb-6">すべてのカードを見終わりました！</p>
                                            <button
                                                onClick={handleRestart}
                                                className="px-6 py-3 bg-pink-500 text-white rounded-full hover:bg-pink-600 transition-colors font-medium"
                                            >
                                                もう一度始める
                                            </button>
                                        </div>
                                    </div>
                                ) : (
                                    cards
                                        .slice(0, 3)
                                        .map((card, index) => (
                                            <SwipeCard
                                                key={card.id}
                                                card={card}
                                                index={index}
                                                onSwipe={index === 0 ? handleSwipe : undefined}
                                                onClick={index === 0 ? () => handleCardClick(card) : undefined}
                                                onSkip={index === 0 ? handleSkip : undefined}
                                                onLike={index === 0 ? handleLike : undefined}
                                            />
                                        ))
                                )}
                            </div>
                            {cards.length > 0 && (
                                <div className="text-center text-gray-600 font-medium">
                                    {currentIndex + 1} / {cards.length + currentIndex}
                                </div>
                            )}
                        </div>
                    </div>
                );
            case 'search':
                return <SearchScreen setCards={setCards} setActiveTab={setActiveTab} />;
            case 'likes':
                return <LikedListScreen likedCards={likedCards} onCardClick={handleCardClick}/>;
            case 'user':
                return <UserScreen/>;
            default:
                return null;
        }
    }

    return (
        <div className="min-h-screen bg-gradient-to-br from-pink-50 to-blue-50 flex flex-col">
            <div className="flex-1 overflow-y-auto pb-16">
                {renderContent()}
            </div>

            {/* Bottom Navigation - Fixed */}
            <div className="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 z-50">
                <div className="flex justify-around py-2 md:py-3 max-w-2xl mx-auto">
                    <button
                        onClick={() => setActiveTab('home')}
                        className={`flex flex-col items-center p-2 ${activeTab === 'home' ? 'text-pink-500' : 'text-gray-400'}`}
                    >
                        <svg className="w-6 h-6" fill="currentColor" viewBox="0 0 24 24">
                            <path d="M10 20v-6h4v6h5v-8h3L12 3 2 12h3v8z"/>
                        </svg>
                        <span className="text-xs mt-1">ホーム</span>
                    </button>

                    <button
                        onClick={() => setActiveTab('search')}
                        className={`flex flex-col items-center p-2 ${activeTab === 'search' ? 'text-pink-500' : 'text-gray-400'}`}
                    >
                        <svg className="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2}
                                  d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                        </svg>
                        <span className="text-xs mt-1">検索</span>
                    </button>

                    <button
                        onClick={() => setActiveTab('likes')}
                        className={`flex flex-col items-center p-2 ${activeTab === 'likes' ? 'text-pink-500' : 'text-gray-400'}`}
                    >
                        <svg className="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2}
                                  d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/>
                        </svg>
                        <span className="text-xs mt-1">Likeリスト</span>
                    </button>

                    <button
                        onClick={() => setActiveTab('user')}
                        className={`flex flex-col items-center p-2 ${activeTab === 'user' ? 'text-pink-500' : 'text-gray-400'}`}
                    >
                        <svg className="w-6 h-6" fill="currentColor" viewBox="0 0 24 24">
                            <path
                                d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                        </svg>
                        <span className="text-xs mt-1">ユーザー</span>
                    </button>
                </div>
            </div>

            {selectedCard && <CardModal card={selectedCard} onClose={handleCloseModal}/>}
        </div>
    )
}

export default App
