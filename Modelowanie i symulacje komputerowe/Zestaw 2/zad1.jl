# Dane wejściowe
t = [-1.0, -0.5, 0.0, 0.5, 1.0]  # Wartości t
y = [1.0, 0.5, 0.0, 0.5, 2.0]	# Wartości y

# Tworzenie macierzy Vandermonde'a
V = [t.^0 t.^1 t.^2]  # Kolumny odpowiadające t^0, t^1, t^2

# Rozwiązanie układu równań (V * a = y)
a = V \ y  # Obliczanie współczynników a0, a1, a2

# Wynik
println("Współczynniki wielomianu:")
println("a0 = $(a[1])")
println("a1 = $(a[2])")
println("a2 = $(a[3])")

# Funkcja aproksymacji
aproksymacja(t_val) = a[1] + a[2]*t_val + a[3]*t_val^2

# Wyświetlanie wyników dla podanych wartości t
println("\nAproksymacja dla danych t:")
for t_val in t
    println("t = $t_val, y_aprox = $(aproksymacja(t_val))")
end
