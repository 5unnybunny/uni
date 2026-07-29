using Plots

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

# Definicja modelu chłodzenia (równanie różniczkowe Newtona)
function cooling_model(t, y, params)
    k, T_env = params
    dTdt = -k * (y[1] - T_env)
    return [dTdt]
end

# Parametry symulacji
params = (0.07, 25.0)  # Stała chłodzenia i temperatura otoczenia
y0 = [100.0]        	# Początkowa temperatura obiektu
tspan = (0.0, 50.0) 	# Przedział czasowy [s]
h = 0.5             	# Krok czasowy

# Rozwiązanie za pomocą różnych metod
t_euler, y_euler = euler(cooling_model, y0, tspan, h, params)
t_heun, y_heun = heun(cooling_model, y0, tspan, h, params)
t_rk4, y_rk4 = rk4(cooling_model, y0, tspan, h, params)

# Rozwiązanie analityczne
T_env = params[2]
k = params[1]
T0 = y0[1]
analytical(t) = T_env + (T0 - T_env) * exp(-k * t)
T_analytical = analytical.(t_euler)

# Wizualizacja wyników
plot(t_euler, y_euler[1, :], label="Euler", linewidth=2)
plot!(t_heun, y_heun[1, :], label="Heun", linewidth=2)
plot!(t_rk4, y_rk4[1, :], label="RK4", linewidth=2)
plot!(t_euler, T_analytical, label="Analityczne", linestyle=:dash, linewidth=3)
xlabel!("Czas [s]")
ylabel!("Temperatura [°C]")
title!("Symulacja procesu chłodzenia")
