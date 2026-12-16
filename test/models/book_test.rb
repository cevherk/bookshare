require "test_helper"

class BookTest < ActiveSupport::TestCase
  test "is valid with valid attributes" do
    book = Book.new(title: "Clean Architecture", author: "Robert C. Martin", page_count: 432, shareable: true, user: users(:one))
    assert book.valid?
  end

  test "rejects blank title and non-positive page_count" do
    book = Book.new(title: "", author: "Author", page_count: 0, user: users(:one))
    assert_not book.valid?
    assert_not_empty book.errors[:title]
    assert_not_empty book.errors[:page_count]
  end

  test "allows short book titles and unknown page_count" do
    book = Book.new(title: "DUNE", author: "Frank Herbert", page_count: nil, user: users(:one))
    assert book.valid?
  end

  test "shareable scope returns only shareable books" do
    assert_includes Book.shareable, books(:one)
    assert_not_includes Book.shareable, books(:two)
  end

  test "visible_to? respects shareable flag and ownership" do
    assert books(:one).visible_to?(nil)
    assert books(:one).visible_to?(users(:two))
    assert_not books(:two).visible_to?(nil)
    assert_not books(:two).visible_to?(users(:one))
    assert books(:two).visible_to?(users(:two))
  end
end
