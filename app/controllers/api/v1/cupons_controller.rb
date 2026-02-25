module Api
  module V1
    class CuponsController < ApplicationController
      before_action :super_admin!
      before_action :set_cupom, only: %i[show update destroy]

      # GET /api/v1/cupons
      def index
        cupons = Cupom.all.order(created_at: :desc)
        render json: { data: cupons }
      end

      # GET /api/v1/cupons/:id
      def show
        render json: { data: @cupom }
      end

      # POST /api/v1/cupons
      def create
        @cupom = Cupom.new(cupom_params)
        if @cupom.save
          render json: { data: @cupom }, status: :created
        else
          render json: { errors: @cupom.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/cupons/:id
      def update
        if @cupom.update(cupom_params)
          render json: { data: @cupom }
        else
          render json: { errors: @cupom.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/cupons/:id
      def destroy
        @cupom.destroy!
        head :no_content
      end

      private

      def set_cupom
        @cupom = Cupom.find(params[:id])
      end

      def cupom_params
        params.require(:cupom).permit(
          :code, :discount_amount, :discount_percentage,
          :valid_from, :valid_until, :max_uses, :used_count, :status
        )
      end
    end
  end
end
