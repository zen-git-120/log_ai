require "test_helper"

class RecordTest < ActiveSupport::TestCase
  setup do
    @today = Time.zone.today
    @record = users(:sample).records.build(
      used_on: @today,
      body: "AIで試したことを記録する",
      ais: [ Ai.create!(name: "テスト用AI") ],
      purposes: [ Purpose.create!(name: "テスト用の用途") ]
    )
  end

  test "record accepts today's date with valid attributes" do
    assert @record.valid?, @record.errors.full_messages.join(", ")
  end

  test "body rejects empty text and whitespace only" do
    [ "", " \t\n " ].each do |body|
      @record.body = body

      assert_not @record.valid?
      assert @record.errors.of_kind?(:body, :blank)
    end
  end

  test "used_on rejects tomorrow's date" do
    @record.used_on = @today.next_day

    assert_not @record.valid?
    assert @record.errors.of_kind?(:used_on, :in_future)
  end
    test "record requires at least one AI" do
    @record.ais = []

    assert_not @record.valid?
    assert @record.errors.of_kind?(:ais, :blank)
  end

  test "record requires at least one purpose" do
    @record.purposes = []

    assert_not @record.valid?
    assert @record.errors.of_kind?(:purposes, :blank)
  end

  test "destroying a record removes its join records" do
    @record.save!
    record_id = @record.id

    assert RecordAi.exists?(record_id: record_id)
    assert RecordPurpose.exists?(record_id: record_id)

    @record.destroy!

    assert_not RecordAi.exists?(record_id: record_id)
    assert_not RecordPurpose.exists?(record_id: record_id)
  end
    test "used_on is required" do
    @record.used_on = nil

    assert_not @record.valid?
    assert @record.errors.of_kind?(:used_on, :blank)
  end

  test "used_on rejects dates before account creation" do
    @record.used_on = @record.user.created_at.in_time_zone.to_date.prev_day

    assert_not @record.valid?
    assert @record.errors.of_kind?(:used_on, :before_account_creation)
  end
end
