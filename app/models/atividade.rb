class Atividade < ApplicationRecord
  belongs_to :lead
  belongs_to :organizacao

  enum :activity_type, {
    ligacao: 0, whatsapp: 1, email: 2, visita: 3,
    reuniao: 4, proposta: 5, visita_tecnica: 6, nota: 7, follow_up: 8
  }

  validates :title, presence: true
end
