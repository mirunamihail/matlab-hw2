function mono = stereo_to_mono(stereo)
  %mono = stereo;

  % Normalize
  % samples = nr de linii
  % channels = nr de col
  [m, n] = size(stereo);
  mono = zeros(m, 1);
  for i = 1 : m
    sum = 0;
    for j = 1 : n
      % suma coloanei j
      sum = sum + stereo(i, j);
    endfor
    % aplicare formula
    mono(i) = sum / n;
  endfor
  % normalizare
  mono = mono / max(abs(mono));
end
