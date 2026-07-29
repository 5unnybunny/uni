using Random

# Function to create the initial grid
function create_grid(rows::Int, cols::Int, p_alive::Float64=0.2)
    return rand(Bool, rows, cols) .< p_alive
    #return [
    #spinner
    #false false false false false
    #false false true false false
    #false false true false false
    #false false true false false
    #false false false false false
    #glider
    #false false false false false false
    #false false true false false false
    #false false false true false false
    #false true true true false false
    #false false false false false false
    #false false false false false false
    #E
    #false false false false false false false false false
    #false false false false false false false false false
    #false false true false true false true false false
    #false false true false true false true false false
    #false false true true true true true false false
    #false false false false false false false false false
    #false false false false false false false false false
    #]
end

# Function to count neighbors
function count_neighbors(grid, row, col)
    rows, cols = size(grid)
    count = 0
    for i in -1:1, j in -1:1
        if i == 0 && j == 0
            continue
            end
        ni, nj = row + i, col + j
        if ni > 0 && ni <= rows && nj > 0 && nj <= cols
            count += grid[ni, nj]
            end
        end
    return count
end

# Function to update the grid based on the rules
function update_grid(grid)
    rows, cols = size(grid)
    new_grid = similar(grid)
    for row in 1:rows, col in 1:cols
        neighbors = count_neighbors(grid, row, col)
        if grid[row, col]
            new_grid[row, col] = neighbors == 2 || neighbors == 3
            else
            new_grid[row, col] = neighbors == 3
            end
        end
    return new_grid
end

# Function to run the Game of Life
function run_game_of_life(rows::Int=20, cols::Int=20, steps::Int=50, p_alive::Float64=0.2)
    grid = create_grid(rows, cols, p_alive)
    for step in 1:steps
        println("Step $step:")
        println(grid_to_string(grid))
        grid = update_grid(grid)
        sleep(0.5)  # Add delay for visualization
        end
end

# Helper function to display the grid as a string
function grid_to_string(grid)
    return join([join([cell ? "■" : "□" for cell in row], " ") for row in eachrow(grid)], "\n")
    end

    # Run the simulation
    run_game_of_life()
