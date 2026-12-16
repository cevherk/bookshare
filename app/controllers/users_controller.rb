class UsersController < ApplicationController
  before_action :authenticate_user!

  def index
    @users = User.order(:username)
  end

  def show
    @user = User.find(params[:id])
    @books = @user.books.shareable.order(created_at: :desc)
  end
end
