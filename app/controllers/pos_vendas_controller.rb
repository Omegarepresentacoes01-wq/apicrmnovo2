class PosVendasController < ApplicationController
  before_action :set_pos_venda, only: %i[ show update destroy ]

  # GET /pos_vendas
  def index
    @pos_vendas = PosVenda.all

    render json: @pos_vendas
  end

  # GET /pos_vendas/1
  def show
    render json: @pos_venda
  end

  # POST /pos_vendas
  def create
    @pos_venda = PosVenda.new(pos_venda_params)

    if @pos_venda.save
      render json: @pos_venda, status: :created, location: @pos_venda
    else
      render json: @pos_venda.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /pos_vendas/1
  def update
    if @pos_venda.update(pos_venda_params)
      render json: @pos_venda
    else
      render json: @pos_venda.errors, status: :unprocessable_content
    end
  end

  # DELETE /pos_vendas/1
  def destroy
    @pos_venda.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_pos_venda
      @pos_venda = PosVenda.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def pos_venda_params
      params.require(:pos_venda).permit(:organizacao_id, :client_name, :title, :description, :post_sale_type, :status, :due_date, :completed_date, :satisfaction_score, :notes)
    end
end
