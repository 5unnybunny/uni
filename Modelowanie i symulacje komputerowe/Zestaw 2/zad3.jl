using XLSX, DataFrames, LinearAlgebra, Statistics

# Wczytanie danych z pliku Excel
xf = XLSX.readxlsx("pracownicyOS.xlsx")
sh = xf["pracownicy"]
data = sh[:]

# Tworzenie DataFrame
header = Symbol.(data[1, :])
values = data[2:end, :]

df = DataFrame(values, header)

# Konwersja i czyszczenie danych
dropmissing!(df)
for col in names(df)
    df[!, col] = convert.(Float64, df[!, col])
end

# Przygotowanie danych do regresji
y = df.bwynagrodzenie
predyktory = names(df[:, Not(:bwynagrodzenie)])

for p in predyktory
    x = df[!, p]
    X = [ones(length(x)) x]
    β = (X'X) \ (X'y)
    y_hat = X * β
    ss_total = sum((y .- mean(y)).^2)
    ss_residual = sum((y .- y_hat).^2)
    r2 = 1 - ss_residual/ss_total

    println("Model dla $p:")
    println("Współczynniki: intercept = $(round(β[1], digits=2)), slope = $(round(β[2], digits=2))")
    println("R² = ", round(r2, digits=4))
    println("----------------------------------")
end
