class CreateAtividades < ActiveRecord::Migration[7.2]
  def change
    create_table :atividades do |t|
      t.references :lead, null: false, foreign_key: true
      t.references :organizacao, null: false, foreign_key: true
      t.integer :activity_type
      t.string :title
      t.text :description
      t.datetime :scheduled_date
      t.boolean :completed
      t.datetime :completed_date

      t.timestamps
    end
  end
end
