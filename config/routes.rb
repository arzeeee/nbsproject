Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  namespace :api do
    namespace :v1 do
      resources :projects
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
  root "dashboard#index"
  resources :projects
end
