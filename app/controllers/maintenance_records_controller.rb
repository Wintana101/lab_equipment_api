class MaintenanceRecordsController < ApplicationController
  before_action :set_record, only: [:show, :update, :destroy]

  # GET /maintenance_records
  def index
    records = MaintenanceRecord.includes(:equipment)

    if params[:equipment_id].present?
      records = records.where(equipment_id: params[:equipment_id])
    end

    render json: records.as_json(
      include: {
        equipment: {
          only: [:id, :name]
        }
      }
    )
  end

  # GET /maintenance_records/:id
  def show
    render json: @record
  end

  # POST /maintenance_records
  def create
    record = MaintenanceRecord.new(record_params)

    if record.save
      render json: record, status: :created
    else
      render json: { errors: record.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  # PATCH /maintenance_records/:id
  def update
    if @record.update(record_params)
      render json: @record
    else
      render json: { errors: @record.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  # DELETE /maintenance_records/:id
  def destroy
    @record.destroy
    head :no_content
  end

  private

  def set_record
    @record = MaintenanceRecord.find_by(id: params[:id])

    unless @record
      render json: { error: "Maintenance record not found" },
             status: :not_found
    end
  end

  def record_params
    params.require(:maintenance_record)
          .permit(:description, :performed_at, :equipment_id)
  end
end