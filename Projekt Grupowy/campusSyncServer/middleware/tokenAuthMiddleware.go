package middleware

import (
    "campusSyncServer/models"
    "net/http"
    "strings"
    "github.com/gin-gonic/gin"
    "github.com/dgrijalva/jwt-go"
)

// TokenAuthMiddleware is a middleware that checks for a valid JWT token
func TokenAuthMiddleware() gin.HandlerFunc {
    return func(c *gin.Context) {
        // Get the "Authorization" header
        authHeader := c.GetHeader("Authorization")
        if authHeader == "" {
            c.JSON(http.StatusUnauthorized, gin.H{"error": "Authorization header missing"})
            c.Abort()
            return
        }

        // The token is in the form of "Bearer <token>"
        tokenString := strings.TrimPrefix(authHeader, "Bearer ")

        // Parse the token and verify it
        claims := &models.Claims{}
        token, err := jwt.ParseWithClaims(tokenString, claims, func(token *jwt.Token) (interface{}, error) {
            return []byte("your-secret-key"), nil // Use the same key that you used to sign the token
        })

        if err != nil || !token.Valid {
            c.JSON(http.StatusUnauthorized, gin.H{"error": "Invalid or expired token"})
            c.Abort()
            return
        }

        // Store the claims in the context for later use
        c.Set("user", claims)

        c.Next()
    }
}
