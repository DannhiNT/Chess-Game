require 'yaml'
require_relative 'lib/board'
require_relative 'lib/pieces/pawn'
require_relative 'lib/pieces/rook'
require_relative 'lib/pieces/bishop'
require_relative 'lib/pieces/queen'
require_relative 'lib/pieces/knight'
require_relative 'lib/pieces/king'
require_relative 'lib/game'


SAVE_FILE = 'save.yml'

board = Board.new()
board.set_up_board
board.move_piece([7, 4], [2, 4])
board.duplicate_board.display_board
puts board.in_check?(:white)
board.display_board

king = King.new(:white)
puts "King " + king.symbol
print king.valid_move([4, 3], board)
puts king

game = Game.new
game.play

