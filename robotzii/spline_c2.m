function coef = spline_c2 (x, y)
	% Remember that the indexes in Matlab start from 1, not 0

	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3
	% si'(x)  =      bi         + 2ci(x - xi)  + 3di(x - xi)^2
	% si''(x) =                   2ci          + 6di(x - xi)
  n = length(x) - 1;
  % mat cu 4n ecuatii
  A = sparse(4 * n, 4 * n);
  b = zeros(4 * n, 1);
  % contor pt liniile matricei
  nr = 1;

	% TOOD 1: si(xi) = yi, i = 0 : n - 1
  % punem val spline din stanga fiecarui int
  for i = 1 : n
    % coef ai
    A(nr, (i - 1) * 4 + 1) = 1;
    b(nr) = y(i);
    % urm ecuatie
    nr = nr + 1;
  endfor
  % TODO 2: s_n-1(xn) = yn
  % calc val spline in ult punct
  % calc lungime ult interval
  pas = x(n + 1) - x(n);
  % coef an-1
  A(nr, (n - 1) * 4 + 1) = 1;
  % coef bn-1
  A(nr, (n - 1) * 4 + 2) = pas;
  % coef cn-1
  A(nr, (n - 1) * 4 + 3) = pas^2;
  % coef dn-1
  A(nr, (n - 1) * 4 + 4) = pas^3;
  b(nr) = y(n + 1);
  nr = nr + 1;

	% TODO 3: si(x_i+1) = s_i+1(x_i+1), i = 0 : n - 1
  % continuitatea pct din interiorul spline ului
  for i = 1 : n - 1
    % calc lungime interval
    pas = x(i + 1) - x(i);
    % coef ai bi ci di
    A(nr, (i - 1) * 4 + 1) = 1;
    A(nr, (i - 1) * 4 + 2) = pas;
    A(nr, (i - 1) * 4 + 3) = pas^2;
    A(nr, (i - 1) * 4 + 4) = pas^3;
    % coef lui ai+1
    A(nr, i * 4 + 1) = -1;
    b(nr) = 0;
    nr = nr + 1;
  endfor

	% TODO 4: si'(x_i+1) = s_i+1'(x_i+1), i = 0 : n - 1
  % continuitatea derivatei
  for i = 1 : n - 1
    pas = x(i + 1) - x(i);
    % coef bi ci di
    A(nr, (i - 1) * 4 + 2) = 1;
    A(nr, (i - 1) * 4 + 3) = 2 * pas;
    A(nr, (i - 1) * 4 + 4) = 3 * pas^2;
    % coef bi+1
    A(nr, i * 4 + 2) = -1;
    b(nr) = 0;
    nr = nr + 1;
  endfor

	% TODO 5: si''(x_i+1) = s_i+1''(x_i+1), i = 0 : n - 1
  % continuitatea derivatei 2
  for i = 1 : n - 1
    pas = x(i + 1) - x(i);
    % coef ci di
    A(nr, (i - 1) * 4 + 3) = 2;
    A(nr, (i - 1) * 4 + 4) = 6 * pas;
    % coef ci+1
    A(nr, i * 4 + 3) = -2;
    b(nr) = 0;
    nr = nr + 1;
  endfor

  % cond spline natural la 6 si 7
	% TODO 6: s0''(x0) = 0
  % coef c0
  A(nr, 3) = 2;
  b(nr) = 0;
  nr = nr + 1;

	% TODO 7: s_n-1''(x_n) = 0
  pas = x(n + 1)- x(n);
  % coef c1
  A(nr, (n - 1) * 4 + 3) = 2;
  % coef d1
  A(nr, (n - 1) * 4 + 4) = 6 * pas;
  b(nr) = 0;
  nr = nr + 1;

	% Solve the system of equations
  % contine a0,..d0,..,an-1,..,dn-1 pe o linie
  coef = A \ b;
end
