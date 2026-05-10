function reduced_mat = preprocess(mat, min_reviews)
  # TODO: Remove all user rows from `mat` that have strictly less then `min_reviews` reviews.
  [m, n] = size(mat);
  reduced_mat = [];
  % nr de randuri al matricii prelucrate
  row = 1;
  for i = 1 : m
    cnt = 0;
    for j = 1 : n
      % numaram reviews pe fiecare rand
      if mat(i, j) != 0
        cnt = cnt + 1;
      endif
    endfor
    % daca are numarul minim il adaugam in mat
    if cnt >= min_reviews
      reduced_mat(row, :) = mat(i, :);
      % trecem la urm rand din noua matrice
      row = row + 1;
    endif
  endfor
end
