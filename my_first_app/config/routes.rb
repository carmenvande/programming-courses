Rails.application.routes.draw do
  get 'assignment/recipe'

  get 'courses/index' 

  # get 'greeter/hello'

  get 'greeter/hello' => "greeter#hello"
  get 'greeter/hiya' => "greeter#hello"
  get 'greeter/goodbye'

  root 'assignment#recipe'
  # root 'courses#index'
  # You can have the root of your site routed with "root"

  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
