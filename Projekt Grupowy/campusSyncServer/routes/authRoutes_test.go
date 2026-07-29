package routes

import (
	"bytes"
	"campusSyncServer/database"
	"campusSyncServer/models"
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"testing"
	"golang.org/x/crypto/bcrypt"

	"github.com/gin-gonic/gin"
)

// SetupRouterWithRoutes initializes the router with auth routes
func setupRouter() *gin.Engine {
    gin.SetMode(gin.TestMode)
    database.ConnectDB()

    // Hash the password before inserting
    hashedPassword, _ := bcrypt.GenerateFromPassword([]byte("password123"), bcrypt.DefaultCost)

    database.DB.Create(&models.User{
        Username: "testuser",
        Email:    "test@example.com",
        Password: string(hashedPassword),
        Role:     "student",
    })

    r := gin.Default()
    RegisterAuthRoutes(r)
    return r
}

func TestRegisterRoute(t *testing.T) {
	router := setupRouter()

	body := map[string]string{
		"username": "newuser",
		"email":    "newuser@example.com",
		"password": "password123",
	}
	jsonValue, _ := json.Marshal(body)

	req, _ := http.NewRequest("POST", "/register", bytes.NewBuffer(jsonValue))
	req.Header.Set("Content-Type", "application/json")

	resp := httptest.NewRecorder()
	router.ServeHTTP(resp, req)

	if resp.Code != http.StatusOK {
		t.Errorf("Expected 200 OK, got %d", resp.Code)
	}
}

func TestLoginRoute(t *testing.T) {
	router := setupRouter()

	body := map[string]string{
		"email":    "test@example.com",
		"password": "password123",
	}
	jsonValue, _ := json.Marshal(body)

	req, _ := http.NewRequest("POST", "/login", bytes.NewBuffer(jsonValue))
	req.Header.Set("Content-Type", "application/json")

	resp := httptest.NewRecorder()
	router.ServeHTTP(resp, req)

	if resp.Code != http.StatusOK {
		t.Errorf("Expected 200 OK, got %d", resp.Code)
	}
}

func TestMeRoute_Unauthorized(t *testing.T) {
	router := setupRouter()

	req, _ := http.NewRequest("GET", "/me", nil) // No token
	resp := httptest.NewRecorder()

	router.ServeHTTP(resp, req)

	if resp.Code != http.StatusUnauthorized {
		t.Errorf("Expected 401 Unauthorized, got %d", resp.Code)
	}
}
