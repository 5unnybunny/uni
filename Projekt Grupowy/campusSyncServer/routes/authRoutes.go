package routes

import (
    "github.com/gin-gonic/gin"
    "campusSyncServer/controllers"
    "campusSyncServer/middleware"
)

func RegisterAuthRoutes(r *gin.Engine) {
    r.POST("/register", controllers.Register)
    r.POST("/login", controllers.Login)

    // Protected route - /me (only accessible with a valid JWT token)
    r.GET("/me", middleware.TokenAuthMiddleware(), controllers.Me)
}

func RegisterProtectedRoutes(r *gin.Engine) {
    plan := r.Group("/plan")
    {
        plan.Use(middleware.TokenAuthMiddleware())
        plan.PUT("/edit", middleware.RoleCheckMiddleware("editor"), controllers.EditPlan)
    }

    users := r.Group("/users")
    {
        users.Use(middleware.TokenAuthMiddleware())
        users.PUT("/edit-student", middleware.RoleCheckMiddleware("editor"), controllers.EditStudentOrInstructor)
        users.PUT("/edit-editor", middleware.RoleCheckMiddleware("admin"), controllers.EditEditor)
    }
}