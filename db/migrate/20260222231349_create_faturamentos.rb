class CreateFaturamentos < ActiveRecord::Migration[7.2]
  def change
    create_table :faturamentos do |t|
      t.references :organizacao, null: false, foreign_key: true
      t.string :organization_name
      t.date :billing_date
      t.integer :billing_type
      t.integer :plan
      t.decimal :amount
      t.decimal :discount
      t.decimal :final_amount
      t.string :coupon_code
      t.integer :status
      t.integer :payment_method
      t.date :period_start
      t.date :period_end

      t.timestamps
    end
  end
end
