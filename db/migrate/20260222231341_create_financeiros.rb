class CreateFinanceiros < ActiveRecord::Migration[7.2]
  def change
    create_table :financeiros do |t|
      t.references :organizacao, null: false, foreign_key: true
      t.string :client_name
      t.text :description
      t.decimal :amount
      t.date :due_date
      t.integer :status
      t.integer :financial_type
      t.integer :payment_method
      t.date :payment_date
      t.text :notes

      t.timestamps
    end
  end
end
