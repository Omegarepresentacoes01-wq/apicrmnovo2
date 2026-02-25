# Regras de inflexão para português
ActiveSupport::Inflector.inflections(:en) do |inflect|
  # Singular → Plural para modelos em português
  inflect.irregular "organizacao", "organizacoes"
  inflect.irregular "usuario",     "usuarios"
  inflect.irregular "atividade",   "atividades"
  inflect.irregular "contrato",    "contratos"
  inflect.irregular "financeiro",  "financeiros"
  inflect.irregular "pos_venda",   "pos_vendas"
  inflect.irregular "faturamento", "faturamentos"
  inflect.irregular "cupom",       "cupons"
end
