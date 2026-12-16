Rails.application.routes.draw do
  root "welcome#index"

  devise_for :users, path_prefix: "d"

  get "/dashboard", to: "dashboard#index", as: :user_root
  resources :dashboard, only: [:index]

  resources :users, only: [:index, :show]

  get "/books", to: redirect("/dashboard")
  resources :books do
    resources :comments, only: [:create, :destroy]
  end
end
