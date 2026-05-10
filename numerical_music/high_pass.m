function signal = high_pass(signal, fs, cutoff_freq)
  %signal = 0;
  n = length(signal);
  % aplicam fourier
  x = fft(signal);
  % vector de frec
  f = (0 : n - 1) * (fs / n);
  % il face coloana
  f = f(:);
  % cream masca cu simetrie
  mask = ones(n, 1);
  for i = 1 : floor(n / 2)
    % daca frec e mai mic decat cutoff_freq
    if f(i) < cutoff_freq
      mask(i) = 0;
      mask(n - i + 1) = 0;
    endif
  endfor
  % aplicam masca
  x = x .* mask;
  % aplicam inversa fft
  fil_sig = ifft(x);
  % normalizam
  fil_sig = fil_sig / max(abs(fil_sig));
  signal = fil_sig;
end
