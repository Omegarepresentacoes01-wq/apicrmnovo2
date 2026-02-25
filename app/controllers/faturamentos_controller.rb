class FaturamentosController < ApplicationController
  before_action :set_faturamento, only: %i[ show update destroy ]

  # GET /faturamentos
  def index
    @faturamentos = Faturamento.all

    render json: @faturamentos
  end

  # GET /faturamentos/1
  def show
    render json: @faturamento
  end

  # POST /faturamentos
  def create
    @faturamento = Faturamento.new(faturamento_params)

    if @faturamento.save
      render json: @faturamento, status: :created, location: @faturamento
    else
      render json: @faturamento.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /faturamentos/1
  def update
    if @faturamento.update(faturamento_params)
      render json: @faturamento
    else
      render json: @faturamento.errors, status: :unprocessable_content
    end
  end

  # DELETE /faturamentos/1
  def destroy
    @faturamento.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_faturamento
      @faturamento = Faturamento.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def faturamento_params
      params.require(:faturamento).permit(:organizacao_id, :organization_name, :billing_date, :billing_type, :plan, :amount, :discount, :final_amount, :coupon_code, :status, :payment_method, :period_start, :period_end)
    end
end
