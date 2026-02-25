class Contrato < ApplicationRecord
  belongs_to :organizacao, optional: true
  belongs_to :lead, optional: true

  enum :contract_type, {
    monitoramento_comodato: 0, venda_equipamentos: 1,
    monitoramento_apenas: 2, projeto: 3
  }

  enum :status, { ativo: 0, expirado: 1, cancelado: 2, pendente_renovacao: 3 }

  enum :payment_method, {
    boleto: 0, cartao_credito: 1, pix: 2,
    transferencia: 3, debito: 4
  }

  validates :client_name, presence: true
end
