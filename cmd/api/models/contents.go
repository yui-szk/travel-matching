package models

import (
	"database/sql"
)

// データベースの構造に合わせてフィールドを定義
type Content struct {
	ID          int
	CategoryID  int
	ImageURL    string
	Title       string
	Summary     sql.NullString // NULLを許容するTEXT/VARCHARカラムにはsql.NullStringを使用 AIで調べた
	Description sql.NullString
	WebsiteURL  sql.NullString
	Location    sql.NullString
	Address     sql.NullString
}

// データベースの構造に合わせてフィールドを定義
type Content_category struct {
	ID   int    `json:"id"`
	Name string `json:"name"`
}

// レスポンス用構造体
type ResContent struct {
	ID          int    `json:"id"`
	Category    string `json:"category"`
	ImageURL    string `json:"image_url"`
	Title       string `json:"title"`
	Summary     string `json:"summary"` // NULLを許容するTEXT/VARCHARカラムにはsql.NullStringを使用 AIで調べた
	Description string `json:"description"`
	WebsiteURL  string `json:"website_url"`
	Location    string `json:"location"`
	Address     string `json:"address"`
}
