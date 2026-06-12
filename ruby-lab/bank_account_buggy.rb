
class BankAccount
  attr_reader :balance, :owner

  def initialize(owner, initial_balance)
    @owner   = owner
    @balance = initial_balance
    @rate    = 0.05
  end

  def deposit(amount)
    if amount > 0
      # Reverse the operation of increasing the balance
      @balance += amount   
      puts "  New balance: $#{"%.2f" % @balance}"
    else
      puts "  Error: Deposit amount must be positive."
    end
  end

  def withdraw(amount)
    # missing validation
    if amount <= balance
      @balance -= amount   
      puts "  New balance: $#{"%.2f" % @balance}"
    else
      puts " You don't have this credits"
    end
    # missing end 
  end
  def apply_interest
    # Error in calc the new balance
    @balance = (@balance * @rate) + @balance
    puts "  New balance: $#{"%.2f" % @balance}"
  end

  def display_info
    puts "Owner  : #{@owner}"
    puts "Balance: $#{(@balance)}"
  end
end

# --- Script entry point ---

account = BankAccount.new("Alice", 1000)

puts "=== Account Info ==="
account.display_info
puts

puts "Depositing $500..."
account.deposit(500)
puts

puts "Withdrawing $200..."
account.withdraw(200)
puts

puts "Applying 5% interest..."
account.apply_interest
puts

puts "Attempting to overdraw $2000..."
account.withdraw(2000)
puts

puts
account.display_info
puts
