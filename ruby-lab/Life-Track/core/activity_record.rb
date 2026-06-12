class ActivityRecord
  attr_reader :category, :info, :mins, :timestamp

  def initialize(category:, info:, mins:, timestamp: Time.now)
    @category = category
    @info = info
    @mins = mins
    @timestamp = timestamp
  end
end
