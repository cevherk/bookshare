require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  test "redirects guest attempting to comment" do
    assert_no_difference("Comment.count") do
      post book_comments_url(books(:one)), params: { comment: { title: "Hi", content: "Nice" } }
    end
    assert_redirected_to new_user_session_url
  end

  test "allows signed in user to comment on shareable book" do
    sign_in users(:two)

    assert_difference("Comment.count", 1) do
      post book_comments_url(books(:one)), params: { comment: { title: "Great", content: "Recommended!" } }
    end
    assert_redirected_to book_url(books(:one))
    assert_equal users(:two), Comment.last.user
  end

  test "prevents commenting on another user's private book" do
    sign_in users(:one)

    assert_no_difference("Comment.count") do
      post book_comments_url(books(:two)), params: { comment: { title: "Sneaky", content: "Should fail" } }
    end
    assert_redirected_to root_url
  end

  test "allows comment author to delete their comment but blocks unrelated user" do
    sign_in users(:two)
    post book_comments_url(books(:one)), params: { comment: { title: "Temp", content: "Delete me" } }
    comment = Comment.last

    # Create a third user who is neither comment author nor book owner
    stranger = User.create!(email: "stranger@example.com", password: "password123")
    sign_in stranger
    assert_no_difference("Comment.count") do
      delete book_comment_url(books(:one), comment)
    end
    assert_redirected_to book_url(books(:one))

    # Original comment author can delete it
    sign_in users(:two)
    assert_difference("Comment.count", -1) do
      delete book_comment_url(books(:one), comment)
    end
    assert_redirected_to book_url(books(:one))
  end
end
