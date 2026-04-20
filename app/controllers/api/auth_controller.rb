class Api::AuthController < ApplicationController
  skip_before_action :authenticate_request, only: [ :register, :login ]

  def register
    user = User.new(user_params)
    if user.save
      user.create_subscription(tier: "free", status: "active")
      token = JsonWebToken.encode(user_id: user.id)
      render json: { token:, user: user_json(user) }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(email: params[:email]&.downcase)
    if user&.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: user.id)
      render json: { token:, user: user_json(user) }
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  private

  def user_params
    params.permit(:username, :email, :password)
  end

  def user_json(user)
    {
      id: user.id,
      username: user.username,
      email: user.email,
      premium: user.premium?
    }
  end
end
