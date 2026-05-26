Rails.application.routes.draw do
  devise_for :users
  root to: "pages#index"

  get "up" => "rails/health#show", as: :rails_health_check

  resources :users, only: [:create]
  resources :profiles, only: [:new, :show, :update]
  resources :pages, only: [:index, :new, :create, :show, :destroy] do  # ← ajout new, show, destroy
    resources :messages, only: [:create]
  end
  resources :trainings, only: [:index, :show, :update]
end
