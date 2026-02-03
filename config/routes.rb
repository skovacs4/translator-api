Rails.application.routes.draw do
  resources :glossaries, only: [:create, :index, :show] do
    resources :terms, only: [:create]
  end

  resources :translations, only: [:create, :show]
end
