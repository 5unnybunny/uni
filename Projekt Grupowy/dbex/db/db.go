// db/db.go
package db

import (
    "log"
    "gorm.io/driver/sqlite"
    "gorm.io/gorm"
    "dbex/models"
)

var DB *gorm.DB

func Init() {
    var err error
    DB, err = gorm.Open(sqlite.Open("scheduler.db"), &gorm.Config{})
    if err != nil {
        log.Fatal("Failed to connect to database:", err)
    }

    // Auto migrate models
    DB.AutoMigrate(&models.User{}, &models.EdytorPermissions{}, &models.Student{}, &models.Wykladowca{})

    // Create default admin if not exists
    var count int64
    DB.Model(&models.User{}).Where("role = ?", models.RoleAdministrator).Count(&count)
    if count == 0 {
        admin := models.User{
            Username: "admin",
            Password: "admin123", // TODO: hash this
            Role:     models.RoleAdministrator,
        }
        DB.Create(&admin)
    }
}
