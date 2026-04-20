class User < ApplicationRecord
  has_secure_password

  has_one :subscription, dependent: :destroy
  has_many :save_slots, dependent: :destroy
  has_one :player_world_position, dependent: :destroy
  has_many :dungeon_participations, class_name: "DungeonParticipant", dependent: :destroy
  has_many :chat_messages, dependent: :nullify
  has_many :sent_trades, class_name: "TradeOffer", foreign_key: :sender_id, dependent: :destroy
  has_many :received_trades, class_name: "TradeOffer", foreign_key: :receiver_id, dependent: :destroy

  validates :username, presence: true, uniqueness: { case_sensitive: false }, length: { minimum: 3, maximum: 30 }
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: -> { new_record? || password.present? }

  def premium?
    subscription&.is_premium?
  end
end
