Rails.application.routes.draw do
  namespace :api do
    post "auth/register", to: "auth#register"
    post "auth/login",    to: "auth#login"

    resources :save_slots
    get  "world_positions",     to: "world_positions#index"
    get  "world_positions/:id", to: "world_positions#show"
    put  "world_position",      to: "world_positions#update"

    resources :dungeon_instances, only: [ :index, :show, :create, :update ]

    get  "chat", to: "chat#index"
    post "chat", to: "chat#create"

    resources :trades, only: [ :index, :create, :update ]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
