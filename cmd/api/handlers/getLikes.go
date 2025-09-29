package handlers
//HTTPリクエストを受け取って処理する

import (
	"database/sql"
	"encoding/json"
	"net/http"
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
		GetLikedHandler(h.db)(w, r)// 返ってきた HandlerFunc を実行
	case http.MethodPost:
		// h.CreateLikeHandler()(w, r) みたいに追加予定
		// 仮ハンドラ
		// w.Header().Set("Content-Type", "application/json")
    	// w.WriteHeader(http.StatusOK)
    	// w.Write([]byte(`{"message":"POST received!"}`))
	default:
		http.Error(w, "method not allowed", http.StatusMethodNotAllowed)
	}
}


//GET用
func GetLikedHandler(db *sql.DB) http.HandlerFunc {
	//戻り値:HandlerFunc(HTTPで呼ばれる関数の型)
	//型安全でhttpサーバはHandlerFuncの型の関数しか受け取れない
    return func(w http.ResponseWriter, r *http.Request) {
		//w http.ResponseWriterはフロントに何を返すか
		//r *http.Requestはフロントから送られてきた情報
        // if r.Method != http.MethodGet {
        //     http.Error(w, "method not allowed", http.StatusMethodNotAllowed)
        //     return
        // }
		//↑main.goで判定しているので不要

        // モデルを呼んで DB からデータ取得
        contents, err := models.GetLikedContents(db)
        if err != nil {
            http.Error(w, err.Error(), http.StatusInternalServerError)
            return
        }

        // JSONで返す
        w.Header().Set("Content-Type", "application/json")
		//レスポンスヘッダを操作してる, Set()でJSONですよと宣言してる
        json.NewEncoder(w).Encode(contents)
		//Go のスライスや構造体を JSON 形式 に変換して書き込む便利メソッド
		//NewEncoder(w) でwに書き込むJSONエンコーダをつくる
		// .Encode(contents) でcontentsをJSONにしてwに書き込む
		//返すもの = wに書き込まれたもの
    }
}
//AIで生成したコードを対話しながら改良しました(ベースはAIです)========================

