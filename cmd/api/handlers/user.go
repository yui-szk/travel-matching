package handlers

import (
	"database/sql"
	"encoding/json"
	"log"
	"net/http"

	"github.com/TechLoCo/intern-202509-regional-app/cmd/api/models"
)

// UserHandler はユーザーに関するHTTPハンドラーを提供します
type UserHandler struct {
	db *sql.DB
}

// NewUserHandler は新しいUserHandlerインスタンスを作成します
func NewUserHandler(db *sql.DB) *UserHandler {
	return &UserHandler{
		db: db,
	}
}

// FindUserByName は name クエリパラメータに基づいてユーザーを検索し、JSONで返します
func (h *UserHandler) FindUserByName(w http.ResponseWriter, r *http.Request) {
	// GETリクエスト以外は拒否
	if r.Method != http.MethodGet {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	// URLクエリから 'name' パラメータを取得
	name := r.URL.Query().Get("name")
	if name == "" {
		http.Error(w, "Query parameter 'name' is required", http.StatusBadRequest)
		return
	}

	// データベースからユーザーを検索
	// models.User構造体に合わせ、idとnameのみを取得するように修正
	sqlQuery := "SELECT id, name FROM users WHERE name = ?"

	rows, err := h.db.Query(sqlQuery, name)
	if err != nil {
		log.Printf("DB query error: %v", err)
		http.Error(w, "Database query failed", http.StatusInternalServerError)
		return
	}
	defer rows.Close()

	var users []models.User
	for rows.Next() {
		var user models.User
		// models.User構造体のフィールドに合わせてスキャンを修正
		err := rows.Scan(&user.ID, &user.Name)
		if err != nil {
			log.Printf("Rows scan error: %v", err)
			http.Error(w, "Failed to scan database row", http.StatusInternalServerError)
			return
		}
		users = append(users, user)
	}

	if err := rows.Err(); err != nil {
		log.Printf("Rows iteration error: %v", err)
		http.Error(w, "Failed during database iteration", http.StatusInternalServerError)
		return
	}

	// JSONレスポンスを生成
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	if len(users) == 0 {
		w.WriteHeader(http.StatusNotFound)
		json.NewEncoder(w).Encode([]models.User{})
		return
	}

	if err := json.NewEncoder(w).Encode(users); err != nil {
		log.Printf("JSON encode error: %v", err)
		http.Error(w, "Failed to encode JSON response", http.StatusInternalServerError)
	}
}
