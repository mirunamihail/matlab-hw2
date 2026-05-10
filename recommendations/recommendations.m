function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
  # TODO: Get the best `num_recoms` recommandations similar with 'liked_theme'.
  mat = read_mat(path);
  % procesam matricea
  mat = preprocess(mat, min_reviews);
  % calc matricile reduse
  [~, ~, V] = svds(mat, num_features);
  % initializam vectorul
  recoms = zeros(1, num_recoms);
  % luam linia cu indicele liked_theme si o facem vec col pt cosine_similarity
  liked = V(liked_theme, :)';
  % calculam r
  n = size(V, 1);
  % vector pt similaritatea fiecarei theme cu liked
  similarity = zeros(1, n);
  % indicii randurilor
  % indices = 1 : n;
  for j = 1 : n
    % fara randul liked
    if j != liked_theme
      % calc similaritate pt fiecare rand din mat V de themes
      similarity(j) = cosine_similarity(liked, V(j, :)');
    endif
  endfor
  % sort descrescator dupa similaritate
  % in fct de asta sortam si vect de indici
  [~, indices] = sort(similarity, 'descend');
  % afisam indici randurilor cu cea mai mare similaritate
  recoms = indices(1 : num_recoms);
end
