ActiveRecord::Schema.define(version: 2019_01_22_143624) do

  create_table "lists", id: :integer, force: :cascade do |t|
    t.text "title"
    t.integer "plan_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "color_tag", default: 0
    t.integer "user_id", null: false
  end

  create_table "plans", id: :integer, force: :cascade do |t|
    t.text "title"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "color_tag", default: 0
    t.string "ident", null: false
    t.integer "user_id", null: false
  end

  create_table "sorts", force: :cascade do |t|
    t.integer "sortable_id", null: false
    t.string "sortable_type", null: false
    t.text "sort", null: false
  end

  create_table "tasks", id: :integer, force: :cascade do |t|
    t.text "title"
    t.text "description"
    t.integer "status", default: 1
    t.integer "list_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "plan_id"
    t.integer "user_id", null: false
  end

  create_table "users", id: :integer, force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "ident", null: false
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string "unconfirmed_email"
    t.index ["confirmation_token"], name: "index_users_on_confirmation_token", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

end
