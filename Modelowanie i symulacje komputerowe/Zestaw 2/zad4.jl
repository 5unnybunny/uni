using LinearAlgebra

# Funkcja generująca dane syntetyczne
function generate_data(M, N, a_true, x_range, noise_std)
    x = range(x_range..., length=N)
    σ = noise_std .* ones(N)
    A = design_matrix(x, M)
    y_true = A * a_true
    y = y_true + σ .* randn(N)
    return x, y, σ, y_true
end

# Tworzy macierz projektową A
function design_matrix(x, M)
    N = length(x)
    A = zeros(N, M)
    for i in 1:N
        for k in 1:M
            A[i, k] = x[i]^(k-1)
            end
        end
    return A
end

# Konstruuje równania normalne
function construct_normal_matrices(A, y, σ)
    W = Diagonal(1 ./ σ.^2)
    α = A' * W * A
    β = A' * W * y
    return α, β
end

# Rozwiązuje równania normalne
function solve_parameters(α, β)
    return α \ β
end

# Oblicza macierz kowariancji
function compute_covariance(α)
    return inv(α)
end

# Oblicza wartość χ²
function compute_chi_squared(y, A, a, σ)
    residuals = y - A * a
    return sum(residuals.^2 ./ σ.^2)
end

# Przykładowe użycie i testy
function main()
    # Parametry modelu
    M = 3
    a_true = [1.0, -0.5, 0.2]
    N = 50
    x_range = (-5.0, 5.0)
    noise_std = 0.5

    # Generowanie danych
    x, y, σ, y_true = generate_data(M, N, a_true, x_range, noise_std)

    # Konstrukcja macierzy
    A = design_matrix(x, M)
    α, β = construct_normal_matrices(A, y, σ)

    # Rozwiązanie równań
    a = solve_parameters(α, β)

    # Obliczenia dodatkowe
    cov_matrix = compute_covariance(α)
    chi2 = compute_chi_squared(y, A, a, σ)
    cond_number = cond(α)

    # Test bez szumu
    y_noiseless = A * a_true
    α_n, β_n = construct_normal_matrices(A, y_noiseless, σ)
    a_n = solve_parameters(α_n, β_n)
    error = norm(a_n - a_true)

    # Wyświetlanie wyników
    println("Parametry modelu:")
    println("Prawdziwe: ", a_true)
    println("Dopasowane: ", round.(a, digits=4))
    println("\nMacierz kowariancji:")
    display(round.(cov_matrix, digits=4))
    println("\nχ²: ", round(chi2, digits=2))
    println("Wskaźnik uwarunkowania: ", round(cond_number, digits=2))
    println("Błąd dla danych bez szumu: ", round(error, digits=6))
end

main()
