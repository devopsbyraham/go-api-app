package main

import (
    "encoding/json"
    "net/http"
    "os"
)

func healthHandler(w http.ResponseWriter, r *http.Request) {
    version := os.Getenv("APP_VERSION")
    if version == "" {
        version = "1.0.0"
    }
    json.NewEncoder(w).Encode(map[string]string{"status": "UP", "version": version})
}

func main() {
    http.HandleFunc("/health", healthHandler)
    http.ListenAndServe(":8080", nil)
}

