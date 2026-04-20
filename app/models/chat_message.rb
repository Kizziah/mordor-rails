class ChatMessage < ApplicationRecord
  belongs_to :chat_room
  belongs_to :user, optional: true

  validates :username, presence: true
  validates :content, presence: true, length: { maximum: 500 }

  default_scope { order(:created_at) }
end
