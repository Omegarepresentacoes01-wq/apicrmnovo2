class OrganizacoesController < ApplicationController
  before_action :set_organizacao, only: %i[ show update destroy ]

  # GET /organizacoes
  def index
    @organizacoes = Organizacao.all

    render json: @organizacoes
  end

  # GET /organizacoes/1
  def show
    render json: @organizacao
  end

  # POST /organizacoes
  def create
    @organizacao = Organizacao.new(organizacao_params)

    if @organizacao.save
      render json: @organizacao, status: :created, location: @organizacao
    else
      render json: @organizacao.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /organizacoes/1
  def update
    if @organizacao.update(organizacao_params)
      render json: @organizacao
    else
      render json: @organizacao.errors, status: :unprocessable_content
    end
  end

  # DELETE /organizacoes/1
  def destroy
    @organizacao.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_organizacao
      @organizacao = Organizacao.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def organizacao_params
      params.require(:organizacao).permit(:name, :cnpj, :owner_name, :owner_email, :phone, :status, :plan, :max_users, :monthly_price, :subscription_starts_at, :subscription_ends_at, :trial_ends_at, :notes)
    end
end
