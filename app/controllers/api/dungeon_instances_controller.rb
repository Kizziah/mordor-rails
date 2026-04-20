class Api::DungeonInstancesController < ApplicationController
  def index
    instances = DungeonInstance.open
    render json: instances
  end

  def show
    instance = DungeonInstance.find(params[:id])
    render json: instance.as_json(include: { dungeon_participants: { include: :user } })
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Not found" }, status: :not_found
  end

  def create
    instance = DungeonInstance.new(instance_params)
    if instance.save
      render json: instance, status: :created
    else
      render json: { errors: instance.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    instance = DungeonInstance.find(params[:id])
    if instance.update(instance_params)
      render json: instance
    else
      render json: { errors: instance.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def instance_params
    params.permit(:world, :entrance_x, :entrance_y, :status, floor_states: {})
  end
end
