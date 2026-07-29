import numpy as np
from collections import deque

def tabu_search(func, bounds, max_iters=500, tabu_size=50, step_size=0.1):
    dim = len(bounds)
    # random initial solution
    sol = np.array([np.random.uniform(b[0], b[1]) for b in bounds])
    best = sol.copy(); best_val = func(best)
    tabu = deque(maxlen=tabu_size)

    for _ in range(max_iters):
        neighbors = []
        for i in range(dim):
            for delta in [-step_size, step_size]:
                nbr = sol.copy()
                nbr[i] = np.clip(nbr[i] + delta, bounds[i][0], bounds[i][1])
                neighbors.append(nbr)

        # evaluate and pick best non-tabu
        vals = [func(x) for x in neighbors]
        sorted_idx = np.argsort(vals)
        for idx in sorted_idx:
            cand = neighbors[idx]
            tup = tuple(cand.round(6))
            if tup not in tabu:
                sol = cand
                val = vals[idx]
                tabu.append(tup)
                if val < best_val:
                    best_val = val; best = sol.copy()
                break
    return best, best_val
