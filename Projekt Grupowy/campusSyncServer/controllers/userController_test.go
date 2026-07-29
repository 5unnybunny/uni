package controllers

import (
	"bytes"
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"testing"

	"campusSyncServer/database"
	"campusSyncServer/models"
	"campusSyncServer/middleware"
	"github.com/gin-gonic/gin"
	"github.com/stretchr/testify/assert"
)

// Setup router with /me route and middleware
func setupRouterWithMe() *gin.Engine {
	gin.SetMode(gin.TestMode)
	r := gin.Default()
	r.POST("/register", Register)
	r.POST("/login", Login)
	r.GET("/me", middleware.TokenAuthMiddleware(), Me)
	return r
}

func TestMeRoute(t *testing.T) {
	database.ConnectDB()
	clearUsersTable(t)

	router := setupRouterWithMe()

	// Step 1: Register user
	registerPayload := models.RegisterInput{
		Username: "testuser",
		Email:    "test@example.com",
		Password: "password123",
		Role:     "student",
	}
	registerBody, _ := json.Marshal(registerPayload)
	registerReq := httptest.NewRequest("POST", "/register", bytes.NewBuffer(registerBody))
	registerReq.Header.Set("Content-Type", "application/json")
	registerResp := httptest.NewRecorder()
	router.ServeHTTP(registerResp, registerReq)
	assert.Equal(t, http.StatusOK, registerResp.Code)

	// Step 2: Login to get token
	loginPayload := map[string]string{
		"email":    "test@example.com",
		"password": "password123",
	}
	loginBody, _ := json.Marshal(loginPayload)
	loginReq := httptest.NewRequest("POST", "/login", bytes.NewBuffer(loginBody))
	loginReq.Header.Set("Content-Type", "application/json")
	loginResp := httptest.NewRecorder()
	router.ServeHTTP(loginResp, loginReq)
	assert.Equal(t, http.StatusOK, loginResp.Code)

	var loginResponse map[string]interface{}
	json.Unmarshal(loginResp.Body.Bytes(), &loginResponse)
	token, ok := loginResponse["token"].(string)
	assert.True(t, ok)

	// Step 3: Call /me with Bearer token
	meReq := httptest.NewRequest("GET", "/me", nil)
	meReq.Header.Set("Authorization", "Bearer "+token)
	meResp := httptest.NewRecorder()
	router.ServeHTTP(meResp, meReq)

	assert.Equal(t, http.StatusOK, meResp.Code)

	var meResponse map[string]interface{}
	json.Unmarshal(meResp.Body.Bytes(), &meResponse)
	assert.Equal(t, "testuser", meResponse["username"])
	assert.Equal(t, "test@example.com", meResponse["email"])
}
