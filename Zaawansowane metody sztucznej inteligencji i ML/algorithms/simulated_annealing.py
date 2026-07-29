import numpy as np

def simulated_annealing(func, bounds, max_iters=1000, T0=1.0, alpha=0.99):
    dim = len(bounds)
    sol = np.array([np.random.uniform(b[0], b[1]) for b in bounds])
    best = sol.copy(); best_val = func(best)
    T = T0
    for _ in range(max_iters):
        # neighbor
        i = np.random.randint(dim)
        cand = sol.copy()
        cand[i] = np.clip(cand[i] + np.random.normal(0, (bounds[i][1]-bounds[i][0])*0.1), bounds[i][0], bounds[i][1])
        val = func(cand);
        if val < best_val:
            best_val = val; best = cand.copy()
        # accept condition
        if val < func(sol) or np.random.rand() < np.exp(-(val-func(sol))/T):
            sol = cand
        T *= alpha
    return best, best_val
