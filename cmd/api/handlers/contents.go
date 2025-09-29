package handlers

import (
	"database/sql"
	"encoding/json"
	"log"
	"net/http"

	"github.com/TechLoCo/intern-202509-regional-app/cmd/api/models"
)

type ContentsHandler struct {
	db *sql.DB
}

func NewContensHandler(db *sql.DB) *ContentsHandler {
	return &ContentsHandler{
		db: db,
	}
}

func (h *ContentsHandler) GetContens(w http.ResponseWriter, r *http.Request) {
	// GETリクエスト以外は拒否
	if r.Method != http.MethodGet {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	// データベースからコンテンツを取得 SQL文はAI使用
	sqlQueryContents := `
		SELECT
			id, category_id, image_url, title, summary, description, website_url, location, address
		FROM
			contents
		ORDER BY
			RAND()
		LIMIT 10;
	`

	rowsContents, err := h.db.Query(sqlQueryContents) // データの取得
	if err != nil {
		log.Printf("DB query error: %v", err)
		http.Error(w, "Database query failed", http.StatusInternalServerError)
		return
	}
	defer rowsContents.Close()

	var items []models.Content
	for rowsContents.Next() {
		var item models.Content
		err := rowsContents.Scan(&item.ID, &item.CategoryID, &item.ImageURL, &item.Title, &item.Summary, &item.Description, &item.WebsiteURL, &item.Location, &item.Address)
		if err != nil {
			log.Printf("Rows scan error: %v", err)
			http.Error(w, "Failed to scan database row", http.StatusInternalServerError)
			return
		}
		items = append(items, item)
	}

	// rowsContentsの反復処理中にエラーが発生した場合のチェック
	if err := rowsContents.Err(); err != nil {
		log.Printf("Rows iteration error: %v", err)
		http.Error(w, "Failed during database iteration", http.StatusInternalServerError)
		return
	}

	// データベースからコンテンツカテゴリーを取得
	sqlQueryCategory := `SELECT id ,name FROM content_categories`

	rowsCategory, err := h.db.Query(sqlQueryCategory) // データの取得
	if err != nil {
		log.Printf("DB query error: %v", err)
		http.Error(w, "Database query failed", http.StatusInternalServerError)
		return
	}
	defer rowsCategory.Close()

	var categories []models.Content_category
	for rowsCategory.Next() {
		var category models.Content_category
		err := rowsCategory.Scan(&category.ID, &category.Name)
		if err != nil {
			log.Printf("Rows scan error: %v", err)
			http.Error(w, "Failed to scan database row", http.StatusInternalServerError)
			return
		}
		categories = append(categories, category)
	}

	// rowsCastegoryの反復処理中にエラーが発生した場合のチェック
	if err := rowsCategory.Err(); err != nil {
		log.Printf("Rows iteration error: %v", err)
		http.Error(w, "Failed during database iteration", http.StatusInternalServerError)
		return
	}

	// IDから名前へのマッピングを作成
	var categoryIdTOName = make(map[int]string)
	for _, category := range categories {
		categoryIdTOName[category.ID] = category.Name
	}

	// レスポンス用にデータを変換
	var itemsRes []models.ResContent
	for _, item := range items {
		itemRes := models.ResContent{
			ID:          item.ID,
			Category:    categoryIdTOName[item.CategoryID], // カテゴリーIDをカテゴリー名に変換
			ImageURL:    item.ImageURL,
			Title:       item.Title,
			Summary:     convertNullStringToString(item.Summary),
			Description: convertNullStringToString(item.Description),
			WebsiteURL:  convertNullStringToString(item.WebsiteURL),
			Location:    convertNullStringToString(item.Location),
			Address:     convertNullStringToString(item.Address),
		}
		itemsRes = append(itemsRes, itemRes)
	}

	// JSONレスポンスを生成
	w.Header().Set("Content-Type", "application/json; charset=utf-8")

	if err := json.NewEncoder(w).Encode(itemsRes); err != nil {
		log.Printf("JSON encode error: %v", err)
		http.Error(w, "Failed to encode JSON response", http.StatusInternalServerError)
	}

}

// sql.NullStringをstringに変換する関数
func convertNullStringToString(sqlString sql.NullString) string {
	if sqlString.Valid {
		return sqlString.String
	} else {
		return ""
	}
}
