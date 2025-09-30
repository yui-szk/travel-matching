export function UserScreen() {
  return (
    <div className="h-full bg-gray-50 flex flex-col items-center justify-center">
      <div className="text-center">
        <div className="w-32 h-32 bg-gray-200 rounded-full mx-auto mb-4 flex items-center justify-center">
          <svg className="w-20 h-20 text-gray-400" fill="currentColor" viewBox="0 0 24 24">
            <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
          </svg>
        </div>
        <h2 className="text-xl font-semibold text-gray-700">ユーザープロフィール</h2>
        <p className="text-gray-500 mt-2">準備中</p>
      </div>
    </div>
  )
}