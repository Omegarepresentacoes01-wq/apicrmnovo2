module Api
  module V1
    class OrganizacoesController < ApplicationController
      before_action :set_organizacao, only: %i[show update destroy]

      # GET /api/v1/organizacoes
      def index
        organizacoes = usuario_atual.super_admin? ? Organizacao.all.order(created_at: :desc) : [ organizacao_atual ]
        render json: { data: organizacoes }
      end

      # GET /api/v1/organizacoes/:id
      def show
        render json: { data: @organizacao }
      end

      # POST /api/v1/organizacoes
      def create
        @organizacao = Organizacao.new(organizacao_params)
        if @organizacao.save
          render json: { data: @organizacao }, status: :created
        else
          render json: { errors: @organizacao.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/organizacoes/:id
      def update
        if @organizacao.update(organizacao_params)
          render json: { data: @organizacao }
        else
          render json: { errors: @organizacao.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/organizacoes/:id
      def destroy
        @organizacao.destroy!
        head :no_content
      end

      private

      def set_organizacao
        @organizacao = usuario_atual.super_admin? ? Organizacao.find(params[:id]) : organizacao_atual
      end

      def organizacao_params
        params.require(:organizacao).permit(
          :name, :cnpj, :owner_name, :owner_email, :phone,
          :status, :plan, :max_users, :monthly_price,
          :subscription_starts_at, :subscription_ends_at, :trial_ends_at, :notes
        )
      end
    end
  end
end
