class Api::WorldPositionsController < ApplicationController
  def index
    positions = PlayerWorldPosition.where(is_online: true)
    render json: positions
  end

  def show
    position = PlayerWorldPosition.find_by(user_id: params[:id])
    render json: position
  end

  def update
    position = current_user.player_world_position || current_user.build_player_world_position
    if position.update(position_params)
      render json: position
    else
      render json: { errors: position.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def position_params
    params.permit(:world, :x, :y, :guild_name, :is_online)
  end
end
