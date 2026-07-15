Rails.application.routes.draw do
  devise_for :users, path: "secure"
  get "up" => "rails/health#show", as: :rails_health_check

  get "/home", to: "pages#home"
  get "/about", to: "pages#about"


  namespace :api do
    namespace :v1 do
      post :auth, to: "auth#create"
      resources :entries
    end
  end

  resources :entries

  root "entries#index"

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
