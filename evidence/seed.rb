# Write the conference matrix as exponents of i, with dots on its diagonal.
v = 73
subgroup = 9.times.map { |k| 2.pow(k, v) }
reps = [1, 3, 5, 9, 11, 13, 17, 25]
cosets = reps.to_h { |r| [r, subgroup.map { |h| r*h % v }] }
raise 'coset partition' unless cosets.values.flatten.sort == (1...v).to_a

negative_sets = [[5,9,11,25], [11,13,17,25], [1,3,5,11],
                 [5,9,13,17], [5,9,11,17,25]].map do |indices|
  indices.flat_map { |r| cosets.fetch(r) }
end
words = negative_sets.map { |e| Array.new(v) { |x| e.include?(x) ? -1 : 1 } }
profile = words.map do |w|
  Array.new(v) { |t| w.each_index.sum { |x| w[x]*w[(x+t)%v] } }
end
table = [[-7,-7,1,9], [17,-7,1,-15], [17,-7,1,-15], [-7,5,-3,1], [-3,9,1,5]]
raise 'printed certificate' unless profile.map { |row| row.values_at(1,3,5,11) } == table
raise 'autocorrelation substitution' unless profile[1] == profile[2]
[1,3].each do |j|
  e = negative_sets[j]
  raise 'translation test' unless e.product(e).map { |x,y| (x+y)%v }.uniq.size == v
end
a, b, c, d = words.values_at(0,2,3,4)
raise 'row sums' unless [a,b,c,d].map(&:sum) == [1,1,1,-17]
raise 'skew words' unless [a,b].all? { |w| w[0]==1 && (1...v).all? { |x| w[x]==-w[-x] } }
raise 'four-word Gram' unless profile.values_at(0,2,3,4).transpose.map(&:sum) == [4*v]+[0]*(v-1)

phase = { [1,1]=>'0', [-1,1]=>'1', [-1,-1]=>'2', [1,-1]=>'3' }
(2*v).times do |i|
  puts Array.new(2*v) { |j|
    next '.' if i == j
    lag = (j-i)%v
    back = c[(-i-j)%v]
    pair = case [i/v,j/v]
           when [0,0] then [a[lag], b[-lag]]
           when [0,1] then [back, -d[lag]]
           when [1,0] then [-back, d[-lag]]
           when [1,1] then [a[lag], b[lag]]
           end
    phase.fetch(pair)
  }.join
end
