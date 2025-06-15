class Piece 
  attr_accessor :name, :color, :symbol
  def initialize(name, color, symbol)
    @name = name
    @color = color
    @symbol = symbol
  end

  def dup
    self.class.new(color) 
  end
end