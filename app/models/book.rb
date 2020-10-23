class Book < ApplicationRecord
  has_many :comments, dependent: :destroy
  validates :title, presence: true, length: { minimum: 5 }  
  validates :author, :page_count, presence: true

  belongs_to :user
end
