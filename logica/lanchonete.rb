  # 1. Coleção de Combos na memória (RAM)
combos = [
  { descricao: 'Pet Coca + Salgado', preco: 10.0 },
  { descricao: 'Bolo com café de 250ml', preco: 8.0 },
  { descricao: 'Caldo de Cana + pastel', preco: 10.5 }
]

combo_selecionado = []
loop_controle = true

# 2. Interface / Renderização do Menu
puts '=== MENU DA LANCHONETE ==='
combos.each_with_index do |combo, index|
  puts "#{index + 1} - #{combo[:descricao]} (R$ #{combo[:preco]})"
end

# 3. Fluxo de Atendimento Interativo (Laço de Repetição)
while loop_controle
  puts "\nInforme o código do item:"
  opcao = gets.chomp.to_i

  case opcao
  when 1, 2, 3
    item = combos[opcao - 1]
    combo_selecionado.push(item)
    puts "#{item[:descricao]} adicionado ao carrinho!"
  else
    puts 'Opção invalida'
  end

  puts 'Deseja algo a mais? 1 - Sim | 2 - Não'
  # Simplificação lógica: a comparação já retorna true ou false diretamente
  loop_controle = gets.chomp.to_i == 1
end

# 4. Fechamento de Caixa / Extrato Final
puts '\n=== SEU PEDIDO ==='
puts combo_selecionado

total = combo_selecionado.sum { |item| item[:preco] }
puts "\nO total do seu pedido é: R$ #{total}"
