class CreateOrganizacoes < ActiveRecord::Migration[7.2]
  def change
    create_table :organizacoes do |t|
      t.string :name
      t.string :cnpj
      t.string :owner_name
      t.string :owner_email
      t.string :phone
      t.integer :status
      t.integer :plan
      t.integer :max_users
      t.decimal :monthly_price
      t.datetime :subscription_starts_at
      t.datetime :subscription_ends_at
      t.datetime :trial_ends_at
      t.text :notes

      t.timestamps
    end
  end
end
