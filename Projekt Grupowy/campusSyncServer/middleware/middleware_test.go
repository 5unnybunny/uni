package middleware

import (
	"net/http"
	"net/http/httptest"
	"testing"
	"time"

	"campusSyncServer/models"

	"github.com/gin-gonic/gin"
	"github.com/dgrijalva/jwt-go"
)

// Helper function to generate a valid JWT token for testing
func generateTestToken(role string) (string, error) {
	claims := &models.Claims{
		Username: "testuser",
		Email:    "test@example.com",
		Role:     role,
		StandardClaims: jwt.StandardClaims{
			ExpiresAt: time.Now().Add(time.Hour).Unix(),
			Issuer:    "campusSyncServer",
		},
	}

	token := jwt.NewWithClaims(jwt.SigningMethodHS256, claims)
	return token.SignedString([]byte("your-secret-key"))
}

// Setup a test router
func setupRouterWithMiddleware(role string, allowedRoles ...string) (*gin.Engine, string) {
	gin.SetMode(gin.TestMode)
	r := gin.Default()

	// Generate token
	token, _ := generateTestToken(role)

	// Protected endpoint for testing authentication + authorization
	r.GET("/protected", TokenAuthMiddleware(), RoleCheckMiddleware(allowedRoles...), func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{"message": "Access granted"})
	})

	return r, token
}

func TestTokenAuthMiddleware_MissingToken(t *testing.T) {
	router, _ := setupRouterWithMiddleware("student")

	w := httptest.NewRecorder()
	req, _ := http.NewRequest("GET", "/protected", nil)

	// No Authorization header set
	router.ServeHTTP(w, req)

	if w.Code != http.StatusUnauthorized {
		t.Errorf("Expected status 401 Unauthorized but got %d", w.Code)
	}
}

func TestTokenAuthMiddleware_InvalidToken(t *testing.T) {
	router, _ := setupRouterWithMiddleware("student")

	w := httptest.NewRecorder()
	req, _ := http.NewRequest("GET", "/protected", nil)

	// Invalid token provided
	req.Header.Set("Authorization", "Bearer invalidtoken")

	router.ServeHTTP(w, req)

	if w.Code != http.StatusUnauthorized {
		t.Errorf("Expected status 401 Unauthorized but got %d", w.Code)
	}
}

func TestRoleCheckMiddleware_AccessGranted(t *testing.T) {
	router, token := setupRouterWithMiddleware("editor", "editor", "admin")

	w := httptest.NewRecorder()
	req, _ := http.NewRequest("GET", "/protected", nil)
	req.Header.Set("Authorization", "Bearer "+token)

	router.ServeHTTP(w, req)

	if w.Code != http.StatusOK {
		t.Errorf("Expected status 200 OK but got %d", w.Code)
	}
}

func TestRoleCheckMiddleware_AccessDenied(t *testing.T) {
	router, token := setupRouterWithMiddleware("student", "editor", "admin")

	w := httptest.NewRecorder()
	req, _ := http.NewRequest("GET", "/protected", nil)
	req.Header.Set("Authorization", "Bearer "+token)

	router.ServeHTTP(w, req)

	if w.Code != http.StatusForbidden {
		t.Errorf("Expected status 403 Forbidden but got %d", w.Code)
	}
}
