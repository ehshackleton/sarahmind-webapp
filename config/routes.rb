Rails.application.routes.draw do
  devise_for :users, skip: [ :registrations ], controllers: { sessions: "users/sessions" }

  get "quienes-somos", to: "public#about", as: :about
  get "tratamientos-acompanamiento", to: "public#treatments", as: :treatments
  get "intervenciones-especificas", to: "public#interventions", as: :interventions
  get "cursos", to: "public#courses", as: :courses
  get "noticias", to: "public#news", as: :news
  get "recursos-ayuda", to: "public#help_resources", as: :help_resources
  get "contacto", to: "public#contact", as: :contact
  post "contacto", to: "contact_messages#create"
  get "privacidad", to: "public#privacy", as: :privacy
  get "terminos", to: "public#terms", as: :terms
  get "sitemap.xml", to: "sitemap#show", as: :sitemap, defaults: { format: :xml }

  get "tips-ejercicios", to: redirect("/recursos-ayuda", status: 301)
  get "noticias-recursos", to: redirect("/noticias", status: 301)
  get "noticias-recursos/:slug", to: redirect("/noticias", status: 301)

  namespace :portal do
    resources :users, only: %i[index update]
    resources :audit_events, only: :index do
      collection do
        get :retention_guide
      end
    end
    resources :therapy_sessions
    resources :articles
    resources :editorial_pages
    resources :external_publications
    resources :help_resources
    resources :external_courses
    resources :contact_messages, only: %i[index show update]
    resources :patients do
      resources :clinical_notes, only: :create
      member do
        get "documents/:attachment_id/download", to: "patients#download_document", as: :download_document
      end
    end
    root to: "dashboard#show"
  end

  get "up" => "rails/health#show", as: :rails_health_check

  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  root "home#index"
end
