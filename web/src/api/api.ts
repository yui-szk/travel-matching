// バックエンドAPIとの通信をここで一元管理します
// APIのベースURL（開発時はlocalhost:8080）
import type {ApiError, Content, LikeContent, LikeRecordInput} from "../types/types.ts";


// APIのベースURL（開発時はlocalhost:8080）
// const API_BASE_URL = 'http://localhost:8080';
// 仕方なく。
const API_BASE_URL = 'https://intern-202509-stg-api-public-811168243.ap-northeast-1.elb.amazonaws.com';

// APIエラーをthrowするためのヘルパー関数
export const throwApiError = async (response: Response): Promise<never> => {
    const errorText = await response.text();
    const error: ApiError = {
        message: errorText || `HTTP Error: ${response.status}`,
        status: response.status
    };
    throw error;
};

// [GET] /contents
// コンテンツ情報取得
export const fetchContents = async (): Promise<Content[]> => {
    const response = await fetch(`${API_BASE_URL}/contents`)

    if (!response.ok) {
        await throwApiError(response)
    }

    const contents: Content[] = await response.json()

    return contents
}

// [GET] /contents/category?category_ids=xxx
// カテゴリIDでコンテンツ取得
export const fetchContentsByCategory = async (categoryId: number[]): Promise<Content[]> => {
    const ids = categoryId.join(',');
    console.log(ids);
    const response = await fetch(`${API_BASE_URL}/contents/category?category_ids=${ids}`)
    if (!response.ok) {
        await throwApiError(response)
    }
    const contents: Content[] = await response.json()
    return contents
}

// [GET] /likes
// Likeしたコンテンツ一覧取得
export const fetchLikeContents = async (): Promise<LikeContent[]> => {
    const response = await fetch(`${API_BASE_URL}/likes`)

    if (!response.ok) {
        await throwApiError(response)
    }

    return await response.json()
}

// [POST] /likes
// Likeリストに追加
export const createLikeRecord = async (input: LikeRecordInput): Promise<boolean> => {
    const response = await fetch(`${API_BASE_URL}/likes`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(input)
    })
    if (!response.ok) {
        await throwApiError(response)

    }
    return true
}