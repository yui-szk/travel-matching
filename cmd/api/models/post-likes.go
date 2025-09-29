package models

// Like は `user_likes` テーブルの id, user_id, content_id を表します
type Like struct {
	ID        int `json:"id"`
	UserID    int `json:"user_id"`
	ContentID int `json:"content_id"`
}
