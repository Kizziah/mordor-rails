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

ActiveRecord::Schema[8.0].define(version: 2026_04_20_023733) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "chat_messages", force: :cascade do |t|
    t.bigint "chat_room_id", null: false
    t.bigint "user_id", null: false
    t.string "username"
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_room_id"], name: "index_chat_messages_on_chat_room_id"
    t.index ["user_id"], name: "index_chat_messages_on_user_id"
  end

  create_table "chat_rooms", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_chat_rooms_on_name", unique: true
  end

  create_table "dungeon_instances", force: :cascade do |t|
    t.string "world"
    t.integer "entrance_x"
    t.integer "entrance_y"
    t.string "status"
    t.jsonb "floor_states"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "dungeon_participants", force: :cascade do |t|
    t.bigint "dungeon_instance_id", null: false
    t.bigint "user_id", null: false
    t.integer "floor"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["dungeon_instance_id"], name: "index_dungeon_participants_on_dungeon_instance_id"
    t.index ["user_id"], name: "index_dungeon_participants_on_user_id"
  end

  create_table "player_world_positions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "world"
    t.integer "x"
    t.integer "y"
    t.string "guild_name"
    t.boolean "is_online"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_player_world_positions_on_user_id"
  end

  create_table "save_slots", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.integer "slot", default: 0, null: false
    t.string "name", default: "Auto Save"
    t.jsonb "guild_state", default: {}
    t.jsonb "dungeon_state"
    t.jsonb "overworld_state"
    t.string "version", default: "1.0.0"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "slot"], name: "index_save_slots_on_user_id_and_slot", unique: true
    t.index ["user_id"], name: "index_save_slots_on_user_id"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "tier"
    t.string "status"
    t.string "stripe_customer_id"
    t.string "stripe_subscription_id"
    t.datetime "current_period_end"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_subscriptions_on_user_id"
  end

  create_table "trade_offers", force: :cascade do |t|
    t.bigint "sender_id", null: false
    t.bigint "receiver_id", null: false
    t.integer "sender_gold"
    t.integer "receiver_gold"
    t.jsonb "sender_items"
    t.jsonb "receiver_items"
    t.string "status"
    t.string "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["receiver_id"], name: "index_trade_offers_on_receiver_id"
    t.index ["sender_id"], name: "index_trade_offers_on_sender_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "username"
    t.string "email"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "chat_messages", "chat_rooms"
  add_foreign_key "chat_messages", "users"
  add_foreign_key "dungeon_participants", "dungeon_instances"
  add_foreign_key "dungeon_participants", "users"
  add_foreign_key "player_world_positions", "users"
  add_foreign_key "save_slots", "users"
  add_foreign_key "subscriptions", "users"
  add_foreign_key "trade_offers", "users", column: "receiver_id"
  add_foreign_key "trade_offers", "users", column: "sender_id"
end
