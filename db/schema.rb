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

ActiveRecord::Schema[7.2].define(version: 2026_02_23_195328) do
  create_table "atividades", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "lead_id", null: false
    t.bigint "organizacao_id", null: false
    t.integer "activity_type"
    t.string "title"
    t.text "description"
    t.datetime "scheduled_date"
    t.boolean "completed"
    t.datetime "completed_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lead_id"], name: "index_atividades_on_lead_id"
    t.index ["organizacao_id"], name: "index_atividades_on_organizacao_id"
  end

  create_table "contratos", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "organizacao_id"
    t.bigint "lead_id"
    t.string "client_name"
    t.integer "contract_type"
    t.integer "status"
    t.date "start_date"
    t.date "end_date"
    t.integer "duration_months"
    t.decimal "monthly_value", precision: 10
    t.decimal "installation_fee", precision: 10
    t.decimal "total_value", precision: 10
    t.integer "payment_method"
    t.integer "sla_hours"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lead_id"], name: "index_contratos_on_lead_id"
    t.index ["organizacao_id"], name: "index_contratos_on_organizacao_id"
  end

  create_table "cupons", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "code"
    t.decimal "discount_amount", precision: 10
    t.decimal "discount_percentage", precision: 10
    t.date "valid_from"
    t.date "valid_until"
    t.integer "max_uses"
    t.integer "used_count"
    t.integer "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_cupons_on_code", unique: true
  end

  create_table "faturamentos", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "organizacao_id", null: false
    t.string "organization_name"
    t.date "billing_date"
    t.integer "billing_type"
    t.integer "plan"
    t.decimal "amount", precision: 10
    t.decimal "discount", precision: 10
    t.decimal "final_amount", precision: 10
    t.string "coupon_code"
    t.integer "status"
    t.integer "payment_method"
    t.date "period_start"
    t.date "period_end"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organizacao_id"], name: "index_faturamentos_on_organizacao_id"
  end

  create_table "financeiros", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "organizacao_id"
    t.string "client_name"
    t.text "description"
    t.decimal "amount", precision: 10
    t.date "due_date"
    t.integer "status"
    t.integer "financial_type"
    t.integer "payment_method"
    t.date "payment_date"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organizacao_id"], name: "index_financeiros_on_organizacao_id"
  end

  create_table "leads", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "organizacao_id", null: false
    t.string "name"
    t.string "company"
    t.string "cpf_cnpj"
    t.string "phone"
    t.string "whatsapp"
    t.string "email"
    t.string "address"
    t.string "neighborhood"
    t.string "city"
    t.string "state"
    t.string "zip_code"
    t.decimal "latitude", precision: 10
    t.decimal "longitude", precision: 10
    t.integer "property_type"
    t.integer "property_subtype"
    t.integer "origin"
    t.integer "business_type"
    t.decimal "estimated_value", precision: 10
    t.decimal "monthly_value", precision: 10
    t.integer "temperature"
    t.integer "status"
    t.string "assigned_to"
    t.boolean "has_current_system"
    t.string "current_competitor"
    t.boolean "had_invasion_attempt"
    t.integer "urgency"
    t.integer "risk_score"
    t.decimal "closing_probability", precision: 10
    t.string "loss_reason"
    t.text "loss_notes"
    t.text "notes"
    t.json "tags"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organizacao_id"], name: "index_leads_on_organizacao_id"
  end

  create_table "organizacoes", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name"
    t.string "cnpj"
    t.string "owner_name"
    t.string "owner_email"
    t.string "phone"
    t.integer "status"
    t.integer "plan"
    t.integer "max_users"
    t.decimal "monthly_price", precision: 10
    t.datetime "subscription_starts_at"
    t.datetime "subscription_ends_at"
    t.datetime "trial_ends_at"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "pos_vendas", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "organizacao_id"
    t.string "client_name"
    t.string "title"
    t.text "description"
    t.integer "post_sale_type"
    t.integer "status"
    t.date "due_date"
    t.date "completed_date"
    t.integer "satisfaction_score"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organizacao_id"], name: "index_pos_vendas_on_organizacao_id"
  end

  create_table "usuarios", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "organizacao_id"
    t.string "full_name"
    t.string "email"
    t.string "password_digest"
    t.integer "role"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_usuarios_on_email", unique: true
    t.index ["organizacao_id"], name: "index_usuarios_on_organizacao_id"
  end

  add_foreign_key "atividades", "leads"
  add_foreign_key "atividades", "organizacoes"
  add_foreign_key "contratos", "leads"
  add_foreign_key "contratos", "organizacoes"
  add_foreign_key "faturamentos", "organizacoes"
  add_foreign_key "financeiros", "organizacoes"
  add_foreign_key "leads", "organizacoes"
  add_foreign_key "pos_vendas", "organizacoes"
  add_foreign_key "usuarios", "organizacoes"
end
