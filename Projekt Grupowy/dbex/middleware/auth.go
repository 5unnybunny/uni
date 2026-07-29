// middleware/auth.go
package middleware

import (
    "net/http"
    "strconv"
    "dbex/db"
    "dbex/models"
    "github.com/gin-gonic/gin"
)

func MockAuthUser(c *gin.Context) {
    // Just a way to simulate logged in user (e.g., user with ID 2)
    userID := c.Request.Header.Get("X-User-ID")
    if userID == "" {
        c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"error": "Missing X-User-ID header"})
        return
    }

    id, err := strconv.Atoi(userID)
    if err != nil {
        c.AbortWithStatusJSON(http.StatusBadRequest, gin.H{"error": "Invalid user ID"})
        return
    }

    var user models.User
    if err := db.DB.Preload("Permissions").First(&user, id).Error; err != nil {
        c.AbortWithStatusJSON(http.StatusNotFound, gin.H{"error": "User not found"})
        return
    }

    c.Set("user", &user)
    c.Next()
}

func RequireEdytorPermission(check func(p *models.EdytorPermissions) bool) gin.HandlerFunc {
    return func(c *gin.Context) {
        user := c.MustGet("user").(*models.User)
        if user.Role != models.RoleEdytor {
            c.AbortWithStatusJSON(http.StatusForbidden, gin.H{"error": "Only edytors can access this"})
            return
        }
        if user.Permissions == nil || !check(user.Permissions) {
            c.AbortWithStatusJSON(http.StatusForbidden, gin.H{"error": "Permission denied"})
            return
        }
        c.Next()
    }
}

func RequireRole(role models.Role) gin.HandlerFunc {
    return func(c *gin.Context) {
        user := c.MustGet("user").(*models.User)
        if user.Role != role {
            c.AbortWithStatusJSON(http.StatusForbidden, gin.H{"error": "Access denied for role: " + string(user.Role)})
            return
        }
        c.Next()
    }
}