class CuponsController < ApplicationController
  before_action :set_cupom, only: %i[ show update destroy ]

  # GET /cupons
  def index
    @cupons = Cupom.all

    render json: @cupons
  end

  # GET /cupons/1
  def show
    render json: @cupom
  end

  # POST /cupons
  def create
    @cupom = Cupom.new(cupom_params)

    if @cupom.save
      render json: @cupom, status: :created, location: @cupom
    else
      render json: @cupom.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /cupons/1
  def update
    if @cupom.update(cupom_params)
      render json: @cupom
    else
      render json: @cupom.errors, status: :unprocessable_content
    end
  end

  # DELETE /cupons/1
  def destroy
    @cupom.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_cupom
      @cupom = Cupom.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def cupom_params
      params.require(:cupom).permit(:code, :discount_amount, :discount_percentage, :valid_from, :valid_until, :max_uses, :used_count, :status)
    end
end
