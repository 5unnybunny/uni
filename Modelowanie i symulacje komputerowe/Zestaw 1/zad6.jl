function dense_to_sparse(A)
    m, n = size(A)
    sparse_rows = Vector{Dict{Int, Int}}(undef, m)
    for i in 1:m
        row_dict = Dict{Int, Int}()
        for j in 1:n
            if A[i,j] != 0
                row_dict[j] = A[i,j]
                end
            end
        sparse_rows[i] = row_dict
        end
    return sparse_rows
end

function sparse_matrix_mult(A_sparse, B_sparse)
    m = length(A_sparse)
    p = 0
    for row in B_sparse
        if !isempty(row)
            current_max = maximum(keys(row))
            p = max(p, current_max)
            end
        end
    result = [Dict{Int, Int}() for _ in 1:m]
        for i in 1:m
            a_row = A_sparse[i]
            for (j, a_val) in a_row
                b_row = B_sparse[j]
                for (k, b_val) in b_row
                    product = a_val * b_val
                    if haskey(result[i], k)
                        result[i][k] += product
                        else
                        result[i][k] = product
                        end
                    end
                end
            end
        return result
    end

    function sparse_to_dense(sparse_mat)
        m = length(sparse_mat)
        n = 0
        for row in sparse_mat
            if !isempty(row)
                current_max = maximum(keys(row))
                n = max(n, current_max)
                end
            end
        dense_mat = zeros(Int, m, n)
        for i in 1:m
            for (j, val) in sparse_mat[i]
                dense_mat[i,j] = val
                end
            end
        return dense_mat
    end

    # Definicja macierzy A
    A = [
        9 0 0 3 1 0 1;
        0 11 2 1 0 0 2;
        0 1 10 2 0 0 0;
        2 1 2 9 1 0 0;
        1 0 0 1 12 0 1;
        0 0 0 0 0 8 0;
        2 2 0 0 3 0 8 ]

    # Konwersja na format rzadki
    A_sparse = dense_to_sparse(A)

    # Mnożenie macierzy rzadkich A*A
    A_squared_sparse = sparse_matrix_mult(A_sparse, A_sparse)

    # Konwersja wyniku na macierz gęstą
    A_squared_dense = sparse_to_dense(A_squared_sparse)

    # Obliczenie A^2 w formacie gęstym
    A_squared_actual = A * A

    # Porównanie wyników
    println("Macierz A^2 obliczona przy użyciu mnożenia macierzy rzadkich:")
    println(A_squared_dense)
    println("\nMacierz A^2 obliczona standardowo:")
    println(A_squared_actual)
    println("\nCzy macierze są identyczne? ", A_squared_dense == A_squared_actual)
