class Coursera
	include HTTParty
	base_uri "edutechional-resty.herokuapp.com/posts.json"
	# base_uri "edutechional-resty.herokuapp.com"
	format :json

	def self.for term
		get('')
	end

end