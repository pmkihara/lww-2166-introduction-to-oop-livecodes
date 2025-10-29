# frozen_string_literal: true

# Classe SlotMachine representa uma máquina caça-níqueis simples.
# Cada instância da classe é inicializada com uma array de símbolos (reels).
# A classe possui métodos para calcular a pontuação com base nos símbolos exibidos
# e para simular uma jogada, girando os rolos para obter novos símbolos.
class SlotMachine
  # Símbolos possíveis e suas pontuações
  SYMBOLS = {
    'joker' => { icon: '🤩', three_match: 50, two_match: 25 },
    'star' => { icon: '⭐️', three_match: 40, two_match: 20 },
    'bell' => { icon: '🛎', three_match: 30, two_match: 15 },
    'seven' => { icon: '7️⃣', three_match: 20, two_match: 10 },
    'cherry' => { icon: '🍒', three_match: 10, two_match: 5 }
  }.freeze
  # Array de símbolos possíveis para seleção aleatória
  SYMBOLS_KEYS = SYMBOLS.keys

  def reel_icons
    # Printa os ícones correspondentes a cada símbolo do caça-níqueis
    @reels.map { |symbol| SYMBOLS[symbol][:icon] }.join('  ')
  end

  # Inicializa a máquina caça-níqueis com os símbolos fornecidos.
  # @param reels [Array<String>] Array de símbolos (reels)
  def initialize(reels)
    @reels = reels
  end

  # Calcula e retorna a pontuação com base nos símbolos exibidos.
  def score
    if three_identical?
      symbol = @reels[0]
      SYMBOLS[symbol][:three_match]
    elsif two_identical?
      symbol = @reels.sort[1]
      SYMBOLS[symbol][:two_match]
    else
      0
    end
  end

  # Simula uma jogada:
  def play
    # Gira os rolos para obter três símbolos aleatórios (novo reels)
    @reels = []
    3.times do
      @reels << SYMBOLS_KEYS.sample
    end
    # Printa os novos símbolos e a pontuação
    puts reel_icons
    puts "Score: #{score}"
  end

  private

  def three_identical?
    @reels.uniq.length == 1
  end

  def two_identical?
    @reels.uniq.length == 2 && @reels.include?('joker')
  end
end
