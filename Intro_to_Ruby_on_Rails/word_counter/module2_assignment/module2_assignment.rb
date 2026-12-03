#Implement all parts of this assignment within (this) module2_assignment2.rb file

#Implement a class called LineAnalyzer.
class LineAnalyzer
  #Implement the following read-only attributes in the LineAnalyzer class. 
  #* highest_wf_count - a number with maximum number of occurrences for a single word (calculated)
  #* highest_wf_words - an array of words with the maximum number of occurrences (calculated)
  #* content          - the string analyzed (provided)
  #* line_number      - the line number analyzed (provided)
  #Add the following methods in the LineAnalyzer class.
  #* initialize() - taking a line of text (content) and a line number
  #* calculate_word_frequency() - calculates result

  #Implement the initialize() method to:
  #* take in a line of text and line number
  #* initialize the content and line_number attributes
  #* call the calculate_word_frequency() method.

  attr_reader :highest_wf_count, :highest_wf_words, :content, :line_number

  def initialize (line, line_no) # CONSTRUCTOR 
    @content = line 
    @line_number = line_no   
    # @highest_wf_count = 0 
    # @highest_wf_words = []
    # puts @content
    # puts @line_number
    # puts "in LineAnalyzer, line #{@line_number} #{@content} "
    # self.calculate_word_frequency(@content)
    # calculate_word_frequency(@content)
    # 
    self.calculate_word_frequency()
  end 

  #Implement the calculate_word_frequency() method to:
  #* calculate the maximum number of times a single word appears within
  #  provided content and store that in the highest_wf_count attribute.
  #* identify the words that were used the maximum number of times and
  #  store that in the highest_wf_words attribute.

  def calculate_word_frequency()
    word_frequency =  Hash.new(0)    
    sentence = @content
    sentence.split.each do |word| 
     word_frequency[word.downcase] += 1 
    end 
    @highest_wf_count = 0 
    word_frequency.each_pair do |key, value| 
      # puts "Key: #{key} value: #{value}" 
      if value > @highest_wf_count
       @highest_wf_count = value
       # highest_wf_words = key
      end
    end
    @highest_wf_words = []
    word_frequency.each_pair do |key, value| 
    # puts "Key: #{key} value: #{value} highest_wf_count: #{highest_wf_count}" 
    if value == @highest_wf_count      
      # puts "Key: #{key} value: #{value}"
      @highest_wf_words.push key
    end
  end 
  puts "highest_wf_words= #{@highest_wf_words} highest_wf_count  = #{@highest_wf_count}"
  end
# 
end

#  Implement a class called Solution. 
class Solution

  # Implement the following read-only attributes in the Solution class.

  #* analyzers - an array of LineAnalyzer objects for each line in the file
  #* highest_count_across_lines - a number with the maximum value for highest_wf_words attribute in the analyzers array.
  #* highest_count_words_across_lines - a filtered array of LineAnalyzer objects with the highest_wf_words attribute 
  #  equal to the highest_count_across_lines determined previously.

  # Implement the following methods in the Solution class.
  #* analyze_file() - processes 'test.txt' into an array of LineAnalyzers and stores them in analyzers.
  #* calculate_line_with_highest_frequency() - determines the highest_count_across_lines and 
  #  highest_count_words_across_lines attribute values
  #* print_highest_word_frequency_across_lines() - prints the values of LineAnalyzer objects in 
  #  highest_count_words_across_lines in the specified format
  
  # Implement the analyze_file() method() to:
  #* Read the 'test.txt' file in lines 
  #* Create an array of LineAnalyzers for each line in the file
  # 
 # include Enumerable
 attr_reader  :analyzers, :highest_count_across_lines, :highest_count_words_across_lines
  def initialize
    @analyzers = []
    # @highest_count_across_lines = nil
    # @highest_count_words_across_lines = nil
  end

  def analyze_file()
    # LineAnalyzers = []
    line_num = 0
    File.foreach('test.txt' ) do |line|   
      line_num += 1
      line_analyzer = LineAnalyzer.new(line,line_num)
      @analyzers << line_analyzer
    end  
    rescue Exception => e
      puts e.message
      puts "Let's pretend this didn't happen..."
  #  end
  end

  # Implement the calculate_line_with_highest_frequency() method to:
  #* calculate the maximum value for highest_wf_count contained by the LineAnalyzer objects in analyzers array
  #  and stores this result in the highest_count_across_lines attribute.
  #* identifies the LineAnalyzer objects in the analyzers array that have highest_wf_count equal to highest_count_across_lines 
  #  attribute value determined previously and stores them in highest_count_words_across_lines.
  def calculate_line_with_highest_frequency()
    @highest_count_across_lines = 0
    @highest_count_words_across_lines = []
 
    @analyzers.each do | each_la |
      @highest_count_across_lines = each_la.highest_wf_count if @highest_count_across_lines < each_la.highest_wf_count
    end
 
    @analyzers.each do | each_la |
      if each_la.highest_wf_count == @highest_count_across_lines
        @highest_count_words_across_lines.push each_la
      end
    end
  end

  #Implement the print_highest_word_frequency_across_lines() method to
  #* print the values of objects in highest_count_words_across_lines in the specified format
  def print_highest_word_frequency_across_lines()
    wordlist = []    
    puts "the words that appear the most are:"
    @highest_count_words_across_lines.each do | each_la|
      wordlist << each_la.highest_wf_words
      #  print each_la.highest_wf_words
      print "#{each_la.highest_wf_words}"
    end
    # puts wordlist
  end

end
