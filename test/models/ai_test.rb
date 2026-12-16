require "test_helper"

class AiTest < ActiveSupport::TestCase
  test "name is required" do
    ai = Ai.new(name: "")

    assert_not ai.valid?
    assert ai.errors.of_kind?(:name, :blank)
  end

  test "name must be unique" do
    existing_ai = Ai.create!(name: "テスト用AI")
    duplicate_ai = Ai.new(name: existing_ai.name)

    assert_not duplicate_ai.valid?
    assert duplicate_ai.errors.of_kind?(:name, :taken)
  end
end
