class EquipmentController < ApplicationController
  before_action :set_equipment, only: [:show, :update, :destroy]

  # GET /equipment
  def index
    equipment = Equipment.includes(:category).order(:name)

    if params[:status].present?
      equipment = equipment.where(status: params[:status])
    end

    render json: equipment.as_json(
      include: {
        category: {
          only: [:id, :name]
        }
      }
    )
  end

  # GET /equipment/:id
  def show
    render json: @equipment.as_json(
      include: {
        category: {
          only: [:id, :name]
        },
        maintenance_records: {
          only: [:id, :description, :performed_at]
        }
      }
    )
  end

  # POST /equipment
  def create
    equipment = Equipment.new(equipment_params)

    if equipment.save
      render json: equipment, status: :created
    else
      render json: { errors: equipment.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  # PATCH /equipment/:id
  def update
    if @equipment.update(equipment_params)
      render json: @equipment
    else
      render json: { errors: @equipment.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  # DELETE /equipment/:id
  def destroy
    @equipment.destroy
    head :no_content
  end

  private

  def set_equipment
    @equipment = Equipment.find_by(id: params[:id])

    unless @equipment
      render json: { error: "Equipment not found" },
             status: :not_found
    end
  end

  def equipment_params
    params.require(:equipment)
          .permit(:name, :serial_number, :status, :category_id)
  end
end