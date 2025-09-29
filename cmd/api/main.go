package main

import (
	"cmp"
	"context"
	"database/sql"
	"fmt"
	"log"
	"net"
	"net/http"
	"os"
	"os/signal"
	"runtime/debug"
	"slices"
	"syscall"

	_ "github.com/go-sql-driver/mysql"
	"github.com/rs/cors"

	"github.com/TechLoCo/intern-202509-regional-app/cmd/api/handlers"
)

func main() {
	if err := mainRun(context.Background()); err != nil {
		fmt.Println(err)
		os.Exit(1)
	}
}

func mainRun(ctx context.Context) error {
	dbHost := cmp.Or(os.Getenv("DB_HOST"), "127.0.0.1")
	dbPort := cmp.Or(os.Getenv("DB_PORT"), "3306")
	dbUser := os.Getenv("DB_USER")
	dbPassword := os.Getenv("DB_PASSWORD")
	dbName := cmp.Or(os.Getenv("DB_NAME"), "app")
	dsn := fmt.Sprintf("%s:%s@tcp(%s)/%s", dbUser, dbPassword, net.JoinHostPort(dbHost, dbPort), dbName)
	db, err := sql.Open("mysql", dsn)
	if err != nil {
		log.Fatalf("failed to open mysql: %s", err)
	}
	defer db.Close()
	if err := db.PingContext(ctx); err != nil {
		log.Fatalf("failed to connect to mysql: %s", err)
	}

	mux := http.NewServeMux()
	mux.HandleFunc("/health", func(w http.ResponseWriter, r *http.Request) {
		revision := "xxxxxxx"
		if info, ok := debug.ReadBuildInfo(); ok {
			if i := slices.IndexFunc(info.Settings, func(s debug.BuildSetting) bool { return s.Key == "vcs.revision" }); i != -1 {
				revision = info.Settings[i].Value[:len(revision)]
			}
		}

		w.Header().Set("Content-Type", "application/json")
		fmt.Fprintf(w, `{"revision":"%s"}`, revision)
	})

	mux.HandleFunc("/users", handlers.NewUserHandler(db).FindUserByName) // ユーザー検索エンドポイントを追加
	http.HandleFunc("/likes", func(w http.ResponseWriter, r *http.Request) {//ユーザー検索エンドポイントを追加
		if r.Method == http.MethodGet {
			//likes一覧を返す
			handlers.GetLikedHandler(db)(w, r)
		} else if r.Method == http.MethodPost {
			//likesに追加する
		} else {
			http.Error(w, "method not allowed", http.StatusMethodNotAllowed)
		}
	})
	

	host := cmp.Or(os.Getenv("API_HOST"), "127.0.0.1")
	port := cmp.Or(os.Getenv("API_PORT"), "8080")
	c := cors.AllowAll()
	s := &http.Server{Addr: net.JoinHostPort(host, port), Handler: c.Handler(mux)}

	serveErr := make(chan error)
	go func() {
		serveErr <- s.ListenAndServe()
	}()

	quit := make(chan os.Signal, 1)
	signal.Notify(quit, syscall.SIGINT, os.Interrupt)
	select {
	case err := <-serveErr:
		return err
	case <-quit:
	}

	if err := s.Shutdown(ctx); err != nil {
		return err
	}
	return nil
}
