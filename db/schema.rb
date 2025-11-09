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

ActiveRecord::Schema[8.0].define(version: 2025_11_09_051937) do
  create_table "goals", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "nalogas_count", default: 0
    t.integer "status", default: 0
  end

  create_table "nalogas", force: :cascade do |t|
    t.integer "week"
    t.string "description"
    t.text "comment"
    t.integer "goal_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "completed", default: false, null: false
    t.index ["goal_id"], name: "index_nalogas_on_goal_id"
  end

  create_table "wplans", force: :cascade do |t|
    t.integer "year", null: false
    t.integer "week_number", null: false
    t.integer "goal_one_id"
    t.integer "goal_two_id"
    t.integer "goal_three_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["goal_one_id"], name: "index_wplans_on_goal_one_id"
    t.index ["goal_three_id"], name: "index_wplans_on_goal_three_id"
    t.index ["goal_two_id"], name: "index_wplans_on_goal_two_id"
  end

  add_foreign_key "nalogas", "goals"
  add_foreign_key "wplans", "goals", column: "goal_one_id"
  add_foreign_key "wplans", "goals", column: "goal_three_id"
  add_foreign_key "wplans", "goals", column: "goal_two_id"
end
