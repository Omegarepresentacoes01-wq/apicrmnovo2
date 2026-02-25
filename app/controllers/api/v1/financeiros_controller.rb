module Api
  module V1
    class FinanceirosController < ApplicationController
      before_action :set_financeiro, only: %i[show update destroy]

      # GET /api/v1/financeiros
      def index
        financeiros = escopo_organizacao(Financeiro).order(due_date: :desc)
        financeiros = financeiros.where(status: params[:status]) if params[:status].present?
        financeiros = financeiros.where("client_name LIKE ?", "%#{params[:q]}%") if params[:q].present?
        render json: { data: financeiros }
      end

      # GET /api/v1/financeiros/:id
      def show
        render json: { data: @financeiro }
      end

      # POST /api/v1/financeiros
      def create
        @financeiro = Financeiro.new(financeiro_params)
        @financeiro.organizacao = organizacao_atual unless usuario_atual.super_admin?
        if @financeiro.save
          render json: { data: @financeiro }, status: :created
        else
          render json: { errors: @financeiro.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/financeiros/:id
      def update
        if @financeiro.update(financeiro_params)
          render json: { data: @financeiro }
        else
          render json: { errors: @financeiro.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/financeiros/:id
      def destroy
        @financeiro.destroy!
        head :no_content
      end

      private

      def set_financeiro
        @financeiro = escopo_organizacao(Financeiro).find(params[:id])
      end

      def financeiro_params
        params.require(:financeiro).permit(
          :organizacao_id, :client_name, :description, :amount, :due_date,
          :status, :financial_type, :payment_method, :payment_date, :notes
        )
      end
    end
  end
end
