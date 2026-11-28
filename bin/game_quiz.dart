import 'dart:io';

void main() {
  print('====================================');
  print('     GAME QUIZ - DESAFIO GAMER');
  print('====================================');

  stdout.write('Digite seu nome: ');
  String nome = stdin.readLineSync()?.trim() ?? '';

  if (nome.isEmpty) {
    nome = 'Jogador';
  }

  print('\nBem-vindo, $nome!');
  print('Cada acerto vale 10 pontos.');
  print('Boa sorte!');

  int pontos = 0;
  int acertos = 0;

  final perguntas = [
    [
      'Qual empresa criou o PlayStation?',
      'Microsoft', 'Sony', 'Nintendo', 'Sega', 'B'
    ],
    [
      'Qual empresa criou o Xbox?',
      'Sony', 'Nintendo', 'Microsoft', 'Valve', 'C'
    ],
    [
      'Qual personagem usa um bone vermelho?',
      'Mario', 'Sonic', 'Kratos', 'Link', 'A'
    ],
    [
      'Qual jogo possui Creepers?',
      'Fortnite', 'GTA V', 'Free Fire', 'Minecraft', 'D'
    ],
    [
      'Qual empresa desenvolveu GTA V?',
      'Ubisoft', 'Rockstar Games', 'EA', 'Konami', 'B'
    ],
    [
      'Qual jogo possui o personagem Kratos?',
      'God of War', 'FIFA', 'Minecraft', 'Valorant', 'A'
    ],
    [
      'Qual jogo foi desenvolvido pela Epic Games?',
      'GTA V', 'Free Fire', 'Fortnite', 'Roblox', 'C'
    ],
    [
      'Qual empresa criou o eFootball?',
      'EA', 'Sony', 'Rockstar', 'Konami', 'D'
    ],
    [
      'Qual personagem e um ourico azul?',
      'Mario', 'Sonic', 'Link', 'Kirby', 'B'
    ],
    [
      'Qual empresa publica Free Fire?',
      'Garena', 'Nintendo', 'Microsoft', 'Valve', 'A'
    ],
  ];

  for (int i = 0; i < perguntas.length; i++) {
    final p = perguntas[i];

    print('\n------------------------------------');
    print('PERGUNTA ${i + 1} de ${perguntas.length}');
    print(p[0]);
    print('A) ${p[1]}');
    print('B) ${p[2]}');
    print('C) ${p[3]}');
    print('D) ${p[4]}');

    String resposta;

    do {
      stdout.write('Sua resposta: ');
      final entrada = stdin.readLineSync();

      if (entrada == null) return;

      resposta = entrada.trim().toUpperCase();

      if (!['A', 'B', 'C', 'D'].contains(resposta)) {
        print('Digite A, B, C ou D.');
      }
    } while (!['A', 'B', 'C', 'D'].contains(resposta));

    if (resposta == p[5]) {
      print('Resposta correta! +10 pontos');
      pontos += 10;
      acertos++;
    } else {
      print('Resposta errada! Alternativa correta: ${p[5]}');
    }

    print('Pontuacao atual: $pontos');
  }

  print('\n====================================');
  print('          RESULTADO FINAL');
  print('====================================');
  print('Jogador: $nome');
  print('Acertos: $acertos');
  print('Erros: ${perguntas.length - acertos}');
  print('Pontuacao: $pontos/100');

  if (pontos == 100) {
    print('Classificacao: Gamer Lendario!');
  } else if (pontos >= 70) {
    print('Classificacao: Gamer Profissional!');
  } else if (pontos >= 50) {
    print('Classificacao: Gamer Intermediario!');
  } else {
    print('Classificacao: Gamer Iniciante!');
  }

  print('Obrigado por jogar!');
}