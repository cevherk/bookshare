require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "requires title and content" do
    comment = Comment.new(book: books(:one))
    assert_not comment.valid?
    assert_not_empty comment.errors[:title]
    assert_not_empty comment.errors[:content]
  end

  test "is valid with title, content, book, and user" do
    comment = Comment.new(title: "Loved it", content: "Great pacing.", book: books(:one), user: users(:one))
    assert comment.valid?
  end
end
