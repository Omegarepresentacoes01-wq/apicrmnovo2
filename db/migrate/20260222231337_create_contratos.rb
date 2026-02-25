class CreateContratos < ActiveRecord::Migration[7.2]
  def change
    create_table :contratos do |t|
      t.references :organizacao, null: false, foreign_key: true
      t.references :lead, null: false, foreign_key: true
      t.string :client_name
      t.integer :contract_type
      t.integer :status
      t.date :start_date
      t.date :end_date
      t.integer :duration_months
      t.decimal :monthly_value
      t.decimal :installation_fee
      t.decimal :total_value
      t.integer :payment_method
      t.integer :sla_hours
      t.text :notes

      t.timestamps
    end
  end
end
