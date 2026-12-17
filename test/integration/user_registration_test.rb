require "test_helper"

class UserRegistrationTest < ActionDispatch::IntegrationTest
  test "sign-up does not disclose that an email address is registered" do
    assert_no_difference -> { User.count } do
      post user_registration_path, params: {
        user: {
          name: "登録テスト",
          email: users(:sample).email,
          password: "secret123",
          password_confirmation: "secret123"
        }
      }
    end

    assert_response :unprocessable_content
    assert_select "#error_explanation h2", text: "入力内容を確認してください。"
    assert_select "#error_explanation li", text: "登録できませんでした。"
    assert_select "#error_explanation li",
                  text: /すでに登録されています|すでに存在します/,
                  count: 0
  end
end
