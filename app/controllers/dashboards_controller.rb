class DashboardsController < ApplicationController
  before_action :authenticate_user!
  def show
    calendar = ActivityCalendar.new(current_user)
    @calendar_period = calendar.period
    @record_counts_by_day = calendar.counts_by_day
    @recent_records = current_user.records
      .includes(:ais)
      .recent_first
      .limit(5)
      .to_a
  end
end
