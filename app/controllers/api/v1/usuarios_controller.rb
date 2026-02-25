module Api
  module V1
    class UsuariosController < ApplicationController
      skip_before_action :autenticar_usuario!, only: [:create]
      before_action :set_usuario, only: %i[show update destroy]

      # GET /api/v1/usuarios
      def index
        usuarios = usuario_atual.super_admin? ? Usuario.all.order(created_at: :desc) : Usuario.where(organizacao: organizacao_atual).order(created_at: :desc)
        render json: { data: usuarios.as_json(except: :password_digest) }
      end

      # GET /api/v1/usuarios/:id
      def show
        render json: { data: @usuario.as_json(except: :password_digest) }
      end

      # POST /api/v1/usuarios  (cadastro)
      def create
        @usuario = Usuario.new(usuario_params)
        @usuario.email = @usuario.email&.downcase&.strip
        if @usuario.save
          token = JwtService.encode(usuario_id: @usuario.id)
          render json: {
            token: token,
            data: @usuario.as_json(except: :password_digest)
          }, status: :created
        else
          render json: { errors: @usuario.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/usuarios/:id
      def update
        if @usuario.update(usuario_params)
          render json: { data: @usuario.as_json(except: :password_digest) }
        else
          render json: { errors: @usuario.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/usuarios/:id
      def destroy
        @usuario.destroy!
        head :no_content
      end

      private

      def set_usuario
        @usuario = Usuario.find(params[:id])
      end

      def usuario_params
        params.require(:usuario).permit(:full_name, :email, :password, :password_confirmation, :role, :organizacao_id)
      end
    end
  end
end
