class WelcomeController < ApplicationController
  def index
    @books = Book.shareable.includes(:user).order(created_at: :desc)
  end
end
