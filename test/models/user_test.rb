require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "assigns default username from email on create" do
    user = User.create!(email: "booklover@example.com", password: "password123")
    assert_equal "booklover", user.username
  end

  test "deduplicates auto-generated username when email prefix collides" do
    first = User.create!(email: "sharedprefix@example.com", password: "password123")
    second = User.create!(email: "sharedprefix@other.com", password: "password123")
    assert_equal "sharedprefix", first.username
    assert_equal "sharedprefix1", second.username
  end

  test "preserves explicitly provided username" do
    user = User.create!(email: "someone@example.com", username: "custom_reader", password: "password123")
    assert_equal "custom_reader", user.username
  end

  test "rejects too short username" do
    user = User.new(email: "ab@example.com", password: "password123")
    assert_not user.valid?
    assert_includes user.errors[:username], "is too short (minimum is 3 characters)"
  end
end
