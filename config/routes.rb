Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  resources :users, only: [ :create ]

  resources :users, only: [ :index, :show ] do
    resources :actions, only: [ :index ], controller: "user_actions"
  end

  resources :actions, only: [ :index, :show ] do
    resources :users, only: [ :index ], controller: "user_actions"
  end

  post "/users/:user_id/actions/:action_id", to: "user_actions#add_action"
  delete "/users/:user_id/actions/:user_action_id", to: "user_actions#remove_action"

  resources :users, only: [ :index, :show ] do
    resources :friends, only: [ :index ], controller: "friendships"
  end

  post "/users/:user_id/friends/:friend_id", to: "friendships#add_friend"
  delete "/users/:user_id/friends/:friend_id", to: "friendships#remove_friend"

  resources :actions, only: [ :index, :show, :create, :update, :destroy ]

  resources :users do
    get "feed", to: "posts#feed"
  end

  # Defines the root path route ("/")
  # root "posts#index"
end
