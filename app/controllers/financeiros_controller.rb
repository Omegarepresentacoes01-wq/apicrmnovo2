class FinanceirosController < ApplicationController
  before_action :set_financeiro, only: %i[ show update destroy ]

  # GET /financeiros
  def index
    @financeiros = Financeiro.all

    render json: @financeiros
  end

  # GET /financeiros/1
  def show
    render json: @financeiro
  end

  # POST /financeiros
  def create
    @financeiro = Financeiro.new(financeiro_params)

    if @financeiro.save
      render json: @financeiro, status: :created, location: @financeiro
    else
      render json: @financeiro.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /financeiros/1
  def update
    if @financeiro.update(financeiro_params)
      render json: @financeiro
    else
      render json: @financeiro.errors, status: :unprocessable_content
    end
  end

  # DELETE /financeiros/1
  def destroy
    @financeiro.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_financeiro
      @financeiro = Financeiro.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def financeiro_params
      params.require(:financeiro).permit(:organizacao_id, :client_name, :description, :amount, :due_date, :status, :financial_type, :payment_method, :payment_date, :notes)
    end
end
