class Faturamento < ApplicationRecord
  belongs_to :organizacao

  enum :billing_type, {
    assinatura: 0, upgrade: 1, downgrade: 2,
    renovacao: 3, conversao_trial: 4
  }

  enum :plan, { basico: 0, profissional: 1, enterprise: 2 }

  enum :status, { pago: 0, pendente: 1, falhou: 2, reembolsado: 3 }

  enum :payment_method, {
    boleto: 0, cartao_credito: 1, pix: 2, transferencia: 3
  }

  validates :billing_date, presence: true
end
