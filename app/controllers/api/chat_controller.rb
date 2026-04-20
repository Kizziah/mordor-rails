class Api::ChatController < ApplicationController
  def index
    room = ChatRoom.find_by!(name: params[:room] || "global")
    messages = room.chat_messages.last(50)
    render json: messages
  rescue ActiveRecord::RecordNotFound
    render json: []
  end

  def create
    room = ChatRoom.find_or_create(params[:room] || "global")
    message = room.chat_messages.build(
      user: current_user,
      username: current_user.username,
      content: params[:content]
    )
    if message.save
      render json: message, status: :created
    else
      render json: { errors: message.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
