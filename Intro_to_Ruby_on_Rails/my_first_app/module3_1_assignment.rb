# require 'httparty'

# class Recipe

# end
require 'rubygems'
require 'HTTParty'
require 'pp'

class Recipe
  include HTTParty

  base_uri "http://food2fork.com/api"
  default_params key: ENV["FOOD2FORK_KEY"], q: "search"
  format :json

  def self.for (keyword)
    get("/search", query: {q: keyword})["recipes"]
  end

end
