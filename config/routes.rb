Rails.application.routes.draw do
  root "categories#index"

  resources :categories
  resources :equipment
  resources :maintenance_records
end