Rails.application.routes.draw do
  root 'pages#home'
  get 'about', to: 'pages#about'

  resources :articles do
    collection do    
      get :serendipity
    end
  end
  
  get 'signup', to: 'users#new' 
  resources :users, except: [:new]
end
