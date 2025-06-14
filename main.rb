require_relative 'lib/board'
require_relative 'lib/pieces/pawn'
require_relative 'lib/pieces/rook'
require_relative 'lib/pieces/bishop'
require_relative 'lib/pieces/queen'
require_relative 'lib/pieces/knight'
require_relative 'lib/pieces/king'


board = Board.new()
board.set_up_board
board.display_board

pawn = Pawn.new(:white)
puts "Pawn " + pawn.symbol
print pawn.valid_move([6, 3], board)
puts

rook = Rook.new(:white)
puts "Rook " + rook.symbol
print rook.valid_move([7, 7], board)
puts

bishop = Bishop.new(:white)
puts "Bishop " + bishop.symbol
print bishop.valid_move([4, 3], board)
puts

queen = Queen.new(:white)
puts "Queen " + bishop.symbol
print queen.valid_move([4, 3], board)
puts 

knight = Knight.new(:white)
puts "Knight " + knight.symbol
print knight.valid_move([3, 4], board)
puts

king = King.new(:white)
puts "King " + king.symbol
print king.valid_move([4, 3], board)
puts 