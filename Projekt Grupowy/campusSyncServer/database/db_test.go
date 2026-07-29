package database

import (
	"testing"

	"campusSyncServer/models"
)

func TestConnectDBAndFindUser(t *testing.T) {
	// Step 1: Connect to test database
	ConnectDB()

	// Step 2: Create a user
	user := models.User{
		Username: "dbtestuser",
		Email:    "dbtest@example.com",
		Password: "testpassword",
		Role:     "student",
	}

	result := DB.Create(&user)
	if result.Error != nil {
		t.Fatalf("Failed to insert user: %v", result.Error)
	}

	// Step 3: Find the user by email
	foundUser, err := FindUserByEmail("dbtest@example.com")
	if err != nil {
		t.Fatalf("FindUserByEmail failed: %v", err)
	}

	// Step 4: Validate data
	if foundUser.Email != user.Email || foundUser.Username != user.Username {
		t.Errorf("User data mismatch. Got %+v, expected %+v", foundUser, user)
	}
}
