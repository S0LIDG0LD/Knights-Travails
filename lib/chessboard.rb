# frozen_string_literal: true

# A Ruby Matrix Rapresentation of a Graph rapresenting a chaessboard
class Chessboard
  attr_accessor :x, :y, :chessboard

  def initialize
    # @chessboard = 8.times { |x| x << 8.times { |y| y << [0, 0] } }
    @chessboard = Array.new(8, Array.new(8, [0, 0]))
  end

  def knight_moves(start, ending, queue = [])
    return nil if start[0] > 7 || start[1] > 7 || start[0].negative? || start[1].negative?

    return nil if ending[0] > 7 || ending[1] > 7 || ending[0].negative? || ending[1].negative?

    queue << start

    moves = possible_moves(start)
    moves_no_loops = moves.reject { |move| move unless queue.include?(move) }

    queue << moves_no_loops.flatten unless moves_no_loops.nil?

    return queue if moves_no_loops.include?(ending)

    knight_moves(queue.pop, ending, queue)
  end

  def possible_moves(position, moves = [])
    allowed_moves = [[1, 2], [2, 1], [2, -1], [1, -2], [-1, -2], [-2, -1], [-2, 1], [-1, 2]]
    allowed_moves.each do |move_x_y|
      move_x << position[0] 
    end
    moves 
  end

  def to_s
    chessboard.each { |row| puts row.to_s }
  end
end
