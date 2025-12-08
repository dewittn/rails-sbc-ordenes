Rails.application.routes.draw do
  resources :letters, only: [:index, :show]
  resources :types

  resources :businesses do
    resources :contacts, shallow: true
    resources :orders, shallow: true
  end

  resources :contacts do
    resources :orders
  end

  root 'businesses#index'
end
