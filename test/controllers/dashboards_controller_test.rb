require "test_helper"

require "test_helper"

class DashboardsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "creating a record adds activity to its used date" do
    user = User.create!(
      name: "テストユーザー",
      email: "calendar-test@example.com",
      password: "secret123",
      created_at: 2.days.ago
    )
    ai = Ai.create!(name: "テスト用AI")
    purpose = Purpose.create!(name: "テスト用の用途")
    today = Time.zone.today
    used_on = today.yesterday

    sign_in user

    assert_difference -> { user.records.count }, 1 do
      post records_path, params: {
        record: {
          used_on: used_on.to_s,
          body: "昨日AIで試したこと",
          ai_ids: [ ai.id ],
          purpose_ids: [ purpose.id ]
        }
      }
    end

    assert_redirected_to dashboard_path
    follow_redirect!
    assert_response :success

    assert_select ".activity-calendar-cell[data-level='1'][title='#{used_on.strftime('%Y/%m/%d')}（記録 1件）']", count: 1
    assert_select ".activity-calendar-cell[data-level='0'][title='#{today.strftime('%Y/%m/%d')}（記録 0件）']", count: 1
  end
end
