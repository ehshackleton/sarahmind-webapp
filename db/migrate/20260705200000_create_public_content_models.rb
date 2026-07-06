class CreatePublicContentModels < ActiveRecord::Migration[7.2]
  def change
    create_table :editorial_pages do |t|
      t.string :slug, null: false
      t.string :title, null: false
      t.text :lead
      t.jsonb :sections, null: false, default: []
      t.string :seo_title
      t.string :seo_description
      t.boolean :emergency_banner, null: false, default: false
      t.string :status, null: false, default: "draft"
      t.datetime :published_at
      t.datetime :reviewed_at
      t.references :reviewer, foreign_key: { to_table: :users }

      t.timestamps
    end
    add_index :editorial_pages, :slug, unique: true
    add_index :editorial_pages, :status

    create_table :external_publications do |t|
      t.string :title, null: false
      t.string :source_name, null: false
      t.string :source_url, null: false
      t.date :publication_date
      t.string :summary, null: false, limit: 280
      t.string :category
      t.string :status, null: false, default: "draft"
      t.datetime :published_at
      t.datetime :reviewed_at
      t.references :reviewer, foreign_key: { to_table: :users }

      t.timestamps
    end
    add_index :external_publications, :status

    create_table :help_resources do |t|
      t.string :name, null: false
      t.string :provider
      t.string :category, null: false
      t.string :description, null: false, limit: 320
      t.string :external_url, null: false
      t.string :country_or_scope, default: "Chile"
      t.string :emergency_level, null: false, default: "informativo"
      t.datetime :verified_at
      t.boolean :is_active, null: false, default: true

      t.timestamps
    end
    add_index :help_resources, :is_active

    create_table :external_courses do |t|
      t.string :title, null: false
      t.string :provider, null: false
      t.text :description, null: false
      t.string :cost_label
      t.string :external_url, null: false
      t.string :format
      t.string :audience
      t.text :disclaimer
      t.boolean :is_active, null: false, default: true
      t.datetime :reviewed_at

      t.timestamps
    end
    add_index :external_courses, :is_active

    create_table :contact_messages do |t|
      t.string :name, limit: 100
      t.string :email, null: false
      t.string :phone
      t.string :reason, null: false
      t.text :body, null: false
      t.boolean :privacy_consent, null: false, default: false
      t.string :status, null: false, default: "pending"

      t.timestamps
    end
    add_index :contact_messages, :status
    add_index :contact_messages, :created_at
  end
end
