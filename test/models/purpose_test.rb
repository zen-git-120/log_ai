require "test_helper"

class PurposeTest < ActiveSupport::TestCase
  test "name is required" do
    purpose = Purpose.new(name: "")

    assert_not purpose.valid?
    assert purpose.errors.of_kind?(:name, :blank)
  end

  test "name must be unique" do
    existing_purpose = Purpose.create!(name: "テスト用の用途")
    duplicate_purpose = Purpose.new(name: existing_purpose.name)

    assert_not duplicate_purpose.valid?
    assert duplicate_purpose.errors.of_kind?(:name, :taken)
  end
end
