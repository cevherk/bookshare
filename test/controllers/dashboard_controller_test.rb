require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  test "redirects guest to homepage" do
    get dashboard_index_url
    assert_redirected_to "/"
  end

  test "shows dashboard for signed in user" do
    sign_in users(:one)
    get dashboard_index_url
    assert_response :success
    assert_includes response.body, books(:one).title
  end
end
