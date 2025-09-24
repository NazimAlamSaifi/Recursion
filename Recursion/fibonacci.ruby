# fibonacci.rb
def fibs(n)
  return [] if n <= 0
  return [0] if n == 1

  sequence = [0, 1]
  while sequence.length < n
    sequence << sequence[-1] + sequence[-2]
  end
  sequence
end

# Recursive version
def fibs_rec(n)
  return [] if n <= 0
  return [0] if n == 1
  return [0, 1] if n == 2

  seq = fibs_rec(n - 1)
  seq << seq[-1] + seq[-2]
end

# --- Testing ---
puts "Iterative:"
p fibs(8)    # => [0, 1, 1, 2, 3, 5, 8, 13]
p fibs(1)    # => [0]
p fibs(2)    # => [0, 1]
p fibs(10)   # => [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]

puts "\nRecursive:"
p fibs_rec(8)    # => [0, 1, 1, 2, 3, 5, 8, 13]
p fibs_rec(1)    # => [0]
p fibs_rec(2)    # => [0, 1]
p fibs_rec(10)   # => [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]
