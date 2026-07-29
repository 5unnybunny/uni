function horner(coeffs, x)
    if length(coeffs) == 1
        return coeffs[1]
    else
        return coeffs[1] + x * horner(coeffs[2:end], x)
    end
end

# Współczynniki wielomianu w kolejności od stałej do x^4
wspolczynniki = [90, -4, 2, 0, 1]
x = 3

wartosc = horner(wspolczynniki, x)
println("Wartość wielomianu w punkcie x=$x wynosi $wartosc")
