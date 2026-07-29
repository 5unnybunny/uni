function horner(coeffs, x)
    result = 0.0
    for a in coeffs
        result = result * x + a
        end
    return result
end

function wilkinson()
    # Współczynniki wielomianu od x^20 do x^0
    wilkinson_coeffs = Float64[
        1,
        -210,
        20615,
        -1256850,
        53327946,
        -1672280820,
        40171771630,
        -756111184500,
        11310276995381,
        -135585182899530,
        1307535010540395,
        -10142299865511450,
        63030812099294896,
        -311333643161390640,
        1206647803780373360,
        -3599979517947607200,
        8037811822645051776,
        -12870931245150988800,
        13803759753640704000,
        -8752948036761600000,
        2432902008176640000
        ]

    # Część 1: Obliczenia dla oryginalnego wielomianu
    println("Część 1 - Wartości oryginalnego wielomianu:")
    points = [1.0, 2.0, 20.0]
    original_results = Dict{Float64, Float64}()

    for x in points
        original_results[x] = horner(wilkinson_coeffs, x)
        println("f($x) = ", original_results[x])
        end

    # Część 2: Modyfikacja współczynnika x^19
    perturbed_coeffs = copy(wilkinson_coeffs)
    delta_a = 2.0e-23
    perturbed_coeffs[2] += delta_a  # Współczynnik przy x^19

    println("\nCzęść 2 - Wartości zmodyfikowanego wielomianu:")
    perturbed_results = Dict{Float64, Float64}()

    for x in points
        perturbed_results[x] = horner(perturbed_coeffs, x)
        println("f_perturbed($x) = ", perturbed_results[x])
        end

    # Część 3: Obliczenie wskaźnika uwarunkowania
    println("\nCzęść 3 - Wskaźniki uwarunkowania:")
    a_original = -210.0

    for x in points
        f_orig = original_results[x]
        f_pert = perturbed_results[x]
        delta_f = abs(f_pert - f_orig)

        # Wskaźnik absolutny
        cond_abs = delta_f / delta_a

        # Wskaźnik względny
        cond_rel = if f_orig != 0.0
            (delta_f / abs(f_orig)) / (delta_a / abs(a_original))
            else
            Inf
            end

        # Wskaźnik teoretyczny
        cond_theoretical = x^19

        println("Dla x = $x:")
        println("   Empiryczny absolutny: ", cond_abs)
        println("   Empiryczny względny:  ", cond_rel != Inf ? cond_rel : "Inf")
        println("   Teoretyczny (x^19):	", cond_theoretical)
        println()
        end
end

wilkinson()
