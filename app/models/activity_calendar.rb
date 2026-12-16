class ActivityCalendar
  attr_reader :period

  def initialize(user)
    @user = user
    today = Time.zone.today
    @period = today.prev_year.next_day..today
  end

  def counts_by_day
    account_created_on = @user.created_at.in_time_zone.to_date
    start_on = [ period.begin, account_created_on ].max

    @user.records.count_by_used_on(start_on..period.end)
  end
end
