Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # Autenticação
      namespace :auth do
        post   "login",  to: "sessoes#create"
        delete "logout", to: "sessoes#destroy"
        get    "me",     to: "sessoes#me"
      end

      # Recursos RESTful
      resources :organizacoes
      resources :usuarios
      resources :leads
      resources :atividades
      resources :contratos
      resources :financeiros
      resources :pos_vendas
      resources :faturamentos
      resources :cupons
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
