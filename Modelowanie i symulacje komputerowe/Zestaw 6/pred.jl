try
    using Plots
    catch e
    import Pkg
    Pkg.add("Plots")
    using Plots
end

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

# Model drapieżnik-ofiara
function lotka_volterra(t, y, params)
    x, y_ = y
    a, b, c, d = params
    dxdt = (a - b * y_) * x
    dydt = (c * x - d) * y_
    return [dxdt, dydt]
end

# Parametry modelu i warunki początkowe
a = 0.1 # współczynnik przyrostu ofiar
b = 0.02 # częstość umierania ofiar na skutek drapieżnictwa
c = 0.01 # współczynnik przyrostu drapieżników
d = 0.1 # współczynnik ubywania drapieżników

params = [a, b, c, d]
y0 = [40.0, 9.0]  # początkowa liczba ofiar i drapieżników
tspan = (0.0, 200.0)  # przedział czasu
h = 0.1  # krok czasowy

# Rozwiązanie za pomocą różnych solverów
t_euler, y_euler = euler(lotka_volterra, y0, tspan, h, params)
t_heun, y_heun = heun(lotka_volterra, y0, tspan, h, params)
t_rk4, y_rk4 = rk4(lotka_volterra, y0, tspan, h, params)

# Wykresy porównawcze
plot(t_rk4, y_rk4[1, :], label="Ofiary (RK4)", lw=2, color=:blue)
plot!(t_rk4, y_rk4[2, :], label="Drapieżnicy (RK4)", lw=2, color=:red)
plot!(t_euler, y_euler[1, :], label="Ofiary (Euler)", lw=1, linestyle=:dash, color=:blue)
plot!(t_euler, y_euler[2, :], label="Drapieżnicy (Euler)", lw=1, linestyle=:dash, color=:red)
plot!(t_heun, y_heun[1, :], label="Ofiary (Heun)", lw=1, linestyle=:dot, color=:blue)
plot!(t_heun, y_heun[2, :], label="Drapieżnicy (Heun)", lw=1, linestyle=:dot, color=:red)
xlabel!("Czas")
ylabel!("Populacja")
title!("Model Lotki-Volterry")

println("Press Enter to exit...")
gui()
readline()
