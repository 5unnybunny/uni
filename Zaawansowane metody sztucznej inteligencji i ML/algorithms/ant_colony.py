# --- File: algorithms/ant_colony.py ---
import numpy as np

def ant_colony(func, bounds, num_ants=20, max_iters=200, rho=0.1, alpha=1.0, beta=2.0):
    dim = len(bounds)
    discret = 50  # number of discrete values per dimension
    tau = np.ones((dim, discret))  # pheromone levels
    coords = [np.linspace(b[0], b[1], discret) for b in bounds]
    best = None
    best_val = np.inf

    for _ in range(max_iters):
        all_solutions = []

        for _ in range(num_ants):
            sol = np.zeros(dim)
            for d in range(dim):
                pheromone = tau[d] ** alpha
                heuristic = 1.0 / (np.abs(coords[d] - np.mean(coords[d])) + 1e-6) ** beta
                prob = pheromone * heuristic
                prob /= prob.sum()
                idx = np.random.choice(discret, p=prob)
                sol[d] = coords[d][idx]
            all_solutions.append(sol)

        # Evaluate and update best
        for sol in all_solutions:
            val = func(sol)
            if val < best_val:
                best_val = val
                best = sol.copy()

        # Pheromone update
        delta = np.zeros_like(tau)
        for sol in all_solutions:
            val = func(sol)
            idxs = [np.abs(coords[d] - sol[d]).argmin() for d in range(dim)]
            for d, idx in enumerate(idxs):
                delta[d, idx] += 1.0 / (val + 1e-9)  # Avoid division by zero

        tau = (1 - rho) * tau + delta

    return best, best_val
