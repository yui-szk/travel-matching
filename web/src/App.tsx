import { useState } from 'react'
import { SwipeCard } from "./components/SwipeCard.tsx";
import { CardModal } from "./components/CardModal.tsx";
import { LikedListModal } from "./components/LikedListModel.tsx";
import './App.css'

const dummyData = [
  {
    id: 1,
    category_id: 2,
    image_url: "/mountain-landscape.png",
    title: "青葉城",
    summary: "仙台市青葉区の城跡にある観光地",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区川内1",
    description:
      "青葉城は伊達政宗によって築かれた城で、現在は青葉城址公園として親しまれています。仙台市街を一望できる絶景スポットとしても有名です。",
    website_url: "https://example.com/aobajo",
  },
  {
    id: 2,
    category_id: 2,
    image_url: "/traditional-japanese-temple.jpg",
    title: "瑞鳳殿",
    summary: "伊達政宗の霊廟として建てられた",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区霊屋下23-2",
    description:
      "瑞鳳殿は伊達政宗の霊廟で、桃山様式の豪華絢爛な装飾が施されています。四季折々の美しい自然に囲まれた静寂な空間です。",
    website_url: "https://example.com/zuihoden",
  },
  {
    id: 3,
    category_id: 4,
    image_url: "/modern-art-museum.png",
    title: "仙台市博物館",
    summary: "仙台の歴史と文化を学べる",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区川内26",
    description:
      "仙台市博物館では、伊達家ゆかりの文化財や仙台の歴史を紹介しています。特別展示も定期的に開催されています。",
    website_url: "https://example.com/museum",
  },
  {
    id: 4,
    category_id: 2,
    image_url: "/beautiful-japanese-garden.jpg",
    title: "定禅寺通",
    summary: "ケヤキ並木が美しい通り",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区定禅寺通",
    description:
      "定禅寺通は仙台のメインストリートの一つで、美しいケヤキ並木で有名です。四季を通じて多くの人々に愛されています。",
    website_url: "https://example.com/jozenji",
  },
  {
    id: 5,
    category_id: 4,
    image_url: "/traditional-japanese-market.jpg",
    title: "仙台朝市",
    summary: "新鮮な海産物と地元の味",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区中央3-8-5",
    description: "仙台朝市は新鮮な海産物や地元の特産品が揃う活気ある市場です。朝早くから多くの人で賑わいます。",
    website_url: "https://example.com/asaichi",
  },
  {
    id: 6,
    category_id: 4,
    image_url: "/modern-shopping-district.jpg",
    title: "一番町",
    summary: "仙台最大の繁華街",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区一番町",
    description:
      "一番町は仙台最大の繁華街で、ショッピングやグルメを楽しめます。アーケード街として雨の日でも快適に過ごせます。",
    website_url: "https://example.com/ichibancho",
  },
  {
    id: 7,
    category_id: 4,
    image_url: "/beautiful-park-with-cherry-blossoms.jpg",
    title: "西公園",
    summary: "桜の名所として有名",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区桜ケ岡公園",
    description: "西公園は仙台市内でも有数の桜の名所です。春には多くの花見客で賑わい、美しい桜並木を楽しめます。",
    website_url: "https://example.com/nishikouen",
  },
  {
    id: 8,
    category_id: 2,
    image_url: "/traditional-japanese-shrine.jpg",
    title: "大崎八幡宮",
    summary: "国宝に指定された神社",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区八幡4-6-1",
    description: "大崎八幡宮は伊達政宗によって創建された神社で、本殿は国宝に指定されています。どんと祭でも有名です。",
    website_url: "https://example.com/hachiman",
  },
  {
    id: 9,
    category_id: 2,
    image_url: "/modern-observation-deck.jpg",
    title: "SS30展望フロア",
    summary: "地上30階からの絶景",
    location: "宮城県仙台市",
    address: "宮城県仙台市青葉区中央1-3-1",
    description:
      "SS30の30階にある展望フロアからは、仙台市街を360度見渡すことができます。夜景も美しく人気のスポットです。",
    website_url: "https://example.com/ss30",
  },
  {
    id: 10,
    category_id: 2,
    image_url: "/beautiful-waterfall-in-nature.jpg",
    title: "秋保大滝",
    summary: "日本三大名瀑の一つ",
    location: "宮城県仙台市",
    address: "宮城県仙台市太白区秋保町馬場",
    description:
      "秋保大滝は幅6m、落差55mの壮大な滝で、日本三大名瀑の一つに数えられています。四季折々の美しい景色を楽しめます。",
    website_url: "https://example.com/akiuootaki",
  },
]

