function signal = apply_reverb(signal, impulse_response)
  %signal = 0;
  % ne asiguram ca e in mono
  impulse_response_in_mono = stereo_to_mono(impulse_response);
  convolution = fftconv(signal, impulse_response_in_mono);
  % normalizam
  signal = convolution / max(abs(convolution));
end
