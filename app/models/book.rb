class Book < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy

  scope :shareable, -> { where(shareable: true) }

  validates :title, presence: true
  validates :author, presence: true
  validates :page_count, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true

  def visible_to?(viewer)
    shareable? || (viewer.present? && viewer.id == user_id)
  end
end
