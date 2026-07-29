package controllers

import (
    "net/http"
    "campusSyncServer/models"
    "github.com/gin-gonic/gin"
)

// Me is the handler for the /me endpoint. It returns the logged-in user's information.
func Me(c *gin.Context) {
    // Get the user information from the context
    user, exists := c.Get("user")
    if !exists {
        c.JSON(http.StatusUnauthorized, gin.H{"error": "User not found"})
        return
    }

    // Cast the user information to the correct type
    claims, ok := user.(*models.Claims)
    if !ok {
        c.JSON(http.StatusUnauthorized, gin.H{"error": "Invalid token"})
        return
    }

    // Return the user's information
    c.JSON(http.StatusOK, gin.H{
        "username": claims.Username,
        "email":    claims.Email,
    })
}
