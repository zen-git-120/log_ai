require "test_helper"

class RecordEditingTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "editing a record updates its detail and list views" do
    user = users(:sample)
    record = user.records.create!(
      used_on: Time.zone.today,
      body: "編集前の本文",
      ais: [ Ai.create!(name: "テスト用AI") ],
      purposes: [ Purpose.create!(name: "テスト用の用途") ]
    )
    sign_in user

    get edit_record_path(record)

    assert_response :success
    assert_select "textarea[name='record[body]']", text: "編集前の本文"

    patch record_path(record), params: { record: { body: "編集後の本文" } }

    assert_redirected_to record_path(record)
    follow_redirect!
    assert_response :success
    assert_select "dd", text: "編集後の本文"

    get records_path

    assert_response :success
    assert_select "li p", text: "編集後の本文"
  end
end
