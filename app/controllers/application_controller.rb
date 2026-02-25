class ApplicationController < ActionController::API
  before_action :autenticar_usuario!

  private

  def autenticar_usuario!
    token = extrair_token
    payload = JwtService.decode(token)

    if payload
      @usuario_atual = Usuario.find_by(id: payload[:usuario_id])
    end

    render json: { error: "Não autorizado" }, status: :unauthorized unless @usuario_atual
  end

  def usuario_atual
    @usuario_atual
  end

  def extrair_token
    header = request.headers["Authorization"]
    header&.split(" ")&.last
  end

  def super_admin!
    render json: { error: "Acesso negado" }, status: :forbidden unless usuario_atual&.super_admin?
  end

  def organizacao_atual
    usuario_atual&.organizacao
  end

  def escopo_organizacao(model)
    if usuario_atual.super_admin?
      model.all
    else
      model.where(organizacao: organizacao_atual)
    end
  end
end
