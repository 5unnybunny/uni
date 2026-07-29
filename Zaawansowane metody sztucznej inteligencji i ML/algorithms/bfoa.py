import numpy as np

def bfoa(func, bounds, S=30, Nc=20, Ns=10, C=0.1, Ped=0.25, Ned=5):
    dim = len(bounds)
    bacteria = np.random.uniform([b[0] for b in bounds], [b[1] for b in bounds], (S, dim))
    fitness = np.array([func(b) for b in bacteria])
    best = bacteria[np.argmin(fitness)]; best_val = fitness.min()
    for _ in range(Nc):
        # chemotaxis
        for _ in range(Ns):
            for i in range(S):
                health = 0
                # tumble
                delta = np.random.randn(dim)
                delta /= np.linalg.norm(delta)
                candidate = np.clip(bacteria[i] + C*delta, [b[0] for b in bounds], [b[1] for b in bounds])
                val = func(candidate)
                if val < fitness[i]:
                    bacteria[i], fitness[i] = candidate, val
                health += fitness[i]
        # reproduction
        idx = np.argsort(fitness)
        bacteria, fitness = bacteria[idx], fitness[idx]
        # split: best half reproduce, worst half die
        bacteria[S//2:] = bacteria[:S//2]
        fitness[S//2:] = fitness[:S//2]
        # elimination-dispersal
        for i in range(S):
            if np.random.rand() < Ped:
                bacteria[i] = np.random.uniform([b[0] for b in bounds], [b[1] for b in bounds])
                fitness[i] = func(bacteria[i])
        if fitness.min() < best_val:
            best_val = fitness.min(); best = bacteria[np.argmin(fitness)].copy()
    return best, best_val
