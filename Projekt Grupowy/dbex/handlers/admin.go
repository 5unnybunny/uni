// handlers/admin.go
// HANDLER IS INCOMPLETE, CREATED TO VERIFY CORRECTNESS OF DATABASE
package handlers

import (
    "net/http"
    "dbex/db"
    "dbex/models"
    "github.com/gin-gonic/gin"
)

type CreateEdytorRequest struct {
    Username         string `json:"username"`
    Password         string `json:"password"`
    CanEditPlan      bool   `json:"can_edit_plan"`
    CanManageUsers   bool   `json:"can_manage_users"`
}

func CreateEdytor(c *gin.Context) {
    var req CreateEdytorRequest
    if err := c.ShouldBindJSON(&req); err != nil {
        c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
        return
    }

    user := models.User{
        Username: req.Username,
        Password: req.Password,
        Role:     models.RoleEdytor,
    }
    result := db.DB.Create(&user)
    if result.Error != nil {
        c.JSON(http.StatusInternalServerError, gin.H{"error": result.Error.Error()})
        return
    }

    permissions := models.EdytorPermissions{
        UserID:         user.ID,
        CanEditPlan:    req.CanEditPlan,
        CanManageUsers: req.CanManageUsers,
    }

    db.DB.Create(&permissions)

    c.JSON(http.StatusOK, gin.H{"message": "Edytor created"})
}

func DeleteEdytor(c *gin.Context) {
    id := c.Param("id")

    var user models.User
    if err := db.DB.Preload("Permissions").First(&user, id).Error; err != nil {
        c.JSON(http.StatusNotFound, gin.H{"error": "Edytor not found"})
        return
    }

    if user.Role != models.RoleEdytor {
        c.JSON(http.StatusBadRequest, gin.H{"error": "User is not an Edytor"})
        return
    }

    // Delete permissions first
    db.DB.Delete(&models.EdytorPermissions{}, "user_id = ?", user.ID)
    // Delete the user
    db.DB.Delete(&user)

    c.JSON(http.StatusOK, gin.H{"message": "Edytor deleted successfully"})
}


type UpdateEdytorPermissionsRequest struct {
    CanEditPlan    *bool `json:"can_edit_plan"`
    CanManageUsers *bool `json:"can_manage_users"`
}

func UpdateEdytorPermissions(c *gin.Context) {
    id := c.Param("id")

    // Find the Edytor user
    var user models.User
    if err := db.DB.Preload("Permissions").First(&user, id).Error; err != nil {
        c.JSON(http.StatusNotFound, gin.H{"error": "User not found"})
        return
    }

    if user.Role != models.RoleEdytor {
        c.JSON(http.StatusBadRequest, gin.H{"error": "User is not an Edytor"})
        return
    }

    var req UpdateEdytorPermissionsRequest
    if err := c.ShouldBindJSON(&req); err != nil {
        c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
        return
    }

    // If no permissions struct exists, create one
    if user.Permissions == nil {
        user.Permissions = &models.EdytorPermissions{UserID: user.ID}
        db.DB.Create(user.Permissions)
    }

    // Update values if provided
    if req.CanEditPlan != nil {
        user.Permissions.CanEditPlan = *req.CanEditPlan
    }
    if req.CanManageUsers != nil {
        user.Permissions.CanManageUsers = *req.CanManageUsers
    }

    db.DB.Save(user.Permissions)

    c.JSON(http.StatusOK, gin.H{"message": "Edytor permissions updated"})
}