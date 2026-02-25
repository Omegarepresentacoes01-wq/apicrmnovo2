class CreatePosVendas < ActiveRecord::Migration[7.2]
  def change
    create_table :pos_vendas do |t|
      t.references :organizacao, null: false, foreign_key: true
      t.string :client_name
      t.string :title
      t.text :description
      t.integer :post_sale_type
      t.integer :status
      t.date :due_date
      t.date :completed_date
      t.integer :satisfaction_score
      t.text :notes

      t.timestamps
    end
  end
end
