module DashboardsHelper
  def activity_calendar_cell(day, count)
    if day.nil?
      return tag.span(class: "activity-calendar-cell", aria: { hidden: true })
    end

    tag.span(
      class: "activity-calendar-cell rounded-1",
      data: { level: [ count, 4 ].min },
      title: "#{day.strftime('%Y/%m/%d')}（記録 #{count}件）"
    )
  end
end
