class ContratosController < ApplicationController
  before_action :set_contrato, only: %i[ show update destroy ]

  # GET /contratos
  def index
    @contratos = Contrato.all

    render json: @contratos
  end

  # GET /contratos/1
  def show
    render json: @contrato
  end

  # POST /contratos
  def create
    @contrato = Contrato.new(contrato_params)

    if @contrato.save
      render json: @contrato, status: :created, location: @contrato
    else
      render json: @contrato.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /contratos/1
  def update
    if @contrato.update(contrato_params)
      render json: @contrato
    else
      render json: @contrato.errors, status: :unprocessable_content
    end
  end

  # DELETE /contratos/1
  def destroy
    @contrato.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_contrato
      @contrato = Contrato.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def contrato_params
      params.require(:contrato).permit(:organizacao_id, :lead_id, :client_name, :contract_type, :status, :start_date, :end_date, :duration_months, :monthly_value, :installation_fee, :total_value, :payment_method, :sla_hours, :notes)
    end
end
