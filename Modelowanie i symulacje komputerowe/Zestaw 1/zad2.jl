# Definicja funkcji i jej pochodnej
f(x) = x^2 - 2x + 1
f_prime(x) = 2x - 2

# Punkty do analizy
x_values = [1, 2, 20]

# Obliczanie wskaźnika uwarunkowania
for x in x_values
    fx = f(x)
    dfx = f_prime(x)

    if fx == 0
        cond = dfx == 0 ? "Niezdefiniowany (0/0)" : "Nieskończony"
        else
        cond = abs(dfx * x) / abs(fx)
        end

    println("x = $x")
    println("Wartość funkcji: $fx")
    println("Pochodna: $dfx")
    println("Wskaźnik uwarunkowania: $cond")
    println("---------------------------------")
end
