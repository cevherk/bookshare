class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  attr_writer :login
  
  before_create :create_username

  def login
   @login || self.username || self.email
  end

  has_many :books

  private

  def newusername
    @newusername = self.email.split("@").first

  end
  
  validates :newusername , length: { in: 5..50}

  def create_username
    self.username = self.email.split("@").first
  end
end
