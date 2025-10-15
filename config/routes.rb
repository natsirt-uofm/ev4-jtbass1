# frozen_string_literal: true

Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get 'up' => 'rails/health#show', as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  root to: redirect('video_games')

  get 'video_games', to: 'video_games#index', as: 'video_games'
  get 'video_games/new', to: 'video_games#new', as: 'new_video_game'
  post 'video_games', to: 'video_games#create'
  delete 'video_games/:id', to: 'video_games#destroy', as: 'video_game'
end
