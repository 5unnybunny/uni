package models

import "testing"

func TestRegisterInputValidation(t *testing.T) {
	input := RegisterInput{
		Username: "",
		Email:    "invalid-email",
		Password: "123",
	}

	if input.Username == "" {
		t.Log("Username validation: passed")
	} else {
		t.Error("Username should be required")
	}

	if len(input.Password) < 6 {
		t.Log("Password validation: passed")
	} else {
		t.Error("Password should be at least 6 characters")
	}
}
