function P = Matr(A, n)

P = zeros(size(A));

for i = 1:n
    P = P + A^(i-1);
end

