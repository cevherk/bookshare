Rails.application.routes.draw do
  
  resources :dashboard

  get '/books', to: redirect('/dashboard/')

  get '/dashboard/' => "dashboard#index", :as => :user_root

  match '/users',   to: 'users#index',   via: 'get'
  match '/users/:id',     to: 'users#show',       via: 'get'
  
  devise_for :users, :path_prefix => 'd'
  resources :users, :only =>[:show]

  resources :books do
    resources :comments
  end
  
  root 'welcome#index'
end