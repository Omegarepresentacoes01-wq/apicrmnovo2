class Lead < ApplicationRecord
  belongs_to :organizacao
  has_many :atividades, dependent: :destroy
  has_many :contratos, dependent: :nullify

  enum :property_type, {
    residencial: 0, comercial: 1, industrial: 2,
    condominio: 3, rural: 4
  }

  enum :property_subtype, {
    casa: 0, loja: 1, galpao: 2, apartamento: 3,
    escritorio: 4, fabrica: 5, fazenda: 6, outro: 7
  }

  enum :origin, {
    trafego_pago: 0, indicacao: 1, inbound: 2, cold_call: 3,
    site: 4, redes_sociais: 5, evento: 6, parceiro: 7, outros: 8
  }

  enum :business_type, {
    monitoramento_comodato: 0, venda_equipamentos: 1,
    monitoramento_apenas: 2, projeto: 3
  }

  enum :temperature, { frio: 0, morno: 1, quente: 2 }

  enum :status, {
    novo: 0, contato_realizado: 1, qualificado: 2,
    proposta: 3, negociacao: 4, ganho: 5, perdido: 6
  }

  enum :urgency, { baixa: 0, media: 1, alta: 2 }

  validates :name, :phone, presence: true
end
