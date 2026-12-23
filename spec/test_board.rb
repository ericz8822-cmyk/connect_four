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
    before(:each) do
      let(:player1) { instance_double('player1', symbol: 'x') }
      let(:player2) { instance_double('player2', symbol: 'o') }
    end
    context 'when update move of player1' do
      before(:each) do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ x _ _ o _ _]]
        allow(player1).to receive(:get_move).with(pieces).and_return(3)
        game.instance_variable_set(:@pieces, pieces)
      end
      it 'add x on column 3' do
        correct = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ x _x o _ _]]
        expect(game.pieces).to eq(correct)
        game.update(player1)
      end
      it 'increment the round number by 1' do
        game.instance_variable_set(:@round, 4)
        expect { game.update(player1) }.to change { game.instance_variable_get(:@round) }.by(1)
      end
    end
    context 'when update move of player2' do
      before(:each) do
        pieces = [%w[_ _ _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ o _ _ _], %w[_ x _ x o _ _]]
        allow(player2).to receive(:get_move).and_return(5)
        game.instance_variable_set(:@pieces, pieces)
      end
      it 'add o on column 5' do
        correct = [%w[_ _ _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ o o _ _], %w[_ x _ x o _ _]]
        expect(game.pieces).to eq(correct)
        game.update(player2)
      end
      it 'increment the round numbers by 1' do
        game.instance_variable_set(:@round, 7)
        expect { game.update(player2) }.to change { game.instance_variable_get(:@round) }.by(1)
      end
    end
  end
  describe '#judge' do # rubocop:disable Metrics/BlockLength
    context 'when the move does not end the game' do
      it 'not end the game' do
        let(:player2) { instance_double('player2', symbol: 'o', move: 5) }
        pieces = [%w[_ _ _ _ _ _ _], %w[_ x _ _ _ _ _], %w[_ o _ _ _ _ _], %w[_ x _ o o _ _], %w[_ x _ x o _ _]]
        game.instance_variable_set(:@pieces, pieces)
        expect(game.instance_variable_get(:@round_ended)).to be(false)
        game.judge(player1)
      end
    end
    context 'when player1 wins with a row' do
      before(:each) do
        let(:player1) { instance_double('player1', symbol: 'x', move: 3) }
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ _ _ _ _ _ _], %w[_ o _ o o _ _], %w[_ x x x x _ _]]
        game.instance_variable_set(:@pieces, pieces)
      end
      it 'end the round' do
        expect(game.instance_variable_get(:@round_ended)).to eq(true)
        game.judge(player1)
      end
      it 'send the congratulation message' do
        expect(game).to receive(:puts).with('Congratulations that player1 won.')
        game.judge(player1)
      end
    end
    context 'when player2 wins with a column' do
      before(:each) do
        let(:player2) { instance_double('player2', symbol: 'o', move: 4) }
        pieces = [%w[_ _ _ _ _ _ _], %w[_ _ _ o _ _ _], %w[_ x _ o _ _ _], %w[_ x _ o o _ _], %w[x x _ o o x _]]
        game.instance_variable_set(:@pieces, pieces)
      end
      it 'end the round' do
        expect(game.instance_variable_get(:@round_ended)).to eq(true)
        game.judge(player2)
      end
      it 'send the congratulation message' do
        expect(game).to receive(:puts).with('Congratulations that player2 won.')
        game.judge(player2)
      end
    end
    context 'when player2 wins with a diagonal' do
      before(:each) do
        let(:player2) { instance_double('player2', symbol: 'o', move: 1) }
        pieces = [%w[x _ _ _ _ _ _], %w[o _ _ o _ _ _], %w[x o _ o _ _ _], %w[x x o x o _ _], %w[x x _ o o x _]]
        game.instance_variable_set(:@pieces, pieces)
      end
      it 'end the round' do
        expect(game.instance_variable_get(:@round_ended)).to eq(true)
        game.judge(player2)
      end
      it 'send the congratualtion message' do
        expect(game).to receive(:puts).with('Congratulations that player2 won.')
        game.judge(player2)
      end
    end
    context 'when the move results in a draw' do
      before(:each) do
        let(:player1) { instance_double('player1', symbol: 'o', move: 1) }
        pieces = [%w[x o x o x o x], %w[x o x o x o x], %w[o x o x o x o], %w[x o x o x o x], %w[x o x o x o x]]
        game.instance_variable_set(:@pieces, pieces)
      end
      it 'end the round' do
        expect(game.instance_variable_get(:@round_ended)).to eq(true)
        game.judge(player1)
      end
      it 'send the draw message' do
        expect(game).to receive(:puts).with('It is a draw.')
        game.judge(player1)
      end
    end
  end
end
