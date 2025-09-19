package main

import (
	"cmp"
	"context"
	"fmt"
	"net"
	"net/http"
	"os"
	"os/signal"
	"runtime/debug"
	"slices"
	"syscall"
)

func main() {
	if err := mainRun(context.Background()); err != nil {
		fmt.Println(err)
		os.Exit(1)
	}
}

func mainRun(ctx context.Context) error {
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

	host := cmp.Or(os.Getenv("API_HOST"), "127.0.0.1")
	port := cmp.Or(os.Getenv("API_PORT"), "8080")
	s := &http.Server{Addr: net.JoinHostPort(host, port), Handler: mux}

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
