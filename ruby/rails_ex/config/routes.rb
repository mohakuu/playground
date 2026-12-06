Rails.application.routes.draw do
  root 'questions#index'
  get 'users', to: 'users#index'

  get 'answers/edit'

  resources :questions do
    resources :answers, only: %i[create edit update destroy]
  end
end
