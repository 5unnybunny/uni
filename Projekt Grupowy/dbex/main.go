// main.go
package main

import (
    "github.com/gin-gonic/gin"
    "dbex/db"
    "dbex/routes"
)

func main() {
    db.Init()
    r := gin.Default()

    // Routes
    routes.RegisterRoutes(r)

    r.Run(":8080")
}
