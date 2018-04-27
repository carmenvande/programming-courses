# require 'httparty'

# class Recipe

# end
# require 'rubygems'
require 'HTTParty'
require 'pp'

class Recipe
  include HTTParty  


    key_value = ENV['FOOD2FORK_KEY']
  hostport = ENV['FOOD2FORK_SERVER_AND_PORT']||'www.food2fork.com'
  base_uri "http://#{hostport}/api"
  default_params key: key_value
  #
   base_uri "http://food2fork.com/api"
  # default_params key: ENV["FOOD2FORK_KEY"], q: "search"
  format :json    

  def self.for term     
    get("/search", query: {q: term})["recipes"]    
  end
end


#     # base_uri "https://food2fork.com/api" #rspec
#   base_uri "http://food2fork.com/api"
#   default_params key: ENV["FOOD2FORK_KEY"], q: "search"
#   format :json    

#   def self.for term     
#     get("/search", query: {q: term})["recipes"]    
#   end
# end

# # pp Recipe.for "corn"
