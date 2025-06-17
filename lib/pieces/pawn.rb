require_relative '../piece'

class Pawn < Piece
  attr_accessor :name, :color, :symbol
  def initialize(color)
    super("pawn", color, color == :white ? "♙" : "♟")
  end

  def valid_move(pos, board, checking_check: true) # calculate all possible moves a pawn can make from a given position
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

    # en passant
    if board.last_move && board.last_move[:piece].is_a?(Pawn)
      last_piece = board.last_move[:piece]
      last_from = board.last_move[:from]
      last_to = board.last_move[:to]

      if (last_from[0] - last_to[0]).abs == 2 # check if it is a 2_head forward move
        if last_to[0] == row && (last_to[1] - col).abs == 1 # check if there is an adjacent enemy piece for en passent
          en_passant_capture = [row + direction, last_to[1]]
          valid_moves << en_passant_capture
        end
      end

    end

    valid_moves
  end
end