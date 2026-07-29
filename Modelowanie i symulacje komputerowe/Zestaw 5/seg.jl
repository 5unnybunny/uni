using Random

# Configuration Parameters
rows = 20           	# Number of rows in the grid
cols = 20           	# Number of columns in the grid
steps = 50          	# Number of steps to run the simulation
p_a = 0.4           	# Proportion of Type A agents
p_b = 0.4           	# Proportion of Type B agents
threshold = 0.5     	# Satisfaction threshold for agents

# Function to create the initial grid for Schelling's Model
function create_grid(rows::Int, cols::Int, p_a::Float64=0.4, p_b::Float64=0.4)
    grid = fill(' ', rows, cols)
    for row in 1:rows, col in 1:cols
        rand_val = rand()
        if rand_val < p_a
            grid[row, col] = 'A'  # Type A agents
            elseif rand_val < p_a + p_b
            grid[row, col] = 'B'  # Type B agents
            end
        end
    return grid
end

# Function to count same and different neighbors
function count_neighbors(grid, row, col, agent_type)
    rows, cols = size(grid)
    same, different = 0, 0
    for (i, j) in [(0, 1), (1, 0), (0, -1), (-1, 0), (1, 1), (-1, -1), (1, -1), (-1, 1)]  # Moore neighborhood
        ni, nj = row + i, col + j
        if ni > 0 && ni <= rows && nj > 0 && nj <= cols
            if grid[ni, nj] == agent_type
                same += 1
                elseif grid[ni, nj] != ' '  # Different agent type
                different += 1
                end
            end
        end
    return same, different
end

# Function to determine if an agent is satisfied
function is_satisfied(grid, row, col, threshold)
    agent_type = grid[row, col]
    if agent_type == ' '
        return true  # Empty cells are always "satisfied"
        end
    same, different = count_neighbors(grid, row, col, agent_type)
    total = same + different
    return total == 0 || (same / total >= threshold)
end

# Function to update the grid based on satisfaction
function update_grid(grid, threshold)
    rows, cols = size(grid)
    dissatisfied = []
    empty_cells = []

    # Identify dissatisfied agents and empty cells
    for row in 1:rows, col in 1:cols
        if grid[row, col] != ' ' && !is_satisfied(grid, row, col, threshold)
            push!(dissatisfied, (row, col))
            elseif grid[row, col] == ' '
            push!(empty_cells, (row, col))
            end
        end

    # Move dissatisfied agents to random empty cells
    new_grid = copy(grid)
    for (row, col) in dissatisfied
        if isempty(empty_cells)
            break
            end
        new_cell = rand(empty_cells)
        new_grid[new_cell...] = grid[row, col]
        new_grid[row, col] = ' '
        deleteat!(empty_cells, findfirst(x -> x == new_cell, empty_cells))
        end

    return new_grid
end

# Function to run Schelling's Model
function run_schelling(rows::Int=20, cols::Int=20, steps::Int=50, p_a::Float64=0.4, p_b::Float64=0.4, threshold::Float64=0.5)
    grid = create_grid(rows, cols, p_a, p_b)
    for step in 1:steps
        println("Step $step:")
        println(grid_to_string(grid))
        new_grid = update_grid(grid, threshold)
        if new_grid == grid  # Check if the grid has stopped changing
            println("No changes detected. Simulation stopped at step $step.")
            break
            end
        grid = new_grid
        sleep(0.5)  # Add delay for visualization
        end
end

# Helper function to display the grid as a string
function grid_to_string(grid)
    return join([join(row, " ") for row in eachrow(grid)], "\n")
    end

    # Run the simulation with the specified parameters
    run_schelling(rows, cols, steps, p_a, p_b, threshold)
