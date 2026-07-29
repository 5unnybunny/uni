using Random

# Definicja funkcji aktywacji (funkcja progowa):
function step_function(x)
    return x >= 0 ? 1 : 0
end

# Funkcja perceptronu:
function perceptron(input, weights, bias)
    z = sum(input .* weights) + bias
    return step_function(z)
end

# Funkcja dla testów perceptronu:
function test_perceptron(perceptron_function, inputs, expected_outputs)
    for (i, input) in enumerate(inputs)
        result = perceptron_function(input)
        println("Input: $(input), Output: $result, Expected: $(expected_outputs[i])")
    end
end

# Dane wejściowe dla funkcji logicznych 2-wejściowych:
inputs_2 = [[0, 0], [0, 1], [1, 0], [1, 1]]

# AND:
weights_and = [1, 1]
bias_and = -1.5
println("\nPerceptron dla AND:")
test_perceptron(x -> perceptron(x, weights_and, bias_and), inputs_2, [0, 0, 0, 1])

# OR:
weights_or = [1, 1]
bias_or = -0.5
println("\nPerceptron dla OR:")
test_perceptron(x -> perceptron(x, weights_or, bias_or), inputs_2, [0, 1, 1, 1])

# NAND:
weights_nand = [-1, -1]
bias_nand = 1.5
println("\nPerceptron dla NAND:")
test_perceptron(x -> perceptron(x, weights_nand, bias_nand), inputs_2, [1, 1, 1, 0])

# NOR:
weights_nor = [-1, -1]
bias_nor = 0.5
println("\nPerceptron dla NOR:")
test_perceptron(x -> perceptron(x, weights_nor, bias_nor), inputs_2, [1, 0, 0, 0])

# XOR
function xor_perceptron(input)
    # Warstwa ukryta:
    weights_hidden = [[1, 1], [-1, -1]]
    biases_hidden = [-1.5, -0.5]
    hidden_outputs = [perceptron(input, weights_hidden[i], biases_hidden[i]) for i in 1:2]

    # Warstwa wyjściowa (AND):
    weights_output = [1, 1]
    bias_output = -1.5
    return perceptron(hidden_outputs, weights_output, bias_output)
end

println("\nPerceptron dla XOR:")
test_perceptron(xor_perceptron, inputs_2, [0, 1, 1, 0])

# NOT (dla funkcji jedno-wejściowej):
inputs_not = [[0], [1]]
weights_not = [-1]
bias_not = 0.5
println("\nPerceptron dla NOT:")
test_perceptron(x -> perceptron(x, weights_not, bias_not), inputs_not, [1, 0])
