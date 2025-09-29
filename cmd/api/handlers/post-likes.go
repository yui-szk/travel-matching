package handlers

import (
	"database/sql"
	"encoding/json"
	"log"
	"net/http"

	"github.com/TechLoCo/intern-202509-regional-app/cmd/api/models"
)

type LikeHandler struct {
	db *sql.DB
}

func NewLikeHandler(db *sql.DB) *LikeHandler {
	return &LikeHandler{
		db: db,
	}
}

// PostLikesRequest はいいね追加リクエストの構造体です
type PostLikesRequest struct {
	UserID    int `json:"user_id"`
	ContentID int `json:"content_id"`
}

// PostLikesResponse はいいね追加レスポンスの構造体です
type PostLikesResponse struct {
	Success bool         `json:"success"`
	Message string       `json:"message,omitempty"`
	Data    *models.Like `json:"data,omitempty"`
	Error   string       `json:"error,omitempty"`
}

// AddLike はユーザーのいいねをLikeリストに追加する
func (h *LikeHandler) PostLikesHandler(w http.ResponseWriter, r *http.Request) {
	// POSTリクエスト以外は拒否
	if r.Method != http.MethodPost {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	// Content-Typeをjsonに設定
	w.Header().Set("Content-Type", "application/json")

	// リクエストボディからデータを取得
	var req PostLikesRequest
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		w.WriteHeader(http.StatusBadRequest)
		json.NewEncoder(w).Encode(PostLikesResponse{
			Success: false,
			Error:   "無効なリクエストです",
		})
		return
	}

	// user_id と content_id のバリデーション
	// わからない構文をAIに聞きながら書いた
	if req.UserID == 0 || req.ContentID == 0 {
		w.WriteHeader(http.StatusBadRequest)
		json.NewEncoder(w).Encode(PostLikesResponse{
			Success: false,
			Error:   "user_idとcontent_idは必須です",
		})
		return
	}

	// 既にLike済みになっているか確認
	var exists bool
	err := h.db.QueryRow(
		"SELECT EXISTS(SELECT 1 FROM likes WHERE user_id = ? AND content_id = ?)",
		req.UserID, req.ContentID,
	).Scan(&exists)

	// AIにステータスコード500を送るための方法を聞いた
	if err != nil {
		log.Printf("DB query error: %v", err)
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(PostLikesResponse{
			Success: false,
			Error:   "サーバーエラーが発生しました",
		})
		return
	}

	// AIにステータスコード400を送るための方法を聞いた
	if exists {
		w.WriteHeader(http.StatusBadRequest)
		json.NewEncoder(w).Encode(PostLikesResponse{
			Success: false,
			Error:   "既にLike済みになっています",
		})
		return
	}

	// likesテーブルにINSERT
	result, err := h.db.Exec(
		"INSERT INTO likes (user_id, content_id) VALUES (?, ?)",
		req.UserID, req.ContentID,
	)

	// エラーハンドリングはAIに任せました

	// サーバーエラーチェック
	if err != nil {
		log.Printf("DB insert error: %v", err)
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(PostLikesResponse{
			Success: false,
			Error:   "サーバーエラーが発生しました",
		})
		return
	}

	// 挿入されたIDを取得
	likeID, err := result.LastInsertId()
	if err != nil {
		log.Printf("LastInsertId error: %v", err)
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(PostLikesResponse{
			Success: false,
			Error:   "サーバーエラーが発生しました",
		})
		return
	}

	// 成功レスポンス
	w.WriteHeader(http.StatusCreated)
	json.NewEncoder(w).Encode(PostLikesResponse{
		Success: true,
		Message: "Likeリストに追加しました",
		Data: &models.Like{
			ID:        int(likeID), // 実際に保存されたID
			UserID:    req.UserID,
			ContentID: req.ContentID,
		},
	})
}
