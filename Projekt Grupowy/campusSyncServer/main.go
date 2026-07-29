package main

import (
    "campusSyncServer/database"
    "campusSyncServer/routes"
    "github.com/gin-gonic/gin"
)

func main() {
    // Initialize the database
    database.Init()

    r := gin.Default()
    routes.RegisterAuthRoutes(r)

    r.Run() // default: :8080
}
