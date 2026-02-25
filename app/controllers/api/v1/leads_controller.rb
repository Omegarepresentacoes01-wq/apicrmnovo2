module Api
  module V1
    class LeadsController < ApplicationController
      before_action :set_lead, only: %i[show update destroy]

      # GET /api/v1/leads
      def index
        leads = escopo_organizacao(Lead).order(created_at: :desc)

        # Filtragem opcional
        leads = leads.where(status: params[:status]) if params[:status].present?
        leads = leads.where(temperature: params[:temperature]) if params[:temperature].present?
        leads = leads.where("name LIKE ? OR company LIKE ?", "%#{params[:q]}%", "%#{params[:q]}%") if params[:q].present?

        render json: { data: leads }
      end

      # GET /api/v1/leads/:id
      def show
        render json: { data: @lead }
      end

      # POST /api/v1/leads
      def create
        @lead = Lead.new(lead_params)
        @lead.organizacao = organizacao_atual unless usuario_atual.super_admin?
        if @lead.save
          render json: { data: @lead }, status: :created
        else
          render json: { errors: @lead.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/leads/:id
      def update
        if @lead.update(lead_params)
          render json: { data: @lead }
        else
          render json: { errors: @lead.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/leads/:id
      def destroy
        @lead.destroy!
        head :no_content
      end

      private

      def set_lead
        @lead = escopo_organizacao(Lead).find(params[:id])
      end

      def lead_params
        params.require(:lead).permit(
          :organizacao_id, :name, :company, :cpf_cnpj, :phone, :whatsapp, :email,
          :address, :neighborhood, :city, :state, :zip_code, :latitude, :longitude,
          :property_type, :property_subtype, :origin, :business_type,
          :estimated_value, :monthly_value, :temperature, :status, :assigned_to,
          :has_current_system, :current_competitor, :had_invasion_attempt,
          :urgency, :risk_score, :closing_probability, :loss_reason, :loss_notes, :notes,
          tags: []
        )
      end
    end
  end
end
