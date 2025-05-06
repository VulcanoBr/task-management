Rails.application.routes.draw do

  namespace :api do
    namespace :v1 do
      resources :projects do
        resources :tasks
      end

      post "/users/auth" => "authentication#login", as: :login
      post "/users/sign_up" => "authentication#sign_up", as: :sign_up
    end
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

 # post "/users/auth" => "authentication#login", as: :login
 # post "/users/sign_up" => "authentication#sign_up", as: :sign_up

  # Defines the root path route ("/")
  # root "posts#index"
end
