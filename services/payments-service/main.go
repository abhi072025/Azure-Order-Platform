package main
import (
  "encoding/json"
  "net/http"
  "log"
  "github.com/google/uuid"
)

type PayReq struct { OrderID string `json:"order_id"` Amount int `json:"amount"` }

func pay(w http.ResponseWriter, r *http.Request) {
  var p PayReq
  json.NewDecoder(r.Body).Decode(&p)
  id := uuid.New().String()
  json.NewEncoder(w).Encode(map[string]string{"payment_id": id, "status":"completed"})
}

func main(){
  http.HandleFunc("/pay", pay)
  log.Println("payments listening :80")
  log.Fatal(http.ListenAndServe(":80", nil))
}
