class WelcomeController < ApplicationController
  def index
    @books = Book.where(shareable: true)
  end
end
