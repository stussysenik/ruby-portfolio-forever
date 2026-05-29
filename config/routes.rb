Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"

  get "/works", to: "works#index"
  get "/works/:slug", to: "works#show", as: :work
  get "/cv", to: "pages#cv"
  get "/process", to: "pages#workflow"
  get "/blog", to: "blog#index"
  get "/blog/:slug", to: "blog#show", as: :blog_post
  get "/terminal", to: "secondary#terminal"
  get "/academia", to: "secondary#academia"
  get "/likes", to: "secondary#likes"
  get "/gifts", to: "secondary#gifts"
  get "/admin", to: "admin#show"
end
