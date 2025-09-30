package models
import "database/sql"

//LikeContentは`contents`テーブルのid、user_id、summary、image_url、locationを表します
type LikeContent struct {
	ID       int    `json:"id"`
	UserID   int    `json:"user_id"`
	Title    string `json:"title"`      // ← ここを追加
	Summary  string `json:"summary"`
	ImageURL string `json:"image_url"`
	Location string `json:"location"`
}

// Like は `user_likes` テーブルの id, user_id, content_id を表します
type Like struct {
	ID        int `json:"id"`
	UserID    int `json:"user_id"`
	ContentID int `json:"content_id"`
}


//AIで生成したコードを対話しながら改良しました(ベースはAIです)========================
// GetLikedContentはLikeしたコンテンツをデータベースから取得します
func GetLikedContents(db *sql.DB) ([]LikeContent, error) {
	//SQL文(contentsとlikesで一致するものを取得する)
	query := `
	SELECT c.id, l.user_id, c.title, c.summary, c.image_url, c.location
	FROM contents c
	JOIN likes l ON c.id = l.content_id
	`
	rows, err := db.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	contents := []LikeContent{}
	for rows.Next() {
		var c LikeContent
		if err := rows.Scan(&c.ID, &c.UserID, &c.Title ,&c.Summary, &c.ImageURL, &c.Location); err != nil {
			return nil, err
		}
		contents = append(contents, c)
	}
	return contents, rows.Err()
}
//AIで生成したコードを対話しながら改良しました(ベースはAIです)============================
