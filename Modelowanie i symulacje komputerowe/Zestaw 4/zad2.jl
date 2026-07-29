#zrobione ok, wynik jest potencjalnie odbity względem osi X

import Pkg

try
    using Plots
    catch e
    Pkg.add("Plots")
    using Plots
end

function generate_lsystem(axiom, rules, iterations)
    sequence = axiom
    for _ in 1:iterations
        new_sequence = ""
        for char in sequence
            new_sequence *= get(rules, char, char)
            end
        sequence = new_sequence
        end
    return sequence
end


function draw_lsystem(sequence, angle_fig, step_length)
    # Początkowe wartości
    x, y = 0.0, 0.0
    dir = 0.0  # Kierunek w stopniach
    stack = []
    x_coords, y_coords = [x], [y]

    for char in sequence
        if char == 'F'
            x += step_length * cos(dir)
            y += step_length * sin(dir)
            push!(x_coords, x)
            push!(y_coords, y)
            elseif char == '+'
            dir -= angle_fig
            elseif char == '-'
            dir += angle_fig
            elseif char == '['
            push!(stack, (x, y, dir))  # Zapamiętaj stan
            elseif char == ']'
            x, y, dir = pop!(stack)  # Przywróć stan
            push!(x_coords, x)
            push!(y_coords, y)
            end
        end

    # Rysowanie fraktala
    plot(x_coords, y_coords, lw=0.5, aspect_ratio=:equal, legend=false)
end

# Definicja L-systemu
#axiom = "FX"
#rules = Dict('X' => "X+YF+", 'Y' => "-FX-Y")
#iterations = 10
#angle_fig = π / 2
#step_length = 0.005

# Definicja L-systemu dla Koch Snowflake
axiom = "F--F--F"
rules = Dict('F' => "F+F--F+F")
iterations = 4  # Liczba iteracji
angle_fig = π / 3  # Kąt 60 stopni (do uzyskania śnieżynki)
step_length = 0.05  # Długość kroku

#weed
#axiom = "F"
#rules = Dict('F' => "F[+F]F[-F]F")
#iterations = 3
#angle_fig = π / 7

#step_length = 0.05  # Długość kroku


sequence = generate_lsystem(axiom, rules, iterations)

draw_lsystem(sequence, angle_fig, step_length)

gui()
# Wstrzymanie zamknięcia skryptu, aby wykresy były widoczne
println("Naciśnij Enter, aby zakończyć...")
readline()
