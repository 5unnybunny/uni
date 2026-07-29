try
    using Plots
    catch e
    import Pkg
    Pkg.add("Plots")
    using Plots
end

# Funkcja opisująca dynamikę ruchu spadochroniarza
function parachutist(t, v, params)
    m, g, c = params
    dvdt = g - (c/m) * abs(v[1]) * v[1]
    return [dvdt]
end

# Implementacje solverów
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

# Parametry fizyczne spadochroniarza
m = 70.0 # (kg)
g = 9.81 # (m/s^2)
c = 240.0 # (kg/s)

v0 = [0.0] # Początkowa prędkość (m/s)

tspan = (0.0, 30.0)  # Czas w sekundach
h = 0.1  # Rozmiar kroku

# Parametry problemu
params = (m, g, c)

# Rozwiązywanie przy użyciu różnych metod
t_euler, v_euler = euler(parachutist, v0, tspan, h, params)
t_heun, v_heun = heun(parachutist, v0, tspan, h, params)
t_rk4, v_rk4 = rk4(parachutist, v0, tspan, h, params)

# Wyciągnięcie wyników dla prędkości
velocities_euler = v_euler[1, :]
velocities_heun = v_heun[1, :]
velocities_rk4 = v_rk4[1, :]

# Wykresy
plot(t_euler, velocities_euler, label="Euler", xlabel="Czas (s)", ylabel="Prędkość (m/s)", lw=2, aspect_ratio=:equal)
plot!(t_heun, velocities_heun, label="Heun", lw=2, aspect_ratio=:equal)
plot!(t_rk4, velocities_rk4, label="RK4", lw=2, title="Model ruchu spadochroniarza", aspect_ratio=:equal)

println("Press Enter for next graph")
    gui()
    readline()

    function calculate_height(t, velocities, h0)
        n = length(t)
        height = zeros(n)
        height[1] = h0
        for i in 2:n
            dt = t[i] - t[i-1]
            height[i] = height[i-1] - velocities[i-1] * dt
            end
        return height
    end

    h0 = 3000.0  # Wysokość początkowa w metrach

    # Obliczenie wysokości dla każdej metody
    height_euler = calculate_height(t_euler, velocities_euler, h0)
    height_heun = calculate_height(t_heun, velocities_heun, h0)
    height_rk4 = calculate_height(t_rk4, velocities_rk4, h0)

    # Wykres straty wysokości w czasie
    plot(t_euler, height_euler, label="Euler", xlabel="Czas (s)", ylabel="Wysokość (m)", lw=2, aspect_ratio=:equal)
    plot!(t_heun, height_heun, label="Heun", lw=2, aspect_ratio=:equal)
    plot!(t_rk4, height_rk4, label="RK4", lw=2, title="Strata wysokości w czasie", aspect_ratio=:equal)

    println("Press Enter to exit...")
    gui()
    readline()
