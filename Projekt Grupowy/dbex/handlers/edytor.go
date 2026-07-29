// handlers/edytor.go
// HANDLER IS INCOMPLETE, CREATED TO VERIFY CORRECTNESS OF DATABASE
package handlers

import (
    "net/http"
    "dbex/db"
    "dbex/models"
    "github.com/gin-gonic/gin"
)

type CreateStudentRequest struct {
    Name  string `json:"name"`
    Index string `json:"index"`
}

func CreateStudent(c *gin.Context) {
    var req CreateStudentRequest
    if err := c.ShouldBindJSON(&req); err != nil {
        c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
        return
    }

    // Create base user
    user := models.User{
        Username: req.Index,
        Password: "default123", // generate secure one & email
        Role:     models.RoleStudent,
    }
    db.DB.Create(&user)

    // Create student profile
    student := models.Student{
        UserID: user.ID,
        Name:   req.Name,
        Index:  req.Index,
    }
    db.DB.Create(&student)

    c.JSON(http.StatusOK, gin.H{"message": "Student created", "student_id": student.ID})
}

type CreateWykladowcaRequest struct {
    Name  string `json:"name"`
    Title string `json:"title"`
}

func CreateWykladowca(c *gin.Context) {
    var req CreateWykladowcaRequest
    if err := c.ShouldBindJSON(&req); err != nil {
        c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
        return
    }

    user := models.User{
        Username: req.Name,
        Password: "default123",
        Role:     models.RoleWykladowca,
    }
    db.DB.Create(&user)

    wykladowca := models.Wykladowca{
        UserID: user.ID,
        Name:   req.Name,
        Title:  req.Title,
    }
    db.DB.Create(&wykladowca)

    c.JSON(http.StatusOK, gin.H{"message": "Wykladowca created", "id": wykladowca.ID})
}
