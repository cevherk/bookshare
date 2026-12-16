require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "redirects guest from users index" do
    get users_url
    assert_redirected_to new_user_session_url
  end

  test "should get index when signed in" do
    sign_in users(:one)
    get users_url
    assert_response :success
    assert_includes response.body, users(:one).username
  end

  test "should show user profile when signed in" do
    sign_in users(:one)
    get user_url(users(:one))
    assert_response :success
    assert_includes response.body, books(:one).title
  end
end
