module Api
  module V1
    module Auth
      class SessoesController < ApplicationController
        skip_before_action :autenticar_usuario!, only: [:create]

        # POST /api/v1/auth/login
        def create
          usuario = Usuario.find_by(email: params[:email]&.downcase&.strip)

          if usuario&.authenticate(params[:password])
            token = JwtService.encode(usuario_id: usuario.id)
            render json: {
              token: token,
              usuario: serializar_usuario(usuario)
            }, status: :ok
          else
            render json: { error: "E-mail ou senha inválidos" }, status: :unauthorized
          end
        end

        # GET /api/v1/auth/me
        def me
          render json: { usuario: serializar_usuario(usuario_atual) }
        end

        # DELETE /api/v1/auth/logout
        def destroy
          render json: { message: "Logout realizado com sucesso" }
        end

        private

        def serializar_usuario(u)
          {
            id: u.id,
            full_name: u.full_name,
            email: u.email,
            role: u.role,
            organizacao_id: u.organizacao_id,
            organizacao: u.organizacao ? { id: u.organizacao.id, name: u.organizacao.name } : nil
          }
        end
      end
    end
  end
end
