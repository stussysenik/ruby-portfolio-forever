Rails.application.routes.draw do
  resources :posts, path: "blog"
  namespace :admin do
    resources :posts
  end
  root "posts#index"
  get "up" => "rails/health#show", as: :rails_health_check
end
