require "test_helper"

class WelcomeControllerTest < ActionDispatch::IntegrationTest
  test "should get root homepage with shareable books" do
    get root_url
    assert_response :success
    assert_includes response.body, books(:one).title
    assert_not_includes response.body, books(:two).title
  end
end
