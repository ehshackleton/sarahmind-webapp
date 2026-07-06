# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2026_07_05_200000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "name", null: false
    t.text "body"
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "articles", force: :cascade do |t|
    t.string "title", null: false
    t.string "slug", null: false
    t.text "excerpt", null: false
    t.text "body", null: false
    t.string "status", default: "draft", null: false
    t.datetime "published_at"
    t.bigint "author_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_articles_on_author_id"
    t.index ["published_at"], name: "index_articles_on_published_at"
    t.index ["slug"], name: "index_articles_on_slug", unique: true
    t.index ["status"], name: "index_articles_on_status"
  end

  create_table "audit_events", force: :cascade do |t|
    t.bigint "actor_id"
    t.string "action", null: false
    t.string "auditable_type"
    t.bigint "auditable_id"
    t.jsonb "metadata", default: {}, null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["action"], name: "index_audit_events_on_action"
    t.index ["actor_id"], name: "index_audit_events_on_actor_id"
    t.index ["auditable_type", "auditable_id"], name: "index_audit_events_on_auditable"
    t.index ["created_at"], name: "index_audit_events_on_created_at"
  end

  create_table "clinical_notes", force: :cascade do |t|
    t.bigint "patient_id", null: false
    t.bigint "professional_id", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["patient_id"], name: "index_clinical_notes_on_patient_id"
    t.index ["professional_id"], name: "index_clinical_notes_on_professional_id"
  end

  create_table "contact_messages", force: :cascade do |t|
    t.string "name", limit: 100
    t.string "email", null: false
    t.string "phone"
    t.string "reason", null: false
    t.text "body", null: false
    t.boolean "privacy_consent", default: false, null: false
    t.string "status", default: "pending", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_contact_messages_on_created_at"
    t.index ["status"], name: "index_contact_messages_on_status"
  end

  create_table "editorial_pages", force: :cascade do |t|
    t.string "slug", null: false
    t.string "title", null: false
    t.text "lead"
    t.jsonb "sections", default: [], null: false
    t.string "seo_title"
    t.string "seo_description"
    t.boolean "emergency_banner", default: false, null: false
    t.string "status", default: "draft", null: false
    t.datetime "published_at"
    t.datetime "reviewed_at"
    t.bigint "reviewer_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reviewer_id"], name: "index_editorial_pages_on_reviewer_id"
    t.index ["slug"], name: "index_editorial_pages_on_slug", unique: true
    t.index ["status"], name: "index_editorial_pages_on_status"
  end

  create_table "external_courses", force: :cascade do |t|
    t.string "title", null: false
    t.string "provider", null: false
    t.text "description", null: false
    t.string "cost_label"
    t.string "external_url", null: false
    t.string "format"
    t.string "audience"
    t.text "disclaimer"
    t.boolean "is_active", default: true, null: false
    t.datetime "reviewed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["is_active"], name: "index_external_courses_on_is_active"
  end

  create_table "external_publications", force: :cascade do |t|
    t.string "title", null: false
    t.string "source_name", null: false
    t.string "source_url", null: false
    t.date "publication_date"
    t.string "summary", limit: 280, null: false
    t.string "category"
    t.string "status", default: "draft", null: false
    t.datetime "published_at"
    t.datetime "reviewed_at"
    t.bigint "reviewer_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reviewer_id"], name: "index_external_publications_on_reviewer_id"
    t.index ["status"], name: "index_external_publications_on_status"
  end

  create_table "help_resources", force: :cascade do |t|
    t.string "name", null: false
    t.string "provider"
    t.string "category", null: false
    t.string "description", limit: 320, null: false
    t.string "external_url", null: false
    t.string "country_or_scope", default: "Chile"
    t.string "emergency_level", default: "informativo", null: false
    t.datetime "verified_at"
    t.boolean "is_active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["is_active"], name: "index_help_resources_on_is_active"
  end

  create_table "patients", force: :cascade do |t|
    t.string "full_name", null: false
    t.string "email"
    t.string "phone"
    t.string "status", default: "active", null: false
    t.text "summary"
    t.text "sensitive_notes"
    t.bigint "professional_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["professional_id"], name: "index_patients_on_professional_id"
    t.index ["status"], name: "index_patients_on_status"
  end

  create_table "therapy_sessions", force: :cascade do |t|
    t.bigint "patient_id", null: false
    t.bigint "professional_id", null: false
    t.datetime "starts_at", null: false
    t.datetime "ends_at", null: false
    t.string "status", default: "scheduled", null: false
    t.text "notes"
    t.string "google_calendar_event_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["patient_id"], name: "index_therapy_sessions_on_patient_id"
    t.index ["professional_id"], name: "index_therapy_sessions_on_professional_id"
    t.index ["starts_at"], name: "index_therapy_sessions_on_starts_at"
    t.index ["status"], name: "index_therapy_sessions_on_status"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "role", default: "patient", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role"], name: "index_users_on_role"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "articles", "users", column: "author_id"
  add_foreign_key "audit_events", "users", column: "actor_id"
  add_foreign_key "clinical_notes", "patients"
  add_foreign_key "clinical_notes", "users", column: "professional_id"
  add_foreign_key "editorial_pages", "users", column: "reviewer_id"
  add_foreign_key "external_publications", "users", column: "reviewer_id"
  add_foreign_key "patients", "users", column: "professional_id"
  add_foreign_key "therapy_sessions", "patients"
  add_foreign_key "therapy_sessions", "users", column: "professional_id"
end
