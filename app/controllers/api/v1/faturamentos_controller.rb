module Api
  module V1
    class FaturamentosController < ApplicationController
      before_action :super_admin!
      before_action :set_faturamento, only: %i[show update destroy]

      # GET /api/v1/faturamentos
      def index
        faturamentos = Faturamento.includes(:organizacao).order(billing_date: :desc)
        faturamentos = faturamentos.where(organizacao_id: params[:organizacao_id]) if params[:organizacao_id].present?
        render json: { data: faturamentos }
      end

      # GET /api/v1/faturamentos/:id
      def show
        render json: { data: @faturamento }
      end

      # POST /api/v1/faturamentos
      def create
        @faturamento = Faturamento.new(faturamento_params)
        if @faturamento.save
          render json: { data: @faturamento }, status: :created
        else
          render json: { errors: @faturamento.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/faturamentos/:id
      def update
        if @faturamento.update(faturamento_params)
          render json: { data: @faturamento }
        else
          render json: { errors: @faturamento.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/faturamentos/:id
      def destroy
        @faturamento.destroy!
        head :no_content
      end

      private

      def set_faturamento
        @faturamento = Faturamento.find(params[:id])
      end

      def faturamento_params
        params.require(:faturamento).permit(
          :organizacao_id, :organization_name, :billing_date, :billing_type,
          :plan, :amount, :discount, :final_amount, :coupon_code,
          :status, :payment_method, :period_start, :period_end
        )
      end
    end
  end
end
