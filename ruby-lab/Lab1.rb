scores = []

puts "How many scores, you want to enter?"
count = gets.chomp.to_i

count.times do |i|
    print "Enter your score: "
    score = gets.chomp.to_f

    while score < 0 || score > 100
        print "Invalid score. Enter a value between 0 and 100: "
        score = gets.chomp.to_f
    end

    scores[i] = score
end

average = scores.sum / scores.length
highest = scores.max
lowest = scores.min

grade = case average
when 90..100
  "A"
when 80...90
  "B"
when 70...80
  "C"
when 60...70
  "D"
else
  "F"
end


puts "\nResults:"
puts "  Average : #{average.round(2)}"
puts "  Grade   : #{grade}"
puts "  Highest : #{highest}"
puts "  Lowest  : #{lowest}"