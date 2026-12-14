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

ActiveRecord::Schema[7.0].define(version: 2026_12_14_120000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_stat_statements"
  enable_extension "plpgsql"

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

  create_table "categories", force: :cascade do |t|
    t.string "name"
    t.integer "weight"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "client_menu_categories", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.integer "weight"
    t.integer "client_menu_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "client_menu_items", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "cost"
    t.string "quantity"
    t.integer "weight"
    t.integer "client_menu_category_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "client_menu_mailer_logs", force: :cascade do |t|
    t.integer "client_menu_id"
    t.string "email"
    t.datetime "sent_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "client_menu_selections", force: :cascade do |t|
    t.integer "client_menu_submission_id"
    t.integer "client_menu_item_id"
    t.text "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "client_menu_submissions", force: :cascade do |t|
    t.integer "client_menu_id"
    t.text "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "total"
    t.text "notes"
    t.text "staples_notes"
  end

  create_table "client_menus", force: :cascade do |t|
    t.integer "client_id"
    t.datetime "due_at", precision: nil
    t.text "message"
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "job_date", precision: nil
    t.boolean "show_pricing", default: false
    t.boolean "staples_enabled", default: false
    t.text "staples_notes"
    t.boolean "is_kat", default: false
    t.integer "user_id"
    t.string "title"
    t.string "allergies"
  end

  create_table "clients", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "email"
    t.integer "user_id"
  end

  create_table "contacts", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.text "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "neighborhood"
    t.string "event_date"
  end

  create_table "events", force: :cascade do |t|
    t.date "starts_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "job_applications", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.string "phone"
    t.string "position"
    t.text "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_allergen_swap_sections", force: :cascade do |t|
    t.string "heading"
    t.text "disclaimer"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_grocery_groups", force: :cascade do |t|
    t.bigint "grocery_list_section_id", null: false
    t.string "name"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["grocery_list_section_id"], name: "index_lemon_drop_grocery_groups_on_grocery_list_section_id"
  end

  create_table "lemon_drop_grocery_items", force: :cascade do |t|
    t.bigint "grocery_group_id", null: false
    t.text "text", null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["grocery_group_id"], name: "index_lemon_drop_grocery_items_on_grocery_group_id"
  end

  create_table "lemon_drop_grocery_list_sections", force: :cascade do |t|
    t.string "heading"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_hero_sections", force: :cascade do |t|
    t.text "heading"
    t.string "background_focus", default: "center", null: false
    t.string "text_color", default: "light", null: false
    t.string "min_height", default: "tall", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_imports", force: :cascade do |t|
    t.text "raw_json", null: false
    t.bigint "user_id", null: false
    t.bigint "issue_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["issue_id"], name: "index_lemon_drop_imports_on_issue_id"
    t.index ["user_id"], name: "index_lemon_drop_imports_on_user_id"
  end

  create_table "lemon_drop_ingredient_groups", force: :cascade do |t|
    t.bigint "recipe_id", null: false
    t.string "name"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id"], name: "index_lemon_drop_ingredient_groups_on_recipe_id"
  end

  create_table "lemon_drop_ingredients", force: :cascade do |t|
    t.bigint "ingredient_group_id", null: false
    t.text "text", null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ingredient_group_id"], name: "index_lemon_drop_ingredients_on_ingredient_group_id"
  end

  create_table "lemon_drop_intro_sections", force: :cascade do |t|
    t.string "heading"
    t.text "body_html"
    t.string "signoff"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_issues", force: :cascade do |t|
    t.string "title", null: false
    t.string "slug", null: false
    t.date "starts_on", null: false
    t.date "ends_on", null: false
    t.string "status", default: "draft", null: false
    t.datetime "published_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_lemon_drop_issues_on_slug", unique: true
  end

  create_table "lemon_drop_menu_overview_sections", force: :cascade do |t|
    t.string "heading"
    t.string "category_order", default: ["entree", "soup", "salad", "snack", "breakfast", "side", "dessert"], null: false, array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_outro_sections", force: :cascade do |t|
    t.string "heading"
    t.text "body_html"
    t.string "cta_label"
    t.string "cta_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_recipes", force: :cascade do |t|
    t.bigint "recipes_section_id", null: false
    t.integer "position", default: 0, null: false
    t.string "title", null: false
    t.string "slug", null: false
    t.string "kicker"
    t.string "category"
    t.string "menu_title"
    t.text "menu_blurb"
    t.integer "prep_minutes"
    t.integer "cook_minutes"
    t.string "time_note"
    t.string "total_label"
    t.integer "serves"
    t.text "tip"
    t.string "hero_focus", default: "center", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["recipes_section_id", "position"], name: "index_lemon_drop_recipes_on_recipes_section_id_and_position"
    t.index ["recipes_section_id"], name: "index_lemon_drop_recipes_on_recipes_section_id"
  end

  create_table "lemon_drop_recipes_sections", force: :cascade do |t|
    t.string "heading"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_sections", force: :cascade do |t|
    t.bigint "issue_id", null: false
    t.string "sectionable_type", null: false
    t.bigint "sectionable_id", null: false
    t.integer "position", default: 0, null: false
    t.string "theme", default: "cream", null: false
    t.string "anchor", null: false
    t.boolean "show_in_toc", default: false, null: false
    t.string "toc_label"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["issue_id", "anchor"], name: "index_lemon_drop_sections_on_issue_id_and_anchor", unique: true
    t.index ["issue_id", "position"], name: "index_lemon_drop_sections_on_issue_id_and_position"
    t.index ["issue_id"], name: "index_lemon_drop_sections_on_issue_id"
    t.index ["sectionable_type", "sectionable_id"], name: "index_lemon_drop_sections_on_sectionable"
  end

  create_table "lemon_drop_steps", force: :cascade do |t|
    t.bigint "recipe_id", null: false
    t.text "body", null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id"], name: "index_lemon_drop_steps_on_recipe_id"
  end

  create_table "lemon_drop_swap_groups", force: :cascade do |t|
    t.bigint "allergen_swap_section_id", null: false
    t.string "name"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["allergen_swap_section_id"], name: "index_lemon_drop_swap_groups_on_allergen_swap_section_id"
  end

  create_table "lemon_drop_swap_recipes", force: :cascade do |t|
    t.bigint "allergen_swap_section_id", null: false
    t.string "title", null: false
    t.string "yield_label"
    t.text "ingredients"
    t.text "steps"
    t.string "use_for"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["allergen_swap_section_id"], name: "index_lemon_drop_swap_recipes_on_allergen_swap_section_id"
  end

  create_table "lemon_drop_swaps", force: :cascade do |t|
    t.bigint "swap_group_id", null: false
    t.string "from_text", null: false
    t.string "to_text", null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["swap_group_id"], name: "index_lemon_drop_swaps_on_swap_group_id"
  end

  create_table "lemon_drop_table_of_contents_sections", force: :cascade do |t|
    t.string "heading"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lemon_drop_title_page_sections", force: :cascade do |t|
    t.string "heading"
    t.string "tagline"
    t.string "date_label"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "meals", force: :cascade do |t|
    t.string "name"
    t.text "instructions"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
  end

  create_table "menus", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "category"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "weight"
    t.integer "category_id"
  end

  create_table "pages", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "staple_categories", force: :cascade do |t|
    t.string "name"
    t.integer "staple_id"
    t.integer "client_menu_id"
    t.integer "weight", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "staple_selections", force: :cascade do |t|
    t.integer "staple_id"
    t.integer "client_menu_submission_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "staples", force: :cascade do |t|
    t.string "name"
    t.integer "staple_category_id"
    t.integer "weight"
    t.boolean "selected", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at", precision: nil
    t.datetime "remember_created_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "slug"
    t.string "role"
    t.string "name"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "waitlists", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.string "neighborhood"
    t.string "start_date"
    t.text "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "prep_service"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "lemon_drop_grocery_groups", "lemon_drop_grocery_list_sections", column: "grocery_list_section_id"
  add_foreign_key "lemon_drop_grocery_items", "lemon_drop_grocery_groups", column: "grocery_group_id"
  add_foreign_key "lemon_drop_imports", "lemon_drop_issues", column: "issue_id"
  add_foreign_key "lemon_drop_imports", "users"
  add_foreign_key "lemon_drop_ingredient_groups", "lemon_drop_recipes", column: "recipe_id"
  add_foreign_key "lemon_drop_ingredients", "lemon_drop_ingredient_groups", column: "ingredient_group_id"
  add_foreign_key "lemon_drop_recipes", "lemon_drop_recipes_sections", column: "recipes_section_id"
  add_foreign_key "lemon_drop_sections", "lemon_drop_issues", column: "issue_id"
  add_foreign_key "lemon_drop_steps", "lemon_drop_recipes", column: "recipe_id"
  add_foreign_key "lemon_drop_swap_groups", "lemon_drop_allergen_swap_sections", column: "allergen_swap_section_id"
  add_foreign_key "lemon_drop_swap_recipes", "lemon_drop_allergen_swap_sections", column: "allergen_swap_section_id"
  add_foreign_key "lemon_drop_swaps", "lemon_drop_swap_groups", column: "swap_group_id"
end
