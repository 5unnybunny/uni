import Pkg

try
    using JuMP
    catch e
    Pkg.add("JuMP")
    using JuMP
end

try
    using GLPK  # Solver
    catch e
    Pkg.add("GLPK")
    using GLPK
end

# Create a model
model = Model(GLPK.Optimizer)

# Define variables
@variable(model, x1 >= 0)
@variable(model, x2 >= 0)

# Define the objective function
@objective(model, Max, 3x1 + x2)

# Add constraints
@constraint(model, x1 - 2x2 <= 1)
@constraint(model, -2x1 + x2 <= 2)
@constraint(model, 2x1 + x2 <= 6)

# Solve the model
optimize!(model)

# Output the results
println("Optimal solution:")
println("x1 = ", value(x1))
println("x2 = ", value(x2))
println("Maximum value = ", objective_value(model))
