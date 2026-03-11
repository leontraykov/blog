Rails.application.routes.draw do
  scope "(:locale)", locale: /#{I18n.available_locales.join('|')}/ do
    get "/sitemap.xml.gz", to: "sitemaps#show"

    root "articles#index"

    get "privacy-policy", to: "articles#privacy_policy"
    get "up" => "rails/health#show", as: :rails_health_check

    get "/blog", to: "articles#index", as: :blog
    get "/blog/:slug", to: "articles#show", as: :article

    namespace :admin do
      get "/", to: "dashboard#index"

      resource :session, only: [ :new, :create, :destroy ]

      resources :articles do
        member do
          delete :remove_image
          patch :reorder_images
        end
      end
    end
  end
end
