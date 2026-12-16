require "test_helper"

class BooksControllerTest < ActionDispatch::IntegrationTest
  test "allows guest to view shareable book" do
    get book_url(books(:one))
    assert_response :success
    assert_includes response.body, books(:one).title
  end

  test "redirects guest from private book" do
    get book_url(books(:two))
    assert_redirected_to root_url
  end

  test "redirects another user from private book" do
    sign_in users(:one)
    get book_url(books(:two))
    assert_redirected_to root_url
  end

  test "allows owner to view, update, and destroy their private book" do
    sign_in users(:two)
    private_book = books(:two)

    get book_url(private_book)
    assert_response :success

    patch book_url(private_book), params: { book: { title: "Clean Code (2nd Ed)" } }
    assert_redirected_to book_url(private_book)
    assert_equal "Clean Code (2nd Ed)", private_book.reload.title

    assert_difference("Book.count", -1) do
      delete book_url(private_book)
    end
    assert_redirected_to dashboard_index_url
  end

  test "prevents another user from editing or deleting someone else's book" do
    sign_in users(:one)
    other_book = books(:two)

    get edit_book_url(other_book)
    assert_redirected_to dashboard_index_url

    assert_no_difference("Book.count") do
      delete book_url(other_book)
    end
    assert_redirected_to dashboard_index_url
  end

  test "rejects invalid book creation with unprocessable entity" do
    sign_in users(:one)

    assert_no_difference("Book.count") do
      post books_url, params: { book: { title: "No", author: "", page_count: -1 } }
    end
    assert_response :unprocessable_entity
  end

  test "allows signed in user to create a book" do
    sign_in users(:one)

    assert_difference("Book.count", 1) do
      post books_url, params: {
        book: { title: "Designing Data-Intensive Applications", author: "Martin Kleppmann", page_count: 616, shareable: true }
      }
    end
    assert_redirected_to book_url(Book.last)
  end
end
