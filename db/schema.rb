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

ActiveRecord::Schema[8.0].define(version: 2026_03_04_120000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "postgis"

  create_table "projects", force: :cascade do |t|
    t.string "name", null: false
    t.string "country"
    t.string "organization"
    t.string "status"
    t.text "description"
    t.string "methodology"
    t.geography "lonlat", limit: {:srid=>4326, :type=>"st_point", :geographic=>true}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "area_of_interest"
    t.decimal "area_size", precision: 10, scale: 3
    t.string "project_type"
    t.string "project_lead"
    t.string "stage"
    t.text "partners"
    t.string "climate_impact"
    t.string "community_impact"
    t.string "biodiversity_impact"
    t.string "organization_logo"
    t.index ["lonlat"], name: "index_projects_on_lonlat", using: :gist
  end
end
