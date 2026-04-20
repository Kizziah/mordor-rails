class Api::SaveSlotsController < ApplicationController
  before_action :set_slot, only: [ :show, :update, :destroy ]

  def index
    render json: current_user.save_slots.order(:slot)
  end

  def show
    render json: @slot
  end

  def create
    slot = current_user.save_slots.build(slot_params)
    if slot.save
      render json: slot, status: :created
    else
      render json: { errors: slot.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @slot.update(slot_params)
      render json: @slot
    else
      render json: { errors: @slot.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @slot.destroy
    head :no_content
  end

  private

  def set_slot
    @slot = current_user.save_slots.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Save slot not found" }, status: :not_found
  end

  def slot_params
    params.permit(:slot, :name, :version, guild_state: {}, dungeon_state: {}, overworld_state: {})
  end
end
