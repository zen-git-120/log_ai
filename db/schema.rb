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

ActiveRecord::Schema[8.1].define(version: 2026_12_09_152849) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "ais", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_ais_on_name", unique: true
  end

  create_table "purposes", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_purposes_on_name", unique: true
  end

  create_table "record_ais", force: :cascade do |t|
    t.bigint "record_id", null: false
    t.bigint "ai_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ai_id"], name: "index_record_ais_on_ai_id"
    t.index ["record_id", "ai_id"], name: "index_record_ais_on_record_id_and_ai_id", unique: true
  end

  create_table "record_purposes", force: :cascade do |t|
    t.bigint "record_id", null: false
    t.bigint "purpose_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["purpose_id"], name: "index_record_purposes_on_purpose_id"
    t.index ["record_id", "purpose_id"], name: "index_record_purposes_on_record_id_and_purpose_id", unique: true
  end

  create_table "records", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.date "used_on", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "used_on"], name: "index_records_on_user_id_and_used_on"
  end

  create_table "users", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "record_ais", "ais"
  add_foreign_key "record_ais", "records"
  add_foreign_key "record_purposes", "purposes"
  add_foreign_key "record_purposes", "records"
  add_foreign_key "records", "users"
end
