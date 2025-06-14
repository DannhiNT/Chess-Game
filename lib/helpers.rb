def notation_to_index(pos) 
  col = pos[0].ord - 'a'.ord
  row = 8 - pos[1].to_i
  [row, col]
end

def index_to_notation(pos) # pos = [row_index, col_index]
  row = 8 - pos[0]
  col = (pos[1] + 'a'.ord).chr
  "#{col}#{row}"
end

