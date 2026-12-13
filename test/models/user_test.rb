require "test_helper"

class UserTest < ActiveSupport::TestCase
  setup do
    @user = User.new(
      name: "テストユーザー",
      email: "user-model-test@example.com",
      password: "secret123"
    )
  end

  test "name accepts 1 and 20 characters" do
    [ "あ", "あ" * 20 ].each do |name|
      @user.name = name

      assert @user.valid?, @user.errors.full_messages.join(", ")
    end
  end

  test "name rejects 21 characters" do
    @user.name = "あ" * 21

    assert_not @user.valid?
    assert @user.errors.added?(:name, :too_long, count: 20)
  end

  test "name is required" do
    @user.name = ""

    assert_not @user.valid?
    assert @user.errors.added?(:name, :blank)
  end

  test "email is required" do
    @user.email = ""

    assert_not @user.valid?
    assert @user.errors.added?(:email, :blank)
  end

  test "email rejects invalid formats" do
    [ "user.example.com", "user@", "user@@example.com", "user name@example.com" ].each do |email|
      @user.email = email

      assert_not @user.valid?, "#{email.inspect} should be invalid"
      assert @user.errors.of_kind?(:email, :invalid)
    end
  end

  test "email rejects a registered address" do
    @user.email = users(:sample).email

    assert_not @user.valid?
    assert @user.errors.of_kind?(:email, :taken)
  end

  test "email rejects a registered address with different capitalization" do
    @user.email = users(:sample).email.upcase

    assert_not @user.valid?
    assert @user.errors.of_kind?(:email, :taken)
  end

  test "email is stored in lowercase" do
    @user.email = "User-Model-Test@Example.COM"
    @user.save!

    assert_equal "user-model-test@example.com", @user.reload.email
  end

  test "password is required" do
    @user.password = ""

    assert_not @user.valid?
    assert @user.errors.of_kind?(:password, :blank)
  end

  test "password rejects 5 characters" do
    @user.password = "abc12"

    assert_not @user.valid?
    assert @user.errors.of_kind?(:password, :too_short)
  end

  test "password accepts 6 characters" do
    @user.password = "abc123"

    assert @user.valid?, @user.errors.full_messages.join(", ")
  end

  test "valid_password? verifies the saved password" do
    @user.save!
    saved_user = User.find(@user.id)

    assert saved_user.valid_password?("secret123")
    assert_not saved_user.valid_password?("wrong-password")
  end
end