function App() {
  const [cards, setCards] = useState(dummyData)
  const [selectedCard, setSelectedCard] = useState<(typeof dummyData)[0] | null>(null)
  const [currentIndex, setCurrentIndex] = useState(0)
  const [likedCards, setLikedCards] = useState<(typeof dummyData)[0][]>([])
  const [showLikedList, setShowLikedList] = useState(false)

  const handleSwipe = (direction: "left" | "right") => {
    if (direction === "right") {
      console.log("Liked:", cards[0]?.title)
      if (cards[0]) {
        setLikedCards((prev) => [...prev, cards[0]])
      }
    } else {
      console.log("Passed:", cards[0]?.title)
    }

    setCards((prev) => prev.slice(1))
    setCurrentIndex((prev) => prev + 1)
  }

  const handleCardClick = (card: (typeof dummyData)[0]) => {
    setSelectedCard(card)
  }

  const handleCloseModal = () => {
    setSelectedCard(null)
  }

  const handleRestart = () => {
    setCards(dummyData)
    setCurrentIndex(0)
    setLikedCards([])
  }

  const handleShowLikedList = () => {
    setShowLikedList(true)
  }
  return (
    <>
      <div className="min-h-screen bg-gradient-to-br from-pink-50 to-blue-50 flex flex-col items-center justify-center p-4">
        <div className="w-full max-w-sm mx-auto">
          <div className="relative h-[500px] mb-6">
            {cards.length === 0 ? (
              <div className="absolute inset-0 flex items-center justify-center">
                <div className="text-center text-gray-500">
                  <p className="text-lg font-medium mb-6">すべてのカードを見終わりました！</p>
                  <div className="flex flex-col gap-3">
                    <button
                      onClick={handleRestart}
                      className="px-6 py-3 bg-pink-500 text-white rounded-full hover:bg-pink-600 transition-colors font-medium"
                    >
                      もう一度始める
                    </button>
                    <button
                      onClick={handleShowLikedList}
                      className="px-6 py-3 bg-blue-500 text-white rounded-full hover:bg-blue-600 transition-colors font-medium"
                    >
                      いいねリストをみる
                    </button>
                  </div>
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
                  />
                ))
            )}
          </div>

          {cards.length > 0 && (
            <div className="text-center text-gray-600 font-medium mb-4">
              {currentIndex + 1}/{dummyData.length}
            </div>
          )}

          {cards.length > 0 && (
            <div className="flex justify-center mb-4">
              <button
                onClick={handleShowLikedList}
                className="px-4 py-2 bg-blue-500 text-white rounded-full hover:bg-blue-600 transition-colors text-sm font-medium flex items-center gap-2"
              >
                <svg className="w-4 h-4" fill="currentColor" viewBox="0 0 24 24">
                  <path d="M12 21.35l-1.45-1.32C5.4 15.36 2 12.28 2 8.5 2 5.42 4.42 3 7.5 3c1.74 0 3.41.81 4.5 2.09C13.09 3.81 14.76 3 16.5 3 19.58 3 22 5.42 22 8.5c0 3.78-3.4 6.86-8.55 11.54L12 21.35z" />
                </svg>
                いいねリスト ({likedCards.length})
              </button>
            </div>
          )}
        </div>

        {selectedCard && <CardModal card={selectedCard} onClose={handleCloseModal} />}

        {showLikedList && (
          <LikedListModal likedCards={likedCards} onClose={() => setShowLikedList(false)} onCardClick={handleCardClick} />
        )}
      </div>
    </>
  )
}

export default App
