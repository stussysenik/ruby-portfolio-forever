Rails.application.routes.draw do
  resources :posts, path: "blog"
  resources :works, only: [ :index, :show ]
  get "cv", to: "cv#index"
  get "process", to: "process#index"
  get "hire", to: "hire#index"

  namespace :admin do
    root to: "dashboard#index"
    resources :posts
    resources :works
    resources :cv_entries
    resources :skills
    resource :profile, only: [ :show, :edit, :update ]
  end

  root "home#index"
  get "up" => "rails/health#show", as: :rails_health_check
end
