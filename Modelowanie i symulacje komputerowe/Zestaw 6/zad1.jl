using Plots
using LinearAlgebra

# Implementacje metod całkowania numerycznego
function euler(f, y0, tspan, h, params)
    t0, t_end = tspan
    t = t0:h:t_end
    n = length(t)
    y = zeros(length(y0), n)
    y[:, 1] = y0
    for i in 1:n-1
        y[:, i+1] = y[:, i] + h * f(t[i], y[:, i], params)
        end
    return t, y
end

function heun(f, y0, tspan, h, params)
    t0, t_end = tspan
    t = t0:h:t_end
    n = length(t)
    y = zeros(length(y0), n)
    y[:, 1] = y0
    for i in 1:n-1
        k1 = h * f(t[i], y[:, i], params)
        k2 = h * f(t[i+1], y[:, i] + k1, params)
        y[:, i+1] = y[:, i] + (k1 + k2) / 2
        end
    return t, y
end

function rk4(f, y0, tspan, h, params)
    t0, t_end = tspan
    t = t0:h:t_end
    n = length(t)
    y = zeros(length(y0), n)
    y[:, 1] = y0
    for i in 1:n-1
        k1 = h * f(t[i], y[:, i], params)
        k2 = h * f(t[i] + h/2, y[:, i] + k1/2, params)
        k3 = h * f(t[i] + h/2, y[:, i] + k2/2, params)
        k4 = h * f(t[i] + h, y[:, i] + k3, params)
        y[:, i+1] = y[:, i] + (k1 + 2*k2 + 2*k3 + k4) / 6
        end
    return t, y
end

# Definicja równania różniczkowego
f(t, y, params) = [-y[1] + 1.0]

# Parametry symulacji
y0 = [0.0]
tspan = (0.0, 5.0)
h = 0.5
params = nothing

# Rozwiązanie za pomocą każdej metody
t_euler, y_euler = euler(f, y0, tspan, h, params)
t_heun, y_heun = heun(f, y0, tspan, h, params)
t_rk4, y_rk4 = rk4(f, y0, tspan, h, params)

# Rozwiązanie analityczne
y_exact = 1.0 .- exp.(-t_euler)

# Wykres wyników
plt = plot(t_euler, y_exact, label="Dokładne", color=:black, linestyle=:dash, linewidth=2)
plot!(plt, t_euler, y_euler[1, :], label="Euler", marker=:circle)
plot!(plt, t_heun, y_heun[1, :], label="Heun", marker=:square)
plot!(plt, t_rk4, y_rk4[1, :], label="RK4", marker=:diamond)
xlabel!("t")
ylabel!("y(t)")
title!("Porównanie metod: Euler, Heun, RK4")
display(plt)

# Obliczenie błędów
rmse_euler = norm(y_euler[1, :] - y_exact) / sqrt(length(y_exact))
rmse_heun = norm(y_heun[1, :] - y_exact) / sqrt(length(y_exact))
rmse_rk4 = norm(y_rk4[1, :] - y_exact) / sqrt(length(y_exact))

max_error_euler = maximum(abs.(y_euler[1, :] - y_exact))
max_error_heun = maximum(abs.(y_heun[1, :] - y_exact))
max_error_rk4 = maximum(abs.(y_rk4[1, :] - y_exact))

println("Błędy RMSE:")
println("Euler: ", rmse_euler)
println("Heun:  ", rmse_heun)
println("RK4:   ", rmse_rk4)

println("\nBłędy maksymalne:")
println("Euler: ", max_error_euler)
println("Heun:  ", max_error_heun)
println("RK4:   ", max_error_rk4)
