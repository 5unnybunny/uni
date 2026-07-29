using JuMP
using GLPK  # Solver dla JuMP

# Tworzymy model optymalizacyjny
model = Model(GLPK.Optimizer)

# Definiujemy zmienne (liczba pracowników rozpoczynających pracę o danej godzinie)
@variable(model, x0 >= 0, Int)  # liczba pracowników przychodzących o 0
@variable(model, x4 >= 0, Int)  # liczba pracowników przychodzących o 4
@variable(model, x8 >= 0, Int)  # liczba pracowników przychodzących o 8
@variable(model, x12 >= 0, Int) # liczba pracowników przychodzących o 12
@variable(model, x16 >= 0, Int) # liczba pracowników przychodzących o 16
@variable(model, x20 >= 0, Int) # liczba pracowników przychodzących o 20

# Funkcja celu (minimalizacja liczby pracowników)
@objective(model, Min, x0 + x4 + x8 + x12 + x16 + x20)

# Ograniczenia
@constraint(model, x0 + x4 >= 4)  # 0-4
@constraint(model, x0 + x4 + x8 >= 18)  # 4-8
@constraint(model, x4 + x8 + x12 >= 7)  # 8-12
@constraint(model, x8 + x12 + x16 >= 15)  # 12-16
@constraint(model, x12 + x16 + x20 >= 18)  # 16-20
@constraint(model, x16 + x20 >= 6)  # 20-24

# Rozwiązywanie modelu
optimize!(model)

# Sprawdzamy status rozwiązania
status = JuMP.termination_status(model)

if status == MOI.OPTIMAL
    println("Minimalna liczba pracowników: ", JuMP.objective_value(model))
    println("Liczba pracowników rozpoczynających pracę o 0: ", JuMP.value(x0))
    println("Liczba pracowników rozpoczynających pracę o 4: ", JuMP.value(x4))
    println("Liczba pracowników rozpoczynających pracę o 8: ", JuMP.value(x8))
    println("Liczba pracowników rozpoczynających pracę o 12: ", JuMP.value(x12))
    println("Liczba pracowników rozpoczynających pracę o 16: ", JuMP.value(x16))
    println("Liczba pracowników rozpoczynających pracę o 20: ", JuMP.value(x20))
else
    println("Nie znaleziono optymalnego rozwiązania.")
end
