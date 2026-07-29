import numpy as np
import pandas as pd
from scipy.optimize import differential_evolution
from algorithms.tabu_search import tabu_search
from algorithms.simulated_annealing import simulated_annealing
from algorithms.pso import pso
from algorithms.ant_colony import ant_colony
from algorithms.bees_algorithm import bees_algorithm
from algorithms.bfoa import bfoa

# Benchmark functions
def ackley(x):
    a, b, c = 20, 0.2, 2*np.pi
    d = len(x)
    x = np.asarray(x)
    return -a*np.exp(-b*np.sqrt(np.sum(x**2)/d)) - np.exp(np.sum(np.cos(c*x))/d) + a + np.e

def rastrigin(x):
    x = np.asarray(x)
    return 10*len(x) + np.sum(x**2 - 10*np.cos(2*np.pi*x))

def griewank(x):
    x = np.asarray(x)
    return np.sum(x**2)/4000 - np.prod(np.cos(x/np.sqrt(np.arange(1,len(x)+1)))) + 1

def levy(x):
    x = np.asarray(x)
    w = 1 + (x-1)/4
    return np.sin(np.pi*w[0])**2 + np.sum((w[:-1]-1)**2*(1+10*np.sin(np.pi*w[:-1]+1)**2)) + (w[-1]-1)**2*(1+np.sin(2*np.pi*w[-1])**2)

def rosenbrock(x):
    x = np.asarray(x)
    return np.sum(100*(x[1:]-x[:-1]**2)**2 + (x[:-1]-1)**2)

algos = {
    "Tabu": tabu_search,
    "SA": simulated_annealing,
    "PSO": pso,
    "ACO": ant_colony,
    "Bees": bees_algorithm,
    "BFOA": bfoa
}

funcs = {
    "Ackley": ackley,
    "Rastrigin": rastrigin,
    "Griewank": griewank,
    "Levy": levy,
    "Rosenbrock": rosenbrock
}

bounds = [(-5, 5), (-5, 5)]
repetitions = 20
records = []

print("Szukanie punktów optymalnych...")
computed_optima = {}
for name_f, f in funcs.items():
    result = differential_evolution(f, bounds, seed=42)
    opt_point = result.x
    opt_val = result.fun
    computed_optima[name_f] = {"x": opt_point, "val": opt_val}
    print(f"{name_f}: optimum = {opt_val:.6f} at {opt_point}")

# Run benchmarks
for name_f, f in funcs.items():
    opt_val = computed_optima[name_f]["val"]

    for name_a, alg in algos.items():
        run_vals = []
        for _ in range(repetitions):
            _, best_val = alg(f, bounds)
            run_vals.append(best_val)
        mean_val = np.mean(run_vals)
        std_val = np.std(run_vals)
        run_vals_str = ', '.join(f"{v:.6f}" for v in run_vals)

        records.append([
            name_a,
            name_f,
            opt_val,
            run_vals_str,
            mean_val,
            std_val
        ])

columns = ["Metoda AI", "Funkcja benchmark", "Wartość Optimum", "Wyniki (20 powtórzeń)", "Średnia", "Odchylenie standardowe"]
df = pd.DataFrame(records, columns=columns)

pd.set_option('display.max_colwidth', None)
print("\nTabela wyników:")
print(df.to_string(index=False))

csv_filename = "benchmark_results.csv"
df.to_csv(csv_filename, index=False)
print(f"\nWyniki zapisano do pliku: {csv_filename}")
