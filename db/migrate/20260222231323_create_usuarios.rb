class CreateUsuarios < ActiveRecord::Migration[7.2]
  def change
    create_table :usuarios do |t|
      t.references :organizacao, null: false, foreign_key: true
      t.string :full_name
      t.string :email
      t.string :password_digest
      t.integer :role

      t.timestamps
    end
    add_index :usuarios, :email, unique: true
  end
end
