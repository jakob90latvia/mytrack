
Rails.application.routes.draw do
  get "categories/index"
  get "categories/create"
  get "categories/destroy"
  get "timers/index"
  get "timers/start"
  get "timers/stop"
  get "timers/switch"
  root "timers#index"

  resources :categories, only: [:index, :create, :destroy]

  resources :timers, only: [:index] do
    collection do
      post :start
      post :stop
      post :switch
    end
  end
end
