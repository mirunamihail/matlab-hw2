function y_interp = P_spline (coef, x, x_interp)
	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3, i = 0 : n - 1
	% coef = [a0, b0, c0, d0, a1, b1, c1, d1, ..., an-1, bn-1, cn-1, dn-1]
	% x = [x0, x1, ..., xn]
	% y_interp(i) = P_spline(x_interp(i)), i = 0 : length(x_interp) - 1
	% Be careful! Indexes in Matlab start from 1, not 0

	% TODO: Calculate y_interp using the Spline coefficients
  n = length(x) - 1;
  y_interp = zeros(length(x_interp), 1);

  % parcurgem vectorul de x_interp
  for i = 1 : length(x_interp)
    % cautam un interval care sa l contine in vect x
    for j = 1 : n
      if x_interp(i) >= x(j) && x_interp(i) <= x(j + 1)
        int = j;
        break;
      endif
    endfor
    % cazuri speciale
    if x_interp(i) < x(1)
      int = 1;
    endif
    if x_interp(i) > x(n + 1)
      int = n;
    endif
    % calc indexul lui aj din vectorul de coef
    idx = (int - 1) * 4 + 1;
    % diferenta x - xi
    pas = x_interp(i) - x(int);
    % aplicare formula
    y_interp(i) = coef(idx) + coef(idx + 1) * pas + coef(idx + 2) * pas^2 + coef(idx + 3) * pas^3;
  endfor
end
