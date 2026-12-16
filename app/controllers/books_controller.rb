class BooksController < ApplicationController
  before_action :authenticate_user!, except: [:show]
  before_action :set_owned_book, only: [:edit, :update, :destroy]

  def index
    @books = current_user.books.order(created_at: :desc)
  end

  def show
    @book = Book.find(params[:id])
    unless @book.visible_to?(current_user)
      redirect_to root_path, alert: "This book is private."
      return
    end
    @comments = @book.comments.includes(:user).order(created_at: :asc)
  end

  def new
    @book = Book.new
  end

  def edit
  end

  def create
    @book = current_user.books.build(book_params)

    if @book.save
      redirect_to @book, notice: "Book was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @book.update(book_params)
      redirect_to @book, notice: "Book was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @book.destroy
    redirect_to dashboard_index_path, notice: "Book was successfully deleted."
  end

  private

  def set_owned_book
    @book = current_user.books.find_by(id: params[:id])
    redirect_to dashboard_index_path, alert: "You are not authorized to modify this book." unless @book
  end

  def book_params
    params.require(:book).permit(:title, :author, :page_count, :shareable)
  end
end
