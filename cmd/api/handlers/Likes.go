package handlers
import (
	"database/sql"
	"encoding/json"
	"net/http"
	"log"
	"github.com/TechLoCo/intern-202509-regional-app/cmd/api/models"
)

//AIで生成したコードを対話しながら改良しました(ベースはAIです)========================
type LikesHandler struct {
	db *sql.DB
}

func NewLikesHandler(db *sql.DB) *LikesHandler {
	return &LikesHandler{
		db: db,
	}
}

//GETかPOSTの判別
func (h *LikesHandler) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	switch r.Method {
	case http.MethodGet:
		h.GetLikedHandler(w, r)//GET処理
	case http.MethodPost:
		h.PostLikesHandler(w, r)//POST処理
	default:
		http.Error(w, "method not allowed", http.StatusMethodNotAllowed)
	}
}


//GET処理(`likes`テーブル入っているcontent_idを取得し、必要なデータを取得する)===========================================================
func (h *LikesHandler)GetLikedHandler(w http.ResponseWriter, r *http.Request){
    contents, err := models.GetLikedContents(h.db)
    if err != nil {
        http.Error(w, err.Error(), http.StatusInternalServerError)
        return
    }
    // JSONで返す
    w.Header().Set("Content-Type", "application/json")
    json.NewEncoder(w).Encode(contents)
    }
//AIで生成したコードを対話しながら改良しました(ベースはAIです)========================



//POST処理(likeをしたものをlikesテーブルに追加する)==============================================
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
func (h *LikesHandler) PostLikesHandler(w http.ResponseWriter, r *http.Request) {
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

	// エラーハンドリングのやり方もAIに聞きました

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
			ID:        int(likeID),
			UserID:    req.UserID,
			ContentID: req.ContentID,
		},
	})
}
