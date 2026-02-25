module Api
  module V1
    class AtividadesController < ApplicationController
      before_action :set_atividade, only: %i[show update destroy]

      # GET /api/v1/atividades?lead_id=X
      def index
        atividades = escopo_organizacao(Atividade).order(scheduled_date: :desc)
        atividades = atividades.where(lead_id: params[:lead_id]) if params[:lead_id].present?
        render json: { data: atividades }
      end

      # GET /api/v1/atividades/:id
      def show
        render json: { data: @atividade }
      end

      # POST /api/v1/atividades
      def create
        @atividade = Atividade.new(atividade_params)
        @atividade.organizacao = organizacao_atual unless usuario_atual.super_admin?
        if @atividade.save
          render json: { data: @atividade }, status: :created
        else
          render json: { errors: @atividade.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/atividades/:id
      def update
        if @atividade.update(atividade_params)
          render json: { data: @atividade }
        else
          render json: { errors: @atividade.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/atividades/:id
      def destroy
        @atividade.destroy!
        head :no_content
      end

      private

      def set_atividade
        @atividade = escopo_organizacao(Atividade).find(params[:id])
      end

      def atividade_params
        params.require(:atividade).permit(
          :lead_id, :organizacao_id, :activity_type, :title,
          :description, :scheduled_date, :completed, :completed_date
        )
      end
    end
  end
end
