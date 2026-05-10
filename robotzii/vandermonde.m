function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % TODO: Calculate the Vandermonde coefficients
    % clac dim matricei
    n = length(x) - 1;
    A = ones(n + 1, n + 1);
    for i = 1 : n + 1
      for j = 2 : n + 1
        % calc fiecare elem al mat xi ^ j - 1
        A(i, j) = x(i)^(j - 1);
      endfor
    endfor
    coef = A \ y;
endfunction
