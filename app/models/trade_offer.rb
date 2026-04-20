class TradeOffer < ApplicationRecord
  belongs_to :sender, class_name: "User"
  belongs_to :receiver, class_name: "User"

  STATUS_PENDING = "pending"
  STATUS_ACCEPTED = "accepted"
  STATUS_DECLINED = "declined"
  STATUS_CANCELED = "canceled"

  validates :status, inclusion: { in: [ STATUS_PENDING, STATUS_ACCEPTED, STATUS_DECLINED, STATUS_CANCELED ] }
  validates :sender_gold, :receiver_gold, numericality: { greater_than_or_equal_to: 0 }

  scope :pending, -> { where(status: STATUS_PENDING) }
end
