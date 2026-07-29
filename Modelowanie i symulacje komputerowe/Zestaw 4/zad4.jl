import Pkg

try
    using Plots
    catch e
    Pkg.add("Plots")
    using Plots
end


try
    pyplot()
    catch e
    Pkg.add("PyPlot")
    Pkg.build("PyCall")
    pyplot()
end

# Function to generate the Julia Set
function julia_set(width::Int, height::Int, x_range::Tuple, y_range::Tuple, c::ComplexF64, max_iter::Int)
    julia_image = zeros(Int, height, width)
    for i in 1:height
        for j in 1:width
            x = x_range[1] + (j - 1) * (x_range[2] - x_range[1]) / (width - 1)
            y = y_range[1] + (i - 1) * (y_range[2] - y_range[1]) / (height - 1)
            z = complex(x, y)
            iter = 0
            while abs(z) <= 2 && iter < max_iter
                z = z^2 + c
                #z = c * sin(z)
                #z = c * exp(z)
                #z = c * z * (1 - z)
                iter += 1
                end
            julia_image[i, j] = iter
            end
        end
    return julia_image
end

# Function to generate the Mandelbrot Set
function mandelbrot_set(width::Int, height::Int, x_range::Tuple, y_range::Tuple, max_iter::Int)
    mandelbrot_image = zeros(Int, height, width)
    for i in 1:height
        for j in 1:width
            x = x_range[1] + (j - 1) * (x_range[2] - x_range[1]) / (width - 1)
            y = y_range[1] + (i - 1) * (y_range[2] - y_range[1]) / (height - 1)
            c = complex(x, y)
            z = complex(0, 0)
            iter = 0
            while abs(z) <= 2 && iter < max_iter
                z = z^2 + c
                iter += 1
                end
            mandelbrot_image[i, j] = iter
            end
        end
    return mandelbrot_image
end

# Visualization for the Julia Set
function save_julia(width::Int, height::Int, x_range::Tuple, y_range::Tuple, c::ComplexF64, max_iter::Int, filename::String)
    julia_image = julia_set(width, height, x_range, y_range, c, max_iter)
    julia_plot = heatmap(x_range[1]:((x_range[2] - x_range[1]) / (width - 1)):x_range[2],
                         y_range[1]:((y_range[2] - y_range[1]) / (height - 1)):y_range[2],
                         julia_image, color=:plasma, xlabel="Re", ylabel="Im", title="Julia Set")
    savefig(julia_plot, filename)
end

# Visualization for the Mandelbrot Set
function save_mandelbrot(width::Int, height::Int, x_range::Tuple, y_range::Tuple, max_iter::Int, filename::String)
    mandelbrot_image = mandelbrot_set(width, height, x_range, y_range, max_iter)
    mandelbrot_plot = heatmap(x_range[1]:((x_range[2] - x_range[1]) / (width - 1)):x_range[2],
                              y_range[1]:((y_range[2] - y_range[1]) / (height - 1)):y_range[2],
                              mandelbrot_image, color=:viridis, xlabel="Re", ylabel="Im", title="Mandelbrot Set")
    savefig(mandelbrot_plot, filename)
end

# Main script
println("Generating Julia Set and Mandelbrot Set as images...")

# File paths
julia_file = "julia_set_pyplot.png"
mandelbrot_file = "mandelbrot_set_pyplot.png"

# Save fractals as images
save_julia(800, 800, (-2.0, 2.0), (-2.0, 2.0), -0.7 + 0.27015im, 300, julia_file)
save_mandelbrot(800, 800, (-2.0, 1.0), (-1.5, 1.5), 300, mandelbrot_file)

println("Images saved:")
println(" - Julia Set: $julia_file")
println(" - Mandelbrot Set: $mandelbrot_file")
