function fitness(x)
    #return x^2
    return sin(x)
end


# Tylko wartości dodatnie i 0

function initialize_population(pop_size, gene_length)
    return rand(0:2^gene_length-1, pop_size)
end


# Inicjalizacja populacji z liczbami ujemnymi np 5 bit zakres -16 do 15
#function initialize_population(pop_size, gene_length)
#    lower_bound = -(2^(gene_length-1))
#    upper_bound = 2^(gene_length-1) - 1
#    return rand(lower_bound:upper_bound, pop_size)
#end



function tournament_selection(pop, fitness_values, tournament_size)
    selected = rand(1:length(pop), tournament_size)  # Losowe indeksy do turnieju
    # Wybór max
    best_idx = selected[argmax(fitness_values[selected])]
    # Wybór min
    #best_idx = selected[argmin(fitness_values[selected])]
    return pop[best_idx]
end

# Krzyżowanie (jednopunktowe)
function crossover(parent1, parent2, gene_length)
    crossover_point = rand(1:gene_length-1)
    mask = (1 << crossover_point) - 1
    offspring1 = (parent1 & mask) | (parent2 & ~mask)
    offspring2 = (parent2 & mask) | (parent1 & ~mask)
    return offspring1, offspring2
end

# Mutacja (jednobitowa)
function mutate(individual, gene_length, mutation_rate)
    for i in 1:gene_length
        if rand() < mutation_rate
            individual = individual ⊻ (1 << (i-1))
        end
    end
    return individual
end


function genetic_algorithm(
    pop_size, gene_length, generations, crossover_rate, mutation_rate
)
    # Inicjalizacja populacji
    population = initialize_population(pop_size, gene_length)
    for generation in 1:generations
        # Obliczanie wartości fitness
        fitness_values = map(fitness, population)

        # Tworzenie nowej populacji
        new_population = []
        while length(new_population) < pop_size
            # Selekcja
            parent1 = tournament_selection(population, fitness_values, 3)
            parent2 = tournament_selection(population, fitness_values, 3)

            # Krzyżowanie
            if rand() < crossover_rate
                child1, child2 = crossover(parent1, parent2, gene_length)
            else
                child1, child2 = parent1, parent2
            end

            # Mutacja
            child1 = mutate(child1, gene_length, mutation_rate)
            child2 = mutate(child2, gene_length, mutation_rate)

            # Dodanie do nowej populacji
            push!(new_population, child1, child2)
        end

        # Uaktualnienie populacji
        population = new_population[1:pop_size]
    end

    # Najlepsze rozwiązanie max
    best_individual = argmax(map(fitness, population))
    # Najlepsze rozwiązanie min
    #best_individual = argmin(map(fitness, population))
    return population[best_individual], fitness(population[best_individual])
end

# Parametry
pop_size = 20
gene_length = 5  # 5 bitów
generations = 50
crossover_rate = 0.7
mutation_rate = 0.01

# Main
best_solution, best_fitness = genetic_algorithm(
    pop_size, gene_length, generations, crossover_rate, mutation_rate
)
println("Najlepsze rozwiązanie: $best_solution z fitness: $best_fitness")

