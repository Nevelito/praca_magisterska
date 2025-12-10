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

ActiveRecord::Schema[8.0].define(version: 2025_12_09_143058) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "custom_reminders", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "event_google_id"
    t.integer "reminder_time_offset"
    t.boolean "send_sms"
    t.boolean "send_email"
    t.string "latest_sidekiq_jid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "event_summary"
    t.datetime "event_start_time"
    t.string "event_location"
    t.index ["user_id"], name: "index_custom_reminders_on_user_id"
  end

  create_table "google_channel_subscriptions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "channel_id"
    t.string "resource_id"
    t.string "calendar_id"
    t.datetime "expiration_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["channel_id"], name: "index_google_channel_subscriptions_on_channel_id", unique: true
    t.index ["resource_id"], name: "index_google_channel_subscriptions_on_resource_id", unique: true
    t.index ["user_id"], name: "index_google_channel_subscriptions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email"
    t.string "name"
    t.string "uid"
    t.text "google_access_token"
    t.text "google_refresh_token"
    t.datetime "token_expires_at"
    t.string "phone_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "default_reminder_time", default: 15, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["uid"], name: "index_users_on_uid", unique: true
  end

  add_foreign_key "custom_reminders", "users"
  add_foreign_key "google_channel_subscriptions", "users"
end
