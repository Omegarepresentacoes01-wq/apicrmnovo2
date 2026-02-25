module Api
  module V1
    class ContratosController < ApplicationController
      before_action :set_contrato, only: %i[show update destroy]

      # GET /api/v1/contratos
      def index
        contratos = escopo_organizacao(Contrato).order(created_at: :desc)
        contratos = contratos.where(status: params[:status]) if params[:status].present?
        contratos = contratos.where("client_name LIKE ?", "%#{params[:q]}%") if params[:q].present?
        render json: { data: contratos }
      end

      # GET /api/v1/contratos/:id
      def show
        render json: { data: @contrato }
      end

      # POST /api/v1/contratos
      def create
        @contrato = Contrato.new(contrato_params)
        @contrato.organizacao = organizacao_atual unless usuario_atual.super_admin?
        if @contrato.save
          render json: { data: @contrato }, status: :created
        else
          render json: { errors: @contrato.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/contratos/:id
      def update
        if @contrato.update(contrato_params)
          render json: { data: @contrato }
        else
          render json: { errors: @contrato.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/contratos/:id
      def destroy
        @contrato.destroy!
        head :no_content
      end

      private

      def set_contrato
        @contrato = escopo_organizacao(Contrato).find(params[:id])
      end

      def contrato_params
        params.require(:contrato).permit(
          :organizacao_id, :lead_id, :client_name, :contract_type, :status,
          :start_date, :end_date, :duration_months,
          :monthly_value, :installation_fee, :total_value,
          :payment_method, :sla_hours, :notes
        )
      end
    end
  end
end
