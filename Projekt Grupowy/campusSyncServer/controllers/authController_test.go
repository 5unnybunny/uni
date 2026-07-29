package controllers

import (
	"bytes"
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"testing"

	"campusSyncServer/database"
	"campusSyncServer/models"
	"github.com/gin-gonic/gin"
	"github.com/stretchr/testify/assert"
)

// Setup router for testing
func setupRouter() *gin.Engine {
	gin.SetMode(gin.TestMode)
	r := gin.Default()
	r.POST("/register", Register)
	r.POST("/login", Login)
	return r
}

// Clear the users table before each test run
func clearUsersTable(t *testing.T) {
	t.Helper()
	err := database.DB.Exec("DELETE FROM users").Error
	if err != nil {
		t.Fatalf("Could not clear users table: %v", err)
	}
}

// Test user registration
func TestRegister(t *testing.T) {
	database.ConnectDB()
	clearUsersTable(t)

	router := setupRouter()

	payload := models.RegisterInput{
		Username: "testuser",
		Email:    "test@example.com",
		Password: "password123",
		Role:     "student",
	}
	body, _ := json.Marshal(payload)

	w := httptest.NewRecorder()
	req, _ := http.NewRequest("POST", "/register", bytes.NewBuffer(body))
	req.Header.Set("Content-Type", "application/json")
	router.ServeHTTP(w, req)

	assert.Equal(t, http.StatusOK, w.Code)
	var response map[string]interface{}
	json.Unmarshal(w.Body.Bytes(), &response)
	assert.Equal(t, "Registration successful", response["message"])
}

// Test user login after registration
func TestLogin(t *testing.T) {
	database.ConnectDB()
	clearUsersTable(t)

	router := setupRouter()

	// Register user first
	registerPayload := models.RegisterInput{
		Username: "testuser",
		Email:    "test@example.com",
		Password: "password123",
		Role:     "student",
	}
	registerBody, _ := json.Marshal(registerPayload)
	registerReq, _ := http.NewRequest("POST", "/register", bytes.NewBuffer(registerBody))
	registerReq.Header.Set("Content-Type", "application/json")
	registerResp := httptest.NewRecorder()
	router.ServeHTTP(registerResp, registerReq)

	assert.Equal(t, http.StatusOK, registerResp.Code)

	// Now login
	loginPayload := map[string]string{
		"email":    "test@example.com",
		"password": "password123",
	}
	loginBody, _ := json.Marshal(loginPayload)
	loginReq, _ := http.NewRequest("POST", "/login", bytes.NewBuffer(loginBody))
	loginReq.Header.Set("Content-Type", "application/json")
	loginResp := httptest.NewRecorder()
	router.ServeHTTP(loginResp, loginReq)

	assert.Equal(t, http.StatusOK, loginResp.Code)

	var response map[string]interface{}
	json.Unmarshal(loginResp.Body.Bytes(), &response)
	assert.Equal(t, "Login successful", response["message"])
	assert.NotEmpty(t, response["token"])
}
