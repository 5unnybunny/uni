using Printf
using Plots
using DelimitedFiles

function compute_harmonic_sums(N)
    # Obliczanie S(a) w precyzji pojedynczej (rosnąco)
    sa_single = 0.0f0
    for n in 1:N
        sa_single += 1.0f0 / Float32(n)
        end

    # Obliczanie S(a) w precyzji podwójnej (rosnąco)
    sa_double = 0.0
    for n in 1:N
        sa_double += 1.0 / n
        end

    # Obliczanie S(b) w precyzji pojedynczej (malejąco)
    sb_single = 0.0f0
    for n in N:-1:1
        sb_single += 1.0f0 / Float32(n)
        end

    # Obliczanie S(b) w precyzji podwójnej (malejąco)
    sb_double = 0.0
    for n in N:-1:1
        sb_double += 1.0 / n
        end

    # Obliczanie błędów względnych
    rel_error_a = (sa_single - sa_double) / sa_double
    rel_error_b = (sb_single - sb_double) / sb_double

    return sa_single, sa_double, sb_single, sb_double, rel_error_a, rel_error_b
end

# Zakres wartości N jako potęgi 10 od 10^1 do 10^7
Ns = round.(Int, 10 .^ (1:7))

# Zapis wyników do pliku
open("harmonic_errors.txt", "w") do file
    println(file, "N\tS_a_single\tS_a_double\tS_b_single\tS_b_double\tRelError_a\tRelError_b")
    for N in Ns
        sa_single, sa_double, sb_single, sb_double, rel_error_a, rel_error_b = compute_harmonic_sums(N)
        @printf(file, "%d\t%.6e\t%.15e\t%.6e\t%.15e\t%.6e\t%.6e\n",
                N, sa_single, sa_double, sb_single, sb_double, rel_error_a, rel_error_b)
        end
end

# Wczytywanie danych i generowanie wykresu
data, headers = readdlm("harmonic_errors.txt", '\t', header=true)

Ns = data[:,1]
rel_error_a = data[:,6]
rel_error_b = data[:,7]

plot(Ns, abs.(rel_error_a), label="|Błąd S(a)|", xscale=:log10, yscale=:log10, marker=:circle)
plot!(Ns, abs.(rel_error_b), label="|Błąd S(b)|", marker=:square)
xlabel!("N")
ylabel!("Bezwzględny błąd względny")
title!("Bezwzględne błędy względne sum harmonicznych w precyzji pojedynczej")
savefig("harmonic_errors.png")
