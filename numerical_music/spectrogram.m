function [S f t] = spectrogram(signal, fs, window_size)
	%S = 0;
  %f = 0;
  %t = 0;
  % aflam numarul de windows
  nr_windows = floor(length(signal) / window_size);
  % matricea spectrogram
  S = zeros(window_size, nr_windows);
  for i = 1 : nr_windows
    % impartim vectorul signal dupa nr de windows
    start = (i - 1) * window_size + 1;
    % aplicam fereastra hanning
    line = signal(start : start + window_size - 1) .* hanning(window_size);
    % fft cu rezolutie dubla pe fereastra
    result = fft(line, window_size * 2);
    S(:, i) = abs(result(1 : window_size));
  endfor
  f = (0 : window_size - 1) * (fs / (window_size * 2));
  % ne asiguram ce e coloana
  f = f(:);
  t = (0 : nr_windows - 1) * (window_size / fs);
  t = t(:);
end
