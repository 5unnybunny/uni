package controllers

import (
    "net/http"
    "github.com/gin-gonic/gin"
)

func EditPlan(c *gin.Context) {
    c.JSON(http.StatusOK, gin.H{"message": "Plan updated by editor"})
}

func EditStudentOrInstructor(c *gin.Context) {
    c.JSON(http.StatusOK, gin.H{"message": "Student or instructor updated by editor"})
}

func EditEditor(c *gin.Context) {
    c.JSON(http.StatusOK, gin.H{"message": "Editor updated by admin"})
}
