// routes/routes.go
// TEST ROUTES DEFINED TO VERIFY CORRECTNESS OF DATABASE STRUCTURE
package routes

import (
    "github.com/gin-gonic/gin"
    "dbex/handlers"
    "dbex/middleware"
	"dbex/models"
)

func RegisterRoutes(r *gin.Engine) {
    r.Use(middleware.MockAuthUser) // simulate login for now

    admin := r.Group("/admin")
    admin.Use(middleware.RequireRole(models.RoleAdministrator)) //  restrict to admin
    {
        admin.POST("/create-edytor", handlers.CreateEdytor)
        admin.PUT("/update-edytor-permissions/:id", handlers.UpdateEdytorPermissions)
        admin.DELETE("/delete-edytor/:id", handlers.DeleteEdytor)
	}

    edytor := r.Group("/edytor")
    edytor.Use(middleware.RequireEdytorPermission(func(p *models.EdytorPermissions) bool {
        return p.CanManageUsers
    }))
    {
        edytor.POST("/create-student", handlers.CreateStudent)
        edytor.POST("/create-wykladowca", handlers.CreateWykladowca)
    }
}

