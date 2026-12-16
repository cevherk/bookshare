class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_book

  def create
    unless @book.visible_to?(current_user)
      redirect_to root_path, alert: "You cannot comment on a private book."
      return
    end

    @comment = @book.comments.build(comment_params.merge(user: current_user))
    if @comment.save
      redirect_to book_path(@book), notice: "Comment was successfully added."
    else
      redirect_to book_path(@book), alert: @comment.errors.full_messages.to_sentence
    end
  end

  def destroy
    @comment = @book.comments.find(params[:id])
    if @comment.user_id == current_user.id || @book.user_id == current_user.id
      @comment.destroy
      redirect_to book_path(@book), notice: "Comment was deleted."
    else
      redirect_to book_path(@book), alert: "You are not authorized to delete this comment."
    end
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def comment_params
    params.require(:comment).permit(:title, :content)
  end
end
