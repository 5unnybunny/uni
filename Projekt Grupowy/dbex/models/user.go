// models/user.go
package models

import (
    "gorm.io/gorm"
)

type Role string

const (
    RoleAdministrator = "administrator"
    RoleEdytor        = "edytor"
    RoleStudent       = "student"
    RoleWykladowca    = "wykladowca"
)

type User struct {
    gorm.Model
    Username    string `gorm:"uniqueIndex"`
    Password    string
    Role        Role
    Permissions *EdytorPermissions `gorm:"foreignKey:UserID"`
}

type EdytorPermissions struct {
    gorm.Model
    UserID              uint `gorm:"uniqueIndex"`
    CanEditPlan         bool
    CanManageUsers      bool // permission to edit/add Student and Wykladowca
}

type Student struct {
    gorm.Model
    UserID uint
    Name   string
    Index  string // student index number
}

type Wykladowca struct {
    gorm.Model
    UserID uint
    Name   string
    Title  string
}
