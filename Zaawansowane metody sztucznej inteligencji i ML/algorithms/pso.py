import numpy as np

def pso(func, bounds, num_particles=30, max_iters=200, w=0.5, c1=1.5, c2=1.5):
    dim = len(bounds)
    # init
    X = np.random.uniform([b[0] for b in bounds], [b[1] for b in bounds], (num_particles, dim))
    V = np.zeros_like(X)
    pbest = X.copy(); pbest_val = np.array([func(x) for x in X])
    gbest = pbest[np.argmin(pbest_val)]; gbest_val = pbest_val.min()

    for _ in range(max_iters):
        r1, r2 = np.random.rand(), np.random.rand()
        for i in range(num_particles):
            V[i] = w*V[i] + c1*r1*(pbest[i]-X[i]) + c2*r2*(gbest-X[i])
            X[i] = np.clip(X[i] + V[i], [b[0] for b in bounds], [b[1] for b in bounds])
            val = func(X[i])
            if val < pbest_val[i]: pbest[i], pbest_val[i] = X[i].copy(), val
            if val < gbest_val: gbest, gbest_val = X[i].copy(), val
    return gbest, gbest_val
