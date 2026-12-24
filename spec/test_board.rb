# frozen_string_literal: true

require_relative '../lib/board'

describe Board do # rubocop:disable Metrics/BlockLength
  subject(:board) { described_class.new }
  describe '#display' do
    it 'return well for empty board' do
      pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _]]
      board.instance_variable_set(:@pieces, pieces)
      expect(board.display).to eq("_ _ _ _ _ _ _\n_ _ _ _ _ _ _\n_ _ _ _ _ _ _\n_ _ _ _ _ _ _\n_ _ _ _ _ _ _")
    end
    it 'return well for nonempty board' do
      pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ x _ _ o _ _]]
      board.instance_variable_set(:@pieces, pieces)
      expect(board.display).to eq("_ _ _ _ _ _ _\n_ _ _ _ _ _ _\n_ _ _ _ _ _ _\n_ x _ _ _ _ _\n_ x _ _ o _ _")
    end
  end
  describe '#update' do # rubocop:disable Metrics/BlockLength
    let(:player1) { instance_double('player1', symbol: 'x') }
    let(:player2) { instance_double('player2', symbol: 'o') }
    context 'when update move of player1' do
      before(:each) do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ x _ _ o _ _]]
        allow(player1).to receive(:get_move).with(pieces).and_return(3)
        board.instance_variable_set(:@pieces, pieces)
      end
      it 'add x on column 3' do
        correct = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ x x _ o _ _]]
        board.update(player1)
        expect(board.instance_variable_get(:@pieces)).to eq(correct)
      end
      it 'increment the round number by 1' do
        board.instance_variable_set(:@round, 4)
        expect { board.update(player1) }.to change { board.instance_variable_get(:@round) }.by(1)
      end
    end
    context 'when update move of player2' do
      before(:each) do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ o _ _ _], %w[_ x _ x o _ _]]
        allow(player2).to receive(:get_move).and_return(5)
        board.instance_variable_set(:@pieces, pieces)
      end
      it 'add o on column 5' do
        correct = [%w[_ _ _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ o o _ _], %w[_ x _ x o _ _]]
        board.update(player2)
        expect(board.instance_variable_get(:@pieces)).to eq(correct)
      end
      it 'increment the round numbers by 1' do
        board.instance_variable_set(:@round, 7)
        expect { board.update(player2) }.to change { board.instance_variable_get(:@round) }.by(1)
      end
    end
  end
  describe '#judge' do # rubocop:disable Metrics/BlockLength
    context 'when the move does not end the game' do
      let(:player2) { instance_double('player2', name: 'player2', symbol: 'o', move: 5) }
      it 'not end the game' do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ o o _ _], %w[_ x _ x o _ _]]
        board.instance_variable_set(:@pieces, pieces)
        board.judge(player2)
        expect(board.instance_variable_get(:@round_ended)).to be(false)
      end
    end
    context 'when player1 wins with a row' do
      let(:player1) { instance_double('player1', name: 'player1', symbol: 'x', move: 3) }
      before(:each) do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ o _ o o _ _], %w[_ x x x x _ _]]
        board.instance_variable_set(:@pieces, pieces)
      end
      it 'end the round' do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ o _ o o _ _], %w[_ x x x x _ _]]
        board.instance_variable_set(:@pieces, pieces)
        board.judge(player1)
        expect(board.instance_variable_get(:@round_ended)).to eq(true)
      end
      it 'send the congratulation message' do
        expect(board).to receive(:puts).with('Congratulations that player1 won.')
        board.judge(player1)
      end
    end
    context 'when player2 wins with a column' do
      let(:player2) { instance_double('player2', name: 'player2', symbol: 'o', move: 4) }
      before(:each) do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ o _ _ _], %w[_ x _ o _ _ _], %w[_ x _ o o _ _], %w[x x _ o o x _]]
        board.instance_variable_set(:@pieces, pieces)
      end
      it 'end the round' do
        board.judge(player2)
        expect(board.instance_variable_get(:@round_ended)).to eq(true)
      end
      it 'send the congratulation message' do
        expect(board).to receive(:puts).with('Congratulations that player2 won.')
        board.judge(player2)
      end
    end
    context 'when player2 wins with a diagonal' do
      let(:player2) { instance_double('player2', name: 'player2', symbol: 'o', move: 1) }
      before(:each) do
        pieces = [%w[x _ _ _ _ _ _], %w[o _ _ o _ _ _], %w[x o _ o _ _ _], %w[x x o x o _ _], %w[x x _ o o x _]]
        board.instance_variable_set(:@pieces, pieces)
      end
      it 'end the round' do
        board.judge(player2)
        expect(board.instance_variable_get(:@round_ended)).to eq(true)
      end
      it 'send the congratualtion message' do
        expect(board).to receive(:puts).with('Congratulations that player2 won.')
        board.judge(player2)
      end
    end
    context 'when the move results in a draw' do
      let(:player1) { instance_double('player1', name: 'player1', symbol: 'o', move: 1) }
      before(:each) do
        pieces = [%w[x o x o x o x], %w[x o x o x o x], %w[o x o x o x o], %w[x o x o x o x], %w[x o x o x o x]]
        board.instance_variable_set(:@pieces, pieces)
        board.instance_variable_set(:@round, 35)
      end
      it 'end the round' do
        board.judge(player1)
        expect(board.instance_variable_get(:@round_ended)).to eq(true)
      end
      it 'send the draw message' do
        expect(board).to receive(:puts).with('It is a draw.')
        board.judge(player1)
      end
    end
  end
end
