
class TimersController < ApplicationController
  before_action :set_running_timer, only: [:start, :stop, :switch]



def index
  # Today's timers
  @today_timers = Timer.where(
    start_time: Time.zone.today.beginning_of_day..Time.zone.today.end_of_day
  ).includes(:category)

  # Today's summary
  @summary = @today_timers.group_by(&:category).transform_values do |timers|
    timers.sum { |t| t.duration_seconds || (Time.zone.now - t.start_time) }
  end

  # Running timer + categories
  @running_timer = Timer.where(end_time: nil).first
  @categories = Category.all

 
# Last 7 days summary WITH category breakdown
@last_7_days = (0..6).map do |i|
  day = Time.zone.today - i.days

  timers = Timer.where(start_time: day.beginning_of_day..day.end_of_day)

  # Build category breakdown for each day
  category_breakdown = timers.group_by(&:category).transform_values do |day_timers|
    day_timers.sum { |t| t.duration_seconds || (Time.zone.now - t.start_time) }
  end

  {
    day_name: day.strftime("%a"),
    date: day.strftime("%Y-%m-%d"),
    category_breakdown: category_breakdown,
    total_seconds: category_breakdown.values.sum
  }
end.reverse


  # Weekly total
  @weekly_total = @last_7_days.sum { |d| d[:total_seconds] }
end



  def start
    if @running_timer
      @running_timer.update(
        end_time: Time.zone.now,
        duration_seconds: Time.zone.now - @running_timer.start_time
      )
    end

    Timer.create!(
      start_time: Time.zone.now,
      category_id: params[:category_id]
    )

    redirect_to root_path
  end

  def stop
    if @running_timer
      @running_timer.update(
        end_time: Time.zone.now,
        duration_seconds: Time.zone.now - @running_timer.start_time
      )
    end

    redirect_to root_path
  end

  def switch
    if @running_timer
      @running_timer.update(
        end_time: Time.zone.now,
        duration_seconds: Time.zone.now - @running_timer.start_time
      )
    end

    Timer.create!(
      start_time: Time.zone.now,
      category_id: params[:category_id]
    )

    redirect_to root_path
  end

  private

  def set_running_timer
    @running_timer = Timer.where(end_time: nil).first
  end
end
