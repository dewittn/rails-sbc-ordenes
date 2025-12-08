# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20110307192259) do

  create_table "businesses", force: :cascade do |t|
    t.string   "name",       limit: 255
    t.string   "address",    limit: 255
    t.datetime "created_at",             null: false
    t.datetime "updated_at",             null: false
  end

  add_index "businesses", ["name"], name: "index_businesses_on_name", unique: true, using: :btree

  create_table "contacts", force: :cascade do |t|
    t.string   "name",        limit: 255
    t.string   "tel",         limit: 255
    t.integer  "business_id", limit: 4
    t.datetime "created_at",              null: false
    t.datetime "updated_at",              null: false
  end

  add_index "contacts", ["business_id"], name: "index_contacts_on_business_id", using: :btree

  create_table "orders", force: :cascade do |t|
    t.integer  "number",              limit: 4
    t.boolean  "urgent",                          default: false
    t.datetime "entered"
    t.datetime "due"
    t.integer  "type_id",             limit: 4
    t.string   "notes",               limit: 255
    t.integer  "contact_id",          limit: 4
    t.datetime "created_at",                                      null: false
    t.datetime "updated_at",                                      null: false
    t.string   "image_file_name",     limit: 255
    t.string   "image_content_type",  limit: 255
    t.integer  "image_file_size",     limit: 4
    t.datetime "image_updated_at"
    t.string   "design_file_name",    limit: 255
    t.string   "design_content_type", limit: 255
    t.integer  "design_file_size",    limit: 4
    t.datetime "design_updated_at"
  end

  add_index "orders", ["contact_id"], name: "index_orders_on_contact_id", using: :btree
  add_index "orders", ["type_id"], name: "index_orders_on_type_id", using: :btree

  create_table "types", force: :cascade do |t|
    t.string   "name",       limit: 255
    t.datetime "created_at",             null: false
    t.datetime "updated_at",             null: false
  end

  add_foreign_key "contacts", "businesses"
  add_foreign_key "orders", "contacts"
end
