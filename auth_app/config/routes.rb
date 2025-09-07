Rails.application.routes.draw do
  # Devise routes (for JWT configuration)
  devise_for :users, controllers: {
    sessions: 'api/v1/auth/sessions',
    registrations: 'api/v1/auth/registrations'
  }, skip: [:sessions, :registrations]

  # API routes with devise_scope
  devise_scope :user do
    namespace :api do
      namespace :v1 do
        # Authentication routes
        post '/login', to: 'auth/sessions#create'
        delete '/logout', to: 'auth/sessions#destroy'
        post '/signup', to: 'auth/registrations#create'
        
        # User management routes (admin only)
        resources :users, only: [:index, :show, :update, :destroy]
      end
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
