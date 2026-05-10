function x = oscillator(freq, fs, dur, A, D, S, R)
  %x = 0;
  % nr total de samples
  n = round(fs * dur);
  % vector de la 0 la dur cu pas 1 / sampling_rate
  time = 0 : (1 / fs) : dur;
  time = time(1 : end - 1);
  % calculam sin_wave
  sin_wave = sin(2 * pi * freq * time);
  % calc samples pt fiecare faza
  n_a = floor(A * fs);
  n_d = floor(D * fs);
  n_r = floor(R * fs);
  n_s = n - n_a - n_d - n_r;
  % construim vectorii pentru fiecare faza a envelopei folosind rampe liniare
  % de la 0 la 1 cu pas n_a elemente
  attack = linspace(0, 1, n_a);
  % de la 1 la sustain cu n_d elem
  decay = linspace(1, S, n_d);
  % de la sustain la 0 cu n_d elem
  release = linspace(S, 0, n_r);
  % vector de sustain
  sustain = S * ones(1, n_s);
  % ii concatenam
  envelope = [attack, decay, sustain, release];
  % inmultim envelope cu sin_wave si transpunem pt vector coloana
  x = (sin_wave .* envelope)';
end
