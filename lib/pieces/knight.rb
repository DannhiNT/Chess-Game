require_relative '../piece'

class Knight < Piece
  attr_accessor :name, :color, :symbol
  def initialize(color)
    super("knight", color, color == :white ? "♘" : "♞")
  end

  def valid_move(pos, board, checking_check: true) # calculate all possible moves a pawn can make from a given position
    row, col = pos
    valid_moves = []
    directions = [
    [2, 1],
    [1, 2],
    [-1, 2],
    [-2, 1],
    [-2, -1],
    [-1, -2],
    [1, -2],
    [2, -1]
  ]
  directions.each do |row_change, col_change|
    new_row = row + row_change
    new_col = col + col_change
    new_pos = [new_row, new_col]

    break unless board.on_board?(new_pos)

    if board.empty?(new_pos)
      valid_moves << new_pos
    elsif board.enemy_at?(new_pos, color)
      valid_moves << new_pos
      break  # capture, then stop in that direction
    else
      break  # break if blocked by ally
    end
  end
  valid_moves
  end
end