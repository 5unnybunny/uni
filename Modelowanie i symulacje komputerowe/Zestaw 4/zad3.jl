using Plots

# Współrzędne wierzchołków kwadratu
A = [-1, -1]
B = [-1, 1]
C = [1, -1]
D = [1, 1]

# Zbiór wierzchołków kwadratu (teraz jako macierz 2x4)
kwadrat = hcat(A, B, D, C)

# Funkcja do przesunięcia kwadratu o wektor b
function przesuniecie(kwadrat, b)
    return kwadrat .+ b
end

# Funkcja do skalowania kwadratu przez współczynnik s
function skalowanie(kwadrat, s)
    return kwadrat .* s
end

# Funkcja do obrotu kwadratu o kąt kat w stopniach
function obrot(kwadrat, kat)
    θ = deg2rad(kat)  # konwertowanie kąta na radiany
    macierz_obrotu = [cos(θ) -sin(θ); sin(θ) cos(θ)]
    return macierz_obrotu * kwadrat
end

# Funkcja do deformacji (shear)
function deformacja(kwadrat, kx, ky)
    # Shear w poziomie
    macierz_shear_x = [1 kx; 0 1]
    # Shear w pionie
    macierz_shear_y = [1 0; ky 1]
    return macierz_shear_x * kwadrat  # Można zmienić na macierz_shear_y jeśli chcesz shear w pionie
end

# Funkcja do odbicia
function odbicie(kwadrat, os)
    if os == "x"
        macierz_odbicia = [1 0; 0 -1]  # Odbicie wzdłuż osi x
        elseif os == "y"
        macierz_odbicia = [-1 0; 0 1]  # Odbicie wzdłuż osi y
        else
        error("Nieznana oś odbicia: $os")
        end
    return macierz_odbicia * kwadrat
end

# Funkcja do rysowania kwadratu
function rysuj_kwadrat(kwadrat, tytul)
    plot(kwadrat[1, :], kwadrat[2, :], seriestype = :scatter, label = "Wierzchołki", marker = :circle, color = :red)
    plot!(kwadrat[1, [1, 2, 3, 4, 1]], kwadrat[2, [1, 2, 3, 4, 1]], label = "Krawędzie", linewidth = 2, color = :blue)
    plot!(xlabel = "x", ylabel = "y", title = tytul)
end

# Rysowanie przed i po transformacjach

# Kwadrat przed transformacjami
rysuj_kwadrat(kwadrat, "Kwadrat przed transformacją")
gui()
readline()

# 1. Przesunięcie o (2, 3)
b = [2, 3]
kwadrat_przesuniety = przesuniecie(kwadrat, b)
rysuj_kwadrat(kwadrat_przesuniety, "Kwadrat po przesunięciu")
gui()
readline()

# 2. Skalowanie o współczynnik 2
kwadrat_skalowany = skalowanie(kwadrat, 2)
rysuj_kwadrat(kwadrat_skalowany, "Kwadrat po skalowaniu")
gui()
readline()

# 3. Obrót o 45 stopni
kwadrat_obrocony = obrot(kwadrat, 45)
rysuj_kwadrat(kwadrat_obrocony, "Kwadrat po obrocie")
gui()
readline()

# 4. Deformacja (Shear) w poziomie z kx = 0.5
kwadrat_shear = deformacja(kwadrat, 0.5, 0)
rysuj_kwadrat(kwadrat_shear, "Kwadrat po deformacji (Shear w poziomie)")
gui()
readline()

# 5. Odbicie wzdłuż osi x
kwadrat_odbicie_x = odbicie(kwadrat, "x")
rysuj_kwadrat(kwadrat_odbicie_x, "Kwadrat po odbiciu wzdłuż osi x")
gui()
readline()

gui()
readline()
