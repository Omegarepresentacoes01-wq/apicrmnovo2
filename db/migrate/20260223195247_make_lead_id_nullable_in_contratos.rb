class MakeLeadIdNullableInContratos < ActiveRecord::Migration[7.2]
  def change
    change_column_null :contratos, :lead_id, true
    change_column_null :contratos, :organizacao_id, true
  end
end
