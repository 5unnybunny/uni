package database

import (
	"fmt"
	"log"

	"campusSyncServer/models"
	"gorm.io/driver/sqlite"
	"gorm.io/gorm"
)

var DB *gorm.DB

// FindUserByEmail returns a user by their email
func FindUserByEmail(email string) (models.User, error) {
	var user models.User
	result := DB.Where("email = ?", email).First(&user)
	return user, result.Error
}

// Init connects to the production database and migrates the schema
func Init() {
	var err error
	DB, err = gorm.Open(sqlite.Open("./campusSync.db"), &gorm.Config{})
	if err != nil {
		log.Fatalf("Error opening database: %v", err)
	}

	err = DB.AutoMigrate(&models.User{})
	if err != nil {
		log.Fatalf("Error running migrations: %v", err)
	}

	fmt.Println("Database connected and migrated (Init)")
}

// ConnectDB sets up an in-memory SQLite DB for testing
func ConnectDB() {
	var err error
	DB, err = gorm.Open(sqlite.Open(":memory:"), &gorm.Config{})
	if err != nil {
		log.Fatal("Failed to connect to test database:", err)
	}

	err = DB.AutoMigrate(&models.User{})
	if err != nil {
		log.Fatal("Failed to run migrations on test DB:", err)
	}

	fmt.Println("Test database connected and migrated")
}
