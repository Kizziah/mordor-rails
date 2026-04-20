class ChatRoom < ApplicationRecord
  has_many :chat_messages, dependent: :destroy

  validates :name, presence: true, uniqueness: true

  def self.find_or_create(name)
    find_or_create_by(name: name)
  end
end
