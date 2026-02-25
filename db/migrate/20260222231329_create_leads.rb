class CreateLeads < ActiveRecord::Migration[7.2]
  def change
    create_table :leads do |t|
      t.references :organizacao, null: false, foreign_key: true
      t.string :name
      t.string :company
      t.string :cpf_cnpj
      t.string :phone
      t.string :whatsapp
      t.string :email
      t.string :address
      t.string :neighborhood
      t.string :city
      t.string :state
      t.string :zip_code
      t.decimal :latitude
      t.decimal :longitude
      t.integer :property_type
      t.integer :property_subtype
      t.integer :origin
      t.integer :business_type
      t.decimal :estimated_value
      t.decimal :monthly_value
      t.integer :temperature
      t.integer :status
      t.string :assigned_to
      t.boolean :has_current_system
      t.string :current_competitor
      t.boolean :had_invasion_attempt
      t.integer :urgency
      t.integer :risk_score
      t.decimal :closing_probability
      t.string :loss_reason
      t.text :loss_notes
      t.text :notes
      t.json :tags

      t.timestamps
    end
  end
end
