class Financeiro < ApplicationRecord
  belongs_to :organizacao, optional: true

  enum :status, { pendente: 0, pago: 1, vencido: 2, cancelado: 3 }

  enum :financial_type, {
    mensalidade: 0, instalacao: 1, venda_equipamento: 2,
    multa_cancelamento: 3, outros: 4
  }

  enum :payment_method, {
    boleto: 0, cartao_credito: 1, pix: 2, transferencia: 3
  }

  validates :client_name, :amount, :due_date, presence: true
end
