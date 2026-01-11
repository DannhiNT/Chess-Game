# Chess Game

A command-line chess game implemented in Ruby, featuring a fully functional 8x8 chessboard with all standard chess pieces and movement rules.

## How to Play

```bash
ruby main.rb
```

The game will start with a fresh board and prompt you to enter moves.

## How to Play

1. The game displays the current board state
2. Players alternate turns (White starts first)
3. Enter moves in algebraic notation format: `e2 e4` (source column+row, destination column+row)
4. Valid columns: a-h (left to right)
5. Valid rows: 1-8 (bottom to top for White's perspective)

Example moves:

- `e2 e4` - Move piece from e2 to e4
- `a7 a5` - Move piece from a7 to a5

## Game Rules Implemented

- All standard chess piece movements
- Move validation to prevent illegal moves
- Turn alternation between White and Black
- Piece capture on destination square

## Game State

Games can be saved and restored using the `save.yml` file that is automatically created during gameplay.

## Resources

- [Chess Rules Reference](https://www.chessvariants.org/d.chess/chess.html)
