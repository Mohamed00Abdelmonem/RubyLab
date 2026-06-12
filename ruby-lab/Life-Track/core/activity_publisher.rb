require_relative 'log_consumer'

class ActivityPublisher
  def initialize
    @subscribers = []
  end

  def subscribe(c)
    raise ArgumentError, "Must inherit from LogConsumer" unless c.is_a?(LogConsumer)
    @subscribers << c
  end

  def broadcast(record)
    @subscribers.each { |c| c.process_record(record) }
  end
end
