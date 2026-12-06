require "test_helper"

class HomeTest < ActionDispatch::IntegrationTest
  test "TOPページが表示される" do
    get root_path

    assert_response :success
    assert_select "title", "log_ai"
  end
end
