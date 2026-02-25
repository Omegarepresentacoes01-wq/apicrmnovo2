class Organizacao < ApplicationRecord
  has_many :usuarios, dependent: :destroy
  has_many :leads, dependent: :destroy
  has_many :contratos, dependent: :destroy
  has_many :financeiros, dependent: :destroy
  has_many :pos_vendas, dependent: :destroy
  has_many :faturamentos, dependent: :destroy

  enum :status, { trial: 0, ativo: 1, suspenso: 2, cancelado: 3 }
  enum :plan, { basico: 0, profissional: 1, enterprise: 2 }

  validates :name, :owner_name, :owner_email, presence: true
  validates :owner_email, format: { with: URI::MailTo::EMAIL_REGEXP }
end
