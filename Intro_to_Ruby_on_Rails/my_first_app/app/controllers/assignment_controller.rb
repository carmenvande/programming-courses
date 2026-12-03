class AssignmentController < ApplicationController
  def recipe
  	@search_term = params[:looking_for] || 'chocolate'
  	@recipes = Recipe.for(@search_term)
  end
end
