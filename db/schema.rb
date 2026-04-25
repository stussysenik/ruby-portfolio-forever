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

ActiveRecord::Schema[8.1].define(version: 2026_04_23_230518) do
  create_table "cv_entries", force: :cascade do |t|
    t.string "collaborators"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "end_date"
    t.string "entry_type"
    t.text "highlights"
    t.string "location"
    t.string "organization"
    t.integer "sort_order"
    t.string "start_date"
    t.string "title"
    t.string "tools"
    t.datetime "updated_at", null: false
    t.string "url"
  end

  create_table "posts", force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.boolean "published", default: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
  end

  create_table "profiles", force: :cascade do |t|
    t.boolean "available"
    t.datetime "created_at", null: false
    t.string "edition"
    t.string "email"
    t.string "location"
    t.text "long_bio"
    t.string "name"
    t.text "short_bio"
    t.string "tagline"
    t.datetime "updated_at", null: false
  end

  create_table "skills", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.string "icon"
    t.string "name"
    t.float "proficiency"
    t.datetime "updated_at", null: false
    t.integer "years_used"
  end

  create_table "works", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "featured"
    t.string "link"
    t.integer "month"
    t.boolean "published"
    t.string "title"
    t.string "tools"
    t.datetime "updated_at", null: false
    t.integer "year"
  end
end
