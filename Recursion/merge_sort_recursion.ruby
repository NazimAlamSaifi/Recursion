# merge_sort.rb

def merge_sort(array)
  puts "This was printed recursively"

  # Base case: arrays with 0 or 1 element are already sorted
  return array if array.length <= 1

  # Split array in half
  mid = array.length / 2
  left_half = merge_sort(array[0...mid])
  right_half = merge_sort(array[mid..-1])

  # Merge the sorted halves
  merge(left_half, right_half)
end

def merge(left, right)
  sorted = []
  until left.empty? || right.empty?
    if left.first <= right.first
      sorted << left.shift
    else
      sorted << right.shift
    end
  end
  sorted + left + right
end

# --- Testing ---
puts "Test 1:"
p merge_sort([3, 2, 1, 13, 8, 5, 0, 1])
# => [0, 1, 1, 2, 3, 5, 8, 13]

puts "\nTest 2:"
p merge_sort([105, 79, 100, 110])
# => [79, 100, 105, 110]

puts "\nTest 3 (small array):"
p merge_sort([8])
# => [8]
