using Plots

function cantor_set_2d(level)
    # Początkowy prostokąt: cały kwadrat o wymiarach 1x1
    set_union = [(0.0, 0.0, 1.0, 1.0)]  # dla ∪ (suma)
    set_intersection = [(0.0, 0.0, 1.0, 1.0)]  # dla ∩ (przecięcie)

    for _ in 1:level
        new_union = []  # Nowy zestaw prostokątów dla sumy
        new_intersection = []  # Nowy zestaw prostokątów dla przecięcia

        # Generowanie nowych prostokątów dla ∪
        for (x, y, w, h) in set_union
            new_w, new_h = w / 3, h / 3
            append!(new_union, [
                (x, y, new_w, new_h),                     	# Lewy dolny
                (x + 2 * new_w, y, new_w, new_h),         	# Prawy dolny
                (x, y + 2 * new_h, new_w, new_h),         	# Lewy górny
                (x + 2 * new_w, y + 2 * new_h, new_w, new_h)  # Prawy górny
                ])
            end

        # Generowanie nowych prostokątów dla ∩
        for (x, y, w, h) in set_intersection
            new_w, new_h = w / 3, h / 3
            append!(new_intersection, [
                (x + new_w, y + new_h, new_w, new_h), # Środkowy prostokąt
                (x + 2*new_w, y + new_h, new_w, new_h), # Prawy środkowy
                (x + new_w, y + 2*new_h, new_w, new_h), # Lewy środkowy
                (x + 2*new_w, y + 2*new_h, new_w, new_h)  # Prawy górny
                ])
            end

        # Zaktualizowanie zestawów
        set_union = new_union
        set_intersection = new_intersection
        end

    return set_union, set_intersection
end

# Funkcja do rysowania zbioru
function plot_cantor_2d(level)
    union_set, intersection_set = cantor_set_2d(level)

    # Tworzenie wykresu
    plt = plot(aspect_ratio=:equal, legend=false, title="2D Cantor Set", color=:blue)

    # Zbiór dla ∪
    for (x, y, w, h) in union_set
        plot!([x, x+w, x+w, x, x], [y, y, y+h, y+h, y], lw=0.5, color=:blue, label="")
        end

    display(plt)  # Wyświetlenie wykresu
end

# Przykład: Rysowanie zbioru dla 3 poziomów iteracji
plot_cantor_2d(3)
