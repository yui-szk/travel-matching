import {useState} from 'react'

const categories = [
    {id: 1, label: '食べ物', checked: false},
    {id: 2, label: '観光', checked: false},
    {id: 3, label: 'イベント', checked: false},
    {id: 4, label: '施設', checked: false},
]

export function SearchScreen() {
    const [selectedCategories, setSelectedCategories] = useState<number[]>([])

    const handleCategoryToggle = (categoryId: number) => {
        setSelectedCategories(prev =>
            prev.includes(categoryId)
                ? prev.filter(id => id !== categoryId)
                : [...prev, categoryId]
        )
    }

    const handleSearch = () => {
        console.log('Searching with categories:', selectedCategories)
    }

    return (
        <div className="h-full bg-gray-50 flex flex-col">
            <div className="bg-white shadow-sm p-4 mb-6">
                <h1 className="text-xl font-bold text-gray-800">カテゴリ検索</h1>
            </div>

            <div className="flex-1 px-4 overflow-y-auto">
                <div className="bg-white rounded-lg p-4 shadow-sm">
                    <h2 className="text-lg font-semibold mb-4 text-gray-700">カテゴリ</h2>

                    <div className="space-y-3">
                        {categories.map(category => (
                            <label
                                key={category.id}
                                className="flex items-center p-3 border rounded-lg cursor-pointer hover:bg-gray-50 transition-colors"
                            >
                                <input
                                    type="checkbox"
                                    checked={selectedCategories.includes(category.id)}
                                    onChange={() => handleCategoryToggle(category.id)}
                                    className="w-5 h-5 text-pink-500 rounded focus:ring-pink-500"
                                />
                                <span className="ml-3 text-gray-700">{category.label}</span>
                            </label>
                        ))}
                    </div>

                    <button
                        onClick={handleSearch}
                        className="w-full mt-6 py-3 bg-gray-700 text-white rounded-lg font-medium hover:bg-gray-800 transition-colors"
                    >
                        検索
                    </button>
                </div>
            </div>
        </div>
    )
}