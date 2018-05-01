Reviewer.destroy_all
Book.destroy_all

Book.create! [
  { name: "Eloquent Ruby", author: "Russ Olsen"},
  { name: "Beginning Ruby", author: "Peter Cooper"},
  { name: "Metaprogramming Ruby 2", author: "Paolo Perrotta"},
  { name: "Design Patterns in Ruby", author: "Russ Olsen"},
  { name: "The Ruby Programming Language", author: "David Flanagan"}
]

100.times { |index| Book.create! name: "Book#{index}", author: "Author#{index}" }

eloquent = Book.find_by name: "Eloquent Ruby"
eloquent.notes.create! [
	{ title: "Wow", note: "Great book to learn Ruby"},
	{ title: "Funny", note: "Does not put you to sleep"}
]

reviewers = Reviewer.create! [
	{name: "Joe", password: "joesucks"},
	{name: "Jim", password: "123abc"},
	{name: "Carmen", password: "carmen"}
]

Book.all.each do |book|
	book.reviewer = reviewers.sample
	book.save!
end
