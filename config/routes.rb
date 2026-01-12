Rails.application.routes.draw do
  get 'health', to: 'health#index'
  get 'health/ready', to: 'health#ready'

  resources :users, only: [:index, :show, :create, :update, :destroy] do
    get 'posts', on: :member
  end

  resources :posts, only: [:index, :show, :create]
end
