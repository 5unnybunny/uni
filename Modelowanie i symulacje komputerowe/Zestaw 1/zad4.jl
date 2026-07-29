using LinearAlgebra

# Definicja macierzy
matrices = [
    [1 2; 3 4],
    [1 2; 3 5],
    [1 2; 3 6],
    [1 2; 3 5.9]
    ]
matrix_names = ["A1", "A2", "A3", "A4"]

# Definicja wektorów b
b_vectors = [
    [1.0, 2.0],
    [1.0, 1.9]
    ]

# Funkcja obliczająca względną zmianę
relative_change(x, y, norm_type) = norm(x - y, norm_type) / norm(x, norm_type)

# Analiza dla każdej macierzy
for (i, A) in enumerate(matrices)
    println("--------------------------------------------------")
    println("Macierz $(matrix_names[i]):")
    println(A)

    # Obliczanie wskaźnika uwarunkowania
    norms = [1, 2, Inf, :fro]
    cond_results = Dict()
    for n in norms
        cond_results[n] = try cond(A, n) catch Inf end
        end

    println("\nWskaźniki uwarunkowania:")
    println("1-norma: ", cond_results[1])
    println("2-norma: ", cond_results[2])
    println("Inf-norma: ", cond_results[Inf])
    println("Frobenius: ", cond_results[:fro])

    # Rozwiązywanie układów równań
    solutions = []
    for b in b_vectors
        try
            x = A \ b
            push!(solutions, x)
            catch e
            println("Błąd przy rozwiązywaniu: ", e)
            push!(solutions, nothing)
            end
        end

    # Obliczanie błędów jeśli rozwiązania istnieją
    if all(sol -> sol !== nothing, solutions)
        x1, x2 = solutions

        # Obliczanie różnic
        Δx = x2 - x1
        Δb = b_vectors[2] - b_vectors[1]

        # Wydruk rozwiązań
        println("\nRozwiązanie dla b1: ", x1)
        println("Rozwiązanie dla b2: ", x2)

        # Obliczanie błędów dla różnych norm
        println("\nAnaliza błędów:")
        for n in [1, 2, Inf]
            err_x = relative_change(x2, x1, n)
            err_b = relative_change(b_vectors[2], b_vectors[1], n)
            bound = cond_results[n] * err_b

            println("\nNorma $n:")
            println("Względny błąd w x: ", round(err_x, digits=4))
            println("Względny błąd w b: ", round(err_b, digits=4))
            println("Górne oszacowanie (cond * Δb): ", round(bound, digits=4))
            end
        else
        println("\nUwaga: Jedno z rozwiązań nie istnieje!")
        end
end
