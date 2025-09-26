package models

// User は `users` テーブルの id と name を表します
type User struct {
	ID   int    `json:"id"`
	Name string `json:"name"`
}
