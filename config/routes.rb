Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  namespace :api do
    namespace :v1 do
      resources :projects
    end
  end

  get  'login',  to: 'sessions#new',     as: :login
  post 'login',  to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy', as: :logout
  get 'locale/:locale', to: 'application#set_locale', as: :set_locale

  get "up" => "rails/health#show", as: :rails_health_check
  root "dashboard#index"
  resources :projects
end
