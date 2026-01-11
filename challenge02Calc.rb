# Menu de identificação
puts "Bem-vindo à Calculadora!"
print "Digite seu nome: "
nome = gets.chomp

print "Digite sua idade: "
idade = gets.chomp.to_i

loop do
  # Limpa a tela
  Gem.win_platform? ? system("cls") : system("clear")
  
  puts "Olá, #{nome}!"
  puts "1- Calculadora"
  puts "2- Verificar idade"
  puts "0- Sair"
  print "Escolha uma opção: "
  
  opcao = gets.chomp.to_i

  if opcao == 1
    puts "\n--- MODO CALCULADORA ---"
    print "Digite o primeiro número: "
    n1 = gets.chomp.to_f
    print "Digite o segundo número: "
    n2 = gets.chomp.to_f
    
    puts "\nQual operação?"
    puts "1- Somar | 2- Subtrair | 3- Multiplicar | 4- Dividir"
    print "Sua escolha: "
    
    # Aqui é o segredo: .strip remove espaços e o .to_i converte
    op = gets.strip.to_i

    puts "\n--- RESULTADO ---"
    case op
    when 1 then puts "#{n1} + #{n2} = #{n1 + n2}"
    when 2 then puts "#{n1} - #{n2} = #{n1 - n2}"
    when 3 then puts "#{n1} * #{n2} = #{n1 * n2}"
    when 4
      if n2 != 0
        puts "#{n1} / #{n2} = #{n1 / n2}"
      else
        puts "Erro: Divisão por zero!"
      end
    else
      puts "Operação inválida!"
    end
    
    # Esta linha obriga o programa a parar e esperar você ler o resultado
    puts "\nCálculo finalizado. Pressione ENTER para voltar ao menu..."
    STDIN.gets 

  elsif opcao == 2
    print "Ano futuro: "
    ano = gets.chomp.to_i
    puts "Em #{ano}, você terá #{idade + (ano - Time.now.year)} anos."
    puts "\nPressione ENTER para voltar..."
    STDIN.gets

  elsif opcao == 0
    puts "Saindo..."
    break
  end
end