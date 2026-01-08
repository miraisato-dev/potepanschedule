Rails.application.routes.draw do
  get "home/hello"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html


  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/") これがあるとhttp://localhost:3000=予定ページとなる
  root "schedules#index"

  # これはルートを決めただけコントローラは自動では作られない
  # ターミナルでrails g controller Schedules index new create show edit update destroy
  # をするとapp/views/schedules/たくさんが生成される
  #   ルーティングは「URL → controller#action を結びつけるだけ」
  # ファイルは自動では作られない
  resources :schedules
end
