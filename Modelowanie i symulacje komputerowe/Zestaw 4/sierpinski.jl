using Plots

# Funkcja rysująca zbiór sierpiński z kwadratów przy użyciu operacji ∪
function sierpinski_union(x, y, size, n)
    if n == 0
        # Rysowanie kwadratu o boku "size"
        plot!([x, x + size, x + size, x], [y, y, y + size, y + size],
              seriestype = :shape, fillalpha = 0.1, color = :black, label = "")
        else
        # Wymiary mniejszych kwadratów
        new_size = size / 3

        # Rysowanie 9 kwadratów (zaczynając od 3x3)
        sierpinski_union(x, y + 2*new_size, new_size, n-1)   # Górny lewy róg
        sierpinski_union(x + new_size, y + 2*new_size, new_size, n-1)   # Górny środkowy
        sierpinski_union(x + 2*new_size, y + 2*new_size, new_size, n-1)   # Górny prawy róg

        sierpinski_union(x, y + new_size, new_size, n-1)   # Środkowy lewy
        sierpinski_union(x + 2*new_size, y + new_size, new_size, n-1)   # Środkowy prawy

        sierpinski_union(x, y, new_size, n-1)   # Dolny lewy róg
        sierpinski_union(x + new_size, y, new_size, n-1)   # Dolny środkowy
        sierpinski_union(x + 2*new_size, y, new_size, n-1)   # Dolny prawy róg
        end
end

# Parametry początkowe: współrzędne lewego dolnego rogu, rozmiar kwadratu, liczba iteracji
size = 1.0
n = 4  # Zmieniaj liczbę iteracji (n), aby zmieniać szczegółowość

# Tworzenie wykresu
plot(xlims=(0, size), ylims=(0, size), label="", legend=false)
sierpinski_union(0.0, 0.0, size, n)
