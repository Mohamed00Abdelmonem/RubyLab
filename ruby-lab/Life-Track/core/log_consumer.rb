class LogConsumer
  def process_record(record)
    raise NotImplementedError, "#{self.class} must implement process_record"
  end
end
