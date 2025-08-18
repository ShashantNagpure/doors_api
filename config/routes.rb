Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Actions CRUD
  resources :actions, only: [ :index, :show, :create, :update, :destroy ]

  # Authenticated user endpoints (inferred from current_user)
  get "feed", to: "posts#feed"

  resources :posts, only: [ :index, :create, :show, :destroy ] do
    resource :like, only: [ :create, :destroy ]
  end

  resources :user_actions, only: [ :index ]
  post   "actions/:action_id",      to: "user_actions#add_action",    as: :add_action
  delete "actions/:user_action_id", to: "user_actions#remove_action", as: :remove_action

  resources :friends, only: [ :index ]
  post   "friends/:friend_id", to: "friendships#add_friend",    as: :add_friend
  delete "friends/:friend_id", to: "friendships#remove_friend", as: :remove_friend

  # Optional: Users index/show (admin/debug)
  get    "/users/me",                to: "users#show"
  patch  "/users/me",                to: "users#update"
  put    "/users/me",                to: "users#update"
  patch  "/users/me/profile_image", to: "users#update_profile_image"
  # root "posts#index"
end
