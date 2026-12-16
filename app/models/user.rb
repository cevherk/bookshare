class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  attr_writer :login

  before_validation :assign_default_username, on: :create

  has_many :books, dependent: :destroy
  has_many :comments, dependent: :nullify

  validates :username, presence: true, uniqueness: { case_sensitive: false }, length: { in: 3..50 }

  def login
    @login || username || email
  end

  private

  def assign_default_username
    return if username.present? || email.blank?

    base = email.split("@").first.to_s.strip
    candidate = base
    suffix = 1
    while User.where("LOWER(username) = ?", candidate.downcase).exists?
      candidate = "#{base}#{suffix}"
      suffix += 1
    end
    self.username = candidate
  end
end
