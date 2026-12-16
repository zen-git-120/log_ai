class DashboardsController < ApplicationController
  before_action :authenticate_user!
  def show
    today = Time.zone.today
    account_created_on = current_user.created_at.in_time_zone.to_date
    one_year_window_start = today.prev_year.next_day
    count_start_on = [ account_created_on, one_year_window_start ].max

    @calendar_period = one_year_window_start..today
    @record_counts_by_day = current_user.records.count_by_used_on(count_start_on..today)
    @recent_records = current_user.records
      .includes(:ais)
      .order(used_on: :desc, created_at: :desc, id: :desc)
      .limit(5)
      .to_a
  end
end
