Rails.application.routes.draw do
  get "homepage/index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  # get "/login", to: "sessions#new"
  # get "/auth/:provider/callback", to: "sessions#omniauth"
  get "/auth/failure", to: redirect("/")
  #
  get "/login", to: redirect("/auth/google_oauth2") # For login with Google
  delete "/logout", to: "sessions#destroy", as: :logout
  get "/auth/:provider/callback", to: "sessions#omniauth" # callback with Google user with tokens
  resources :users
  resources :events
  resources :custom_reminders


  root "homepage#index" # Main view with info about application

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
