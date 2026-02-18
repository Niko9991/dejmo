

Rails.application.routes.draw do
  scope "(:locale)", locale: /en|sl/ do
   get "home/razlaga"
   root "home#index"
   resources :wplans
    resources :goals do
     member do
     post :add_to_wplan
     end

    resources :nalogas do
      member do
        patch :toggle_completed
      end
    end
   end
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
