package main

import (
	"log"
	"net/http"
)

func main() {
	http.HandleFunc("/health", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("write ok"))
	})
	log.Println("write service on :8092")
	log.Fatal(http.ListenAndServe(":8092", nil))
}
