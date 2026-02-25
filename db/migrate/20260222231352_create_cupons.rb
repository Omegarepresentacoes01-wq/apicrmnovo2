class CreateCupons < ActiveRecord::Migration[7.2]
  def change
    create_table :cupons do |t|
      t.string :code
      t.decimal :discount_amount
      t.decimal :discount_percentage
      t.date :valid_from
      t.date :valid_until
      t.integer :max_uses
      t.integer :used_count
      t.integer :status

      t.timestamps
    end
    add_index :cupons, :code, unique: true
  end
end
