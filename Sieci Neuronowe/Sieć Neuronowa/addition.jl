try
	using Flux
catch e
	import Pkg
	Pkg.add("Flux")
	using Flux
end
using Random


redirect_stderr(devnull)

# Step 1: Prepare the dataset
function generate_data(num_samples::Int)
    x = rand(0:100, num_samples, 2)  # Generate random pairs of numbers
    y = sum(x, dims=2)               # Compute the sum for each pair
    return x, y
end

# Generate training and testing data
train_x, train_y = generate_data(1000)
test_x, test_y = generate_data(200)

# Normalize the data
train_x = train_x ./ 100
train_y = train_y ./ 200
test_x = test_x ./ 100
test_y = test_y ./ 200

# Define the neural network model
model = Chain(
    Dense(2, 16, relu),  # Hidden layer with 16 neurons
    Dense(16, 12, relu), # Another hidden layer
    Dense(12, 1)         # Output layer
)

# Define the loss function
loss_fn(y_pred, y_true) = Flux.Losses.mse(y_pred, y_true)

# Define the optimizer and associate it with the model
optimizer = Flux.Adam()
state = Flux.setup(optimizer, model)

# Prepare the data for training
train_data = [(train_x[i, :], reshape([train_y[i]], 1, 1)) for i in 1:size(train_x, 1)]

# Training loop
println("Training the model...")
for epoch in 1:100
    for (x, y) in train_data
        # Convert x and y to Float32 and reshape them to match the model's input dimensions
        x = reshape(Float32.(x), :, 1)  # Ensure x is a Float32 column vector
        y = Float32.(y)                 # Ensure y is a Float32 matrix

        # Compute gradients explicitly
        gs = Flux.gradient(model) do m
            loss_fn(m(x), y)
        end

        # Update model parameters using optimizer
        Flux.update!(state, model, gs)
    end

    # Monitor progress
    if epoch % 10 == 0
        train_x_f32 = Float32.(train_x')  # Ensure Float32 for the whole dataset
        train_y_f32 = Float32.(train_y')
        train_loss = loss_fn(model(train_x_f32), train_y_f32)
        println("Epoch $epoch - Loss: $train_loss")
    end
end


# Test the model
function test_model(model, test_x, test_y)
    test_x_f32 = Float32.(test_x')  # Ensure Float32 inputs
    test_y_f32 = Float32.(test_y')
    predictions = model(test_x_f32)
    test_loss = loss_fn(predictions, test_y_f32)
    println("Test Loss: $test_loss")
    return predictions .* 200, test_y .* 200  # Denormalize results
end

predictions, true_values = test_model(model, test_x, test_y)

# Display sample predictions
println("Sample predictions:")
for i in 1:5
    println("Input: $(test_x[i, :] .* 100) => Prediction: $(round(predictions[i], digits=2)) | True: $(round(true_values[i], digits=2))")
end

