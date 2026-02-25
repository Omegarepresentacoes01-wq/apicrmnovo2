class PosVenda < ApplicationRecord
  belongs_to :organizacao, optional: true

  enum :post_sale_type, {
    onboarding: 0, suporte: 1, pesquisa_satisfacao: 2,
    renovacao: 3, upsell: 4, manutencao: 5
  }

  enum :status, { pendente: 0, em_andamento: 1, concluido: 2, cancelado: 3 }

  validates :client_name, :title, presence: true
end
