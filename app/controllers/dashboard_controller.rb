class DashboardController < ApplicationController
  def index
    if user_signed_in?
      @books = current_user.books.order(created_at: :desc)
    else
      redirect_to root_path
    end
  end
end
