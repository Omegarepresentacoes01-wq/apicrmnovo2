class MakeOrganizacaoIdNullableInFinanceirosAndPosVendas < ActiveRecord::Migration[7.2]
  def change
    change_column_null :financeiros, :organizacao_id, true
    change_column_null :pos_vendas, :organizacao_id, true
  end
end
