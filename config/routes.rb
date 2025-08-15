Rails.application.routes.draw do
  root to: "pages#home"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"

  # /search?query=thriller
  get "/search", to: "songs#search"

  # /songs/named/thriller
  get "/songs/named/:title", to: "songs#search_two"

  resources :songs do
    resources :reviews, only: [:new, :create]
  end

  # get "/songs", to: "songs#index"
  # get "/songs/:id", to: "songs#show"
  # get "/songs/new", to: "songs#new"
  # post "/songs", to: "songs#create"
  # get "/songs/:id/edit", to: "songs#edit"
  # patch "/songs/:id", to: "songs#update"
  # delete "/songs/:id", to: "songs#destroy"
end
