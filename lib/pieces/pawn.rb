require_relative '../piece'

class Pawn < Piece
  attr_accessor :name, :color, :symbol
  def initialize(color)
    super("pawn", color, color == :white ? "♙" : "♟")
  end

  def valid_move(pos, board) # calculate all possible moves a pawn can make from a given position
    row, col = pos
    valid_moves = []
    direction = color == :white ? -1 : 1
    start_row = color == :white ? 6 : 1

    # one_ahead forward
    one_ahead_pos = [row + direction, col]
    if board.empty?(one_ahead_pos)
      valid_moves << one_ahead_pos
    end

    # two_ahead forward
    two_ahead_pos = [row + direction * 2, col]
    if row == start_row && board.empty?(two_ahead_pos)
      valid_moves << two_ahead_pos
    end

    # capturing opponent's piece
    [-1, 1].each do |side|
      diagonal_move = [row + direction, col + side]
      if board.on_board?(diagonal_move) && board.enemy_at?(diagonal_move, color)
        valid_moves << diagonal_move
      end
    end
    valid_moves
  end
end