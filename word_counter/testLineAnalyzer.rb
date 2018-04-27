class LineAnalyzer
 
  attr_reader :highest_wf_count, :highest_wf_words, :content, :line_number
 
  def initialize(line, line_num)
    @content            = line
    @line_number        = line_num
    self.calculate_word_frequency(@content)
  end
 
  def calculate_word_frequency(content)
    word_frequency = Hash.new(0)
    content.split.each do | word |
      word_frequency[word.downcase] += 1
    end
    @highest_wf_count = word_frequency.values.max
    @highest_wf_words = []
    word_frequency.each do | key, value |
      @highest_wf_words.push key if value == @highest_wf_count
    end
  end
end
 
class Solution
 
  attr_reader :analyzers, :highest_count_across_lines, :highest_count_words_across_lines
 
  def initialize
    @analyzers = []
  end
 
  def analyze_file
    if File.exist? ('test.txt')
      line_num = 1
      File.foreach ('test.txt') do | line |
        current_la = LineAnalyzer.new(line.chomp, line_num)
        @analyzers.push current_la
        line_num += 1
      end
    end
    @analyzers
  end
 
  def calculate_line_with_highest_frequency
    @highest_count_across_lines = 0
    @highest_count_words_across_lines = []
 
    @analyzers.each do | current_la |
      @highest_count_across_lines = current_la.highest_wf_count if @highest_count_across_lines < current_la.highest_wf_count
    end
 
    @analyzers.each do | current_la |
      if current_la.highest_wf_count == @highest_count_across_lines
        @highest_count_words_across_lines.push current_la
      end
    end
  end
 
  def print_highest_word_frequency_across_lines
    puts "The following words have the highest word frequency per line:"
    @highest_count_words_across_lines.each do | current_la |
      print current_la.highest_wf_words
      puts " in line #{current_la.line_number}"
    end
  end
 
end

