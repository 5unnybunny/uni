# Wczytanie pakietów
using Statistics
using LinearAlgebra
using Plots

# Dane eksperymentalne
F = [0, 0.05, 0.1, 0.15, 0.2, 0.25, 0.3]
x = [0, 10.0, 20.4, 30.4, 41.0, 50.6, 61.2]

# Model regresji liniowej: F = K * x
# Współczynniki regresji liniowej (metoda najmniejszych kwadratów)
n = length(F)
X = [x ones(n)]  # macierz projektująca dla modelu y = mx + b
β = X \ F    	# rozwiązanie układu równań (regresja liniowa)
K, b = β[1], β[2]

println("Współczynnik sprężystości K (nachylenie): $K")
println("Wyraz wolny (offset): $b")

# Przewidywanie wartości F dla danych x
F_pred = X * β

# Obliczenie odchyleń standardowych błędu regresji
residuals = F - F_pred  # różnica między rzeczywistymi a przewidywanymi F
σ_res = std(residuals)  # odchylenie standardowe reszt
println("Odchylenie standardowe reszt: $σ_res")

# Oszacowanie błędu K
# Błąd współczynnika K z wariancji reszt
XTX_inv = inv(transpose(X) * X)  # macierz kowariancji dla estymatora β
var_K = σ_res^2 * XTX_inv[1, 1]  # wariancja K
σ_K = sqrt(var_K)            	# odchylenie standardowe K
println("Oszacowany błąd współczynnika K: $σ_K")

# Wizualizacja wyników
scatter(x, F, label="Dane eksperymentalne", xlabel="x (mm)", ylabel="F (N)", legend=:topleft)
plot!(x, F_pred, label="Regresja liniowa", color=:red, lw=2)

# Oszacowanie błędu przy F=0.3 +/- 0.01 i x=61 +/- 0.3
F_err = 0.01
x_err = 0.3

# Błąd obliczenia K
K_measured = F[end] / x[end]
K_err = K_measured * sqrt((F_err / F[end])^2 + (x_err / x[end])^2)
println("Współczynnik sprężystości K (na podstawie ostatniego pomiaru): $K_measured ± $K_err")
