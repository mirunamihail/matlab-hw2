function similarity = cosine_similarity(A, B)
  # TODO: Compute the cosine similarity between two column vectors.
  % aflam similaritatea cu formula
  similarity = (A' * B) / (norm(A) * norm(B));
end
