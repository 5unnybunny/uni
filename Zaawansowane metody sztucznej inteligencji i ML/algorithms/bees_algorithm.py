# --- File: algorithms/bees_algorithm.py ---
import numpy as np

def bees_algorithm(func, bounds, num_bees=50, elite_sites=3, best_sites=10, elite_bees=10, other_bees=5, max_iters=100):
    dim = len(bounds)
    bees = np.random.uniform([b[0] for b in bounds], [b[1] for b in bounds], (num_bees, dim))
    best = None
    best_val = np.inf

    for _ in range(max_iters):
        vals = np.array([func(b) for b in bees])
        idx = np.argsort(vals)
        sorted_bees = bees[idx]

        new_bees = []

        # Recruit around elite sites
        for i in range(elite_sites):
            for _ in range(elite_bees):
                nb = sorted_bees[i] + np.random.normal(0, (bounds[0][1]-bounds[0][0]) * 0.1, dim)
                nb = np.clip(nb, [b[0] for b in bounds], [b[1] for b in bounds])
                new_bees.append(nb)

        # Recruit around best sites (excluding elite sites)
        for i in range(elite_sites, best_sites):
            for _ in range(other_bees):
                nb = sorted_bees[i] + np.random.normal(0, (bounds[0][1]-bounds[0][0]) * 0.1, dim)
                nb = np.clip(nb, [b[0] for b in bounds], [b[1] for b in bounds])
                new_bees.append(nb)

        # Limit the number of bees to num_bees
        remaining = num_bees - len(new_bees)
        if remaining > 0:
            scouts = np.random.uniform([b[0] for b in bounds], [b[1] for b in bounds], (remaining, dim))
            bees = np.vstack((new_bees, scouts))
        else:
            bees = np.array(new_bees[:num_bees])

        # Update best
        for b in bees:
            val = func(b)
            if val < best_val:
                best_val = val
                best = b.copy()

    return best, best_val
