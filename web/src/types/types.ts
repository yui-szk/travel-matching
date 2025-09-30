// API のレスポンス型（エラー処理用）
export interface ApiError {
    message: string;       // エラーメッセージ
    status: number;        // HTTPステータスコード
}

export interface Content {
    id: number
    category: string
    title: string
    summary: string
    image_url: string
    description: string
    website_url: string
    location: string
    address: string
}

export interface LikeContent {
    id: number
    user_id: string
    title: string
    summary: string
    image_url: string
    location: string
}

export interface LikeRecordInput {
    user_id: number;
    content_id: number;
}
