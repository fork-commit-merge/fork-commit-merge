# Ruby - Medium

def count_lines(content)
  content.lines.count
end

def count_words(content)
  content.split.count
end

def count_characters(content)
  content.length
end

def most_frequent_words(content)
  counts = content.downcase.split.tally
  counts.each_with_index
        .sort_by { |(word, count), index| [-count, index] }
        .first(5)
        .map { |(word, count), _index| [word, count] }
        .to_h
end

def longest_lines(content)
  content.lines.map(&:chomp).sort_by { |line| -line.length }.first(3)
end

if ARGV.empty?
  puts "Usage: ruby text_parser.rb <file>"
  exit 1
end

begin
  content = File.read(ARGV[0])
rescue Errno::ENOENT
  puts "Error: File not found."
  exit 1
rescue Errno::EACCES
  puts "Error: File is not readable."
  exit 1
end

puts "Total lines: #{count_lines(content)}"
puts "Total words: #{count_words(content)}"
puts "Total characters: #{count_characters(content)}"
puts "5 Most Frequent Words: #{most_frequent_words(content)}"
puts "3 Longest Lines:"
longest_lines(content).each { |line| puts line }
