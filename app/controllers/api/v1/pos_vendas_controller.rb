module Api
  module V1
    class PosVendasController < ApplicationController
      before_action :set_pos_venda, only: %i[show update destroy]

      # GET /api/v1/pos_vendas
      def index
        pos_vendas = escopo_organizacao(PosVenda).order(created_at: :desc)
        pos_vendas = pos_vendas.where(status: params[:status]) if params[:status].present?
        pos_vendas = pos_vendas.where("client_name LIKE ? OR title LIKE ?", "%#{params[:q]}%", "%#{params[:q]}%") if params[:q].present?
        render json: { data: pos_vendas }
      end

      # GET /api/v1/pos_vendas/:id
      def show
        render json: { data: @pos_venda }
      end

      # POST /api/v1/pos_vendas
      def create
        @pos_venda = PosVenda.new(pos_venda_params)
        @pos_venda.organizacao = organizacao_atual unless usuario_atual.super_admin?
        if @pos_venda.save
          render json: { data: @pos_venda }, status: :created
        else
          render json: { errors: @pos_venda.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/pos_vendas/:id
      def update
        if @pos_venda.update(pos_venda_params)
          render json: { data: @pos_venda }
        else
          render json: { errors: @pos_venda.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/pos_vendas/:id
      def destroy
        @pos_venda.destroy!
        head :no_content
      end

      private

      def set_pos_venda
        @pos_venda = escopo_organizacao(PosVenda).find(params[:id])
      end

      def pos_venda_params
        params.require(:pos_venda).permit(
          :organizacao_id, :client_name, :title, :description,
          :post_sale_type, :status, :due_date, :completed_date,
          :satisfaction_score, :notes
        )
      end
    end
  end
end
