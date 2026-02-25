class Cupom < ApplicationRecord
  enum :status, { ativo: 0, inativo: 1, expirado: 2 }

  validates :code, presence: true, uniqueness: true
end
