using Random
try
    using Plots
    catch e
    import Pkg
    Pkg.add("Plots")
    using Plots
end

function nagel_schreckenberg_2d(
    n_cells_x::Int,   	# Length of the horizontal road
    n_cells_y::Int,   	# Length of the vertical road
    v_max::Int,       	# Maximum velocity
    p_slowdown::Float64,  # Probability of random slowdown
    p_spawn::Float64, 	# Probability of spawning a new car
    n_steps::Int      	# Number of time steps
    )
    # Initialize roads
    road_x = fill(-1, n_cells_x)  # Horizontal road (cars move right)
    road_y = fill(-1, n_cells_y)  # Vertical road (cars move down)

    # Define intersection region (e.g., middle of the roads)
    intersection_x = div(n_cells_x, 2)
    intersection_y = div(n_cells_y, 2)

    # Array to store the total number of cars at each step
    car_counts = Int[]  # Empty array

    # Helper function to calculate distance to the next car
    function distance_to_next(road, pos, wrap::Bool)
        n_cells = length(road)
        for d in 1:(n_cells - 1)
            next_pos = wrap ? mod(pos + d - 1, n_cells) + 1 : pos + d
            if next_pos > n_cells || road[next_pos] != -1
                return d
                end
            end
        return n_cells
        end

    # Visualization helper
    function plot_roads(step)
        fig = plot(aspect_ratio = :equal, size = (800, 800))
        # Horizontal road
        for pos in 1:n_cells_x
            if road_x[pos] != -1
                scatter!([pos], [intersection_y], color=:blue, label="", marker=:circle, ms=8)
                else
                scatter!([pos], [intersection_y], color=:gray, label="", marker=:square, ms=5)
                end
            end

        # Vertical road
        for pos in 1:n_cells_y
            if road_y[pos] != -1
                scatter!([intersection_x], [pos], color=:red, label="", marker=:circle, ms=8)
                else
                scatter!([intersection_x], [pos], color=:gray, label="", marker=:square, ms=5)
                end
            end

        # Add intersection
        scatter!([intersection_x], [intersection_y], color=:black, label="", marker=:diamond, ms=10)

        title!("Step $step")
        xlims!(1, n_cells_x)
        ylims!(1, n_cells_y)
        xlabel!("Horizontal Road")
        ylabel!("Vertical Road")
        return fig
        end

    # Simulation loop
    for step in 1:n_steps
        # New states for roads
        new_road_x = fill(-1, n_cells_x)
        new_road_y = fill(-1, n_cells_y)

        # Update horizontal road
        for pos in 1:(n_cells_x - 1)  # Skip last cell for processing
            if road_x[pos] != -1
                velocity = road_x[pos]
                # Step 1: Acceleration
                velocity = min(velocity + 1, v_max)
                # Step 2: Deceleration
                distance = distance_to_next(road_x, pos, false)
                velocity = min(velocity, distance - 1)

                # Handle interaction at the intersection
                if pos < intersection_x && (pos + velocity) >= intersection_x
                    # Check vertical road
                    if road_y[intersection_y] != -1
                        velocity = min(velocity, intersection_x - pos - 1)
                        end
                    end

                # Step 3: Random slowdown
                if rand() < p_slowdown
                    velocity = max(velocity - 1, 0)
                    end

                # Step 4: Car movement
                new_pos = pos + velocity
                if new_pos < n_cells_x  # Ensure car doesn't move beyond road
                    new_road_x[new_pos] = velocity
                    end
                end
            end

        # Remove cars at the last cell (despawn)
        if road_x[n_cells_x] != -1
            road_x[n_cells_x] = -1
            end

        # Update vertical road
        for pos in 1:(n_cells_y - 1)  # Skip last cell for processing
            if road_y[pos] != -1
                velocity = road_y[pos]
                # Step 1: Acceleration
                velocity = min(velocity + 1, v_max)
                # Step 2: Deceleration
                distance = distance_to_next(road_y, pos, false)
                velocity = min(velocity, distance - 1)

                # Handle interaction at the intersection
                if pos < intersection_y && (pos + velocity) >= intersection_y
                    # Check horizontal road
                    if road_x[intersection_x] != -1
                        velocity = min(velocity, intersection_y - pos - 1)
                        end
                    end

                # Step 3: Random slowdown
                if rand() < p_slowdown
                    velocity = max(velocity - 1, 0)
                    end

                # Step 4: Car movement
                new_pos = pos + velocity
                if new_pos < n_cells_y  # Ensure car doesn't move beyond road
                    new_road_y[new_pos] = velocity
                    end
                end
            end

        # Remove cars at the last cell (despawn)
        if road_y[n_cells_y] != -1
            road_y[n_cells_y] = -1
            end

        # Spawn new cars on horizontal road
        if rand() < p_spawn && new_road_x[1] == -1
            new_road_x[1] = rand(0:v_max)
            end

        # Spawn new cars on vertical road
        if rand() < p_spawn && new_road_y[1] == -1
            new_road_y[1] = rand(0:v_max)
            end

        # Update roads
        road_x = new_road_x
        road_y = new_road_y

        # Count cars on both roads
        total_cars = count(x -> x != -1, road_x) + count(y -> y != -1, road_y)
        push!(car_counts, total_cars)

        # Visualization of the current step
        fig = plot_roads(step)
        display(fig)
        sleep(0.35)  # Pause to visualize
        end

    return car_counts  # Return the car counts array
end

# Parameters
n_cells_x = 32      	# Length of the horizontal road
n_cells_y = 32      	# Length of the vertical road
v_max = 5           	# Maximum velocity
p_slowdown = 0.5    	# Probability of random slowdown
p_spawn = 0.5       	# Probability of spawning a new car
n_steps = 20       	# Number of time steps

# Run simulation
car_counts = nagel_schreckenberg_2d(n_cells_x, n_cells_y, v_max, p_slowdown, p_spawn, n_steps)

# Print car counts
#println("Car counts at each step: $car_counts")

steps = 1:n_steps
plot(steps, car_counts, title="Number of Cars Over Time", xlabel="Step", ylabel="Number of Cars",
     label="Cars", linewidth=2, color=:blue, marker=:circle)

gui()
println("Press Enter to exit...")
readline()
