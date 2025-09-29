package models
//DBとやり取りする処理
import "database/sql"

//LikeContentはユーザがLikeしたコンテンツを表します
//`contents`テーブルのid、user_id、summary、image_url、locationを表します
type LikeContent struct {
	ID       int    `json:"id"`
	UserID   int    `json:"user_id"`
	Summary  string `json:"summary"`
	ImageURL string `json:"image_url"`
	Location string `json:"location"`
}

// GetLikedContentはLikeしたコンテンツをデータベースから取得します

//AIで生成したコードを対話しながら改良しました(ベースはAIです)========================
func GetLikedContents(db *sql.DB) ([]LikeContent, error) {
	//引数
	//db *sql.DB=>DB接続情報
	//まさかの*sql.DBは型(ポインタ)
	//userID int=>ユーザID
	//返り値
	//([]LinkedContent, error)=>返り値
	//[]LikeContent=>LikeContentのスライス(配列ではない)
	query := `
	SELECT c.id, c.user_id, c.summary, c.image_url, c.location
	FROM contents c
	JOIN likes l ON c.id = l.content_id
	`
	//from contents c(関数as c)みたいなかんじでコンテンツテーブルに別名を付けている
	rows, err := db.Query(query)
	if err != nil {
		return nil, err//nil(存在しません), err(実際のエラー内容)
		//nilをreturnするのは、呼び出し側でもnil判定をしたいから。
	}
	defer rows.Close()

	var contents []LikeContent
	//定義した構造体の型を適用している
	for rows.Next() {
		var c LikeContent//goではvarが主流
		if err := rows.Scan(&c.ID, &c.UserID, &c.Summary, &c.ImageURL, &c.Location); err != nil {
			//Scanは1行分を変数にコピー(今回はc)+構造体とリンク
			return nil, err
		}
		contents = append(contents, c)
		//contentsスライスの末尾にcを追加
		//Go:スライス = append(スライス, 値)
		//Python:配列.append(値)
	}
	return contents, rows.Err()
	//rows.Err()はループ中に発生したエラー
}
//AIで生成したコードを対話しながら改良しました(ベースはAIです)============================


//ユーザを意識するパターン()
// func GetLikedContents(db *sql.DB, useID int) ([]LikeContent, error) {
// 	//引数
// 	//db *sql.DB=>DB接続情報
// 	//まさかの*sql.DBは型(ポインタ)
// 	//userID int=>ユーザID
// 	//返り値
// 	//([]LinkedContent, error)=>返り値
// 	//[]LikeContent=>LikeContentのスライス(配列ではない)
// 	query := `
// 	SELECT c.id, c.user_id, c.summary, c.image_url, c.location
// 	FROM contents c
// 	JOIN likes l ON c.id = l.content_id
// 	WHERE l.user_id = ?;
// 	`
// 	rows, err := db.Query(query, useID)
// 	if err != nil {
// 		return nil, err
// 	}
// 	defer rows.Close()

// 	var contents []LikeContent
// 	for rows.Next() {
// 		var c LikeContent
// 		if err := rows.Scan(&c.ID, &c.UserID, &c.Summary, &c.ImageUrl, &c.Location); err != nil {
// 			return nil, err
// 		}
// 		contents = append(contents, c)
// 	}
// 	return contents, rows.Err()
// }
