import 'dart:io';

const verde = '\x1B[32m';
const vermelho = '\x1B[31m';
const azul = '\x1B[36m';
const amarelo = '\x1B[33m';
const reset = '\x1B[0m';
void iniciarJogo() {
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

  print('\nESCOLHA A DIFICULDADE');
  print('${verde}1 - Facil$reset');
  print('${amarelo}2 - Medio$reset');
  print('${vermelho}3 - Dificil$reset');

  int valorAcerto = 10;
  String dificuldade = 'Medio';

  while (true) {
    stdout.write('Escolha: ');
    final nivel = stdin.readLineSync()?.trim();

    if (nivel == null) return;

    if (nivel == '1') {
      valorAcerto = 5;
      dificuldade = 'Facil';
      break;
    } else if (nivel == '2') {
      break;
    } else if (nivel == '3') {
      valorAcerto = 20;
      dificuldade = 'Dificil';
      break;
    } else {
      print('Opcao invalida!');
    }
  }

  print('Dificuldade: $dificuldade');
  int pontos = 0;
  int acertos = 0;

  final perguntas = [
    [
      'Qual empresa criou o PlayStation?',
      'Microsoft',
      'Sony',
      'Nintendo',
      'Sega',
      'B',
    ],
    [
      'Qual empresa criou o Xbox?',
      'Sony',
      'Nintendo',
      'Microsoft',
      'Valve',
      'C',
    ],
    [
      'Qual personagem usa um bone vermelho?',
      'Mario',
      'Sonic',
      'Kratos',
      'Link',
      'A',
    ],
    [
      'Qual jogo possui Creepers?',
      'Fortnite',
      'GTA V',
      'Free Fire',
      'Minecraft',
      'D',
    ],
    [
      'Qual empresa desenvolveu GTA V?',
      'Ubisoft',
      'Rockstar Games',
      'EA',
      'Konami',
      'B',
    ],
    [
      'Qual jogo possui o personagem Kratos?',
      'God of War',
      'FIFA',
      'Minecraft',
      'Valorant',
      'A',
    ],
    [
      'Qual jogo foi desenvolvido pela Epic Games?',
      'GTA V',
      'Free Fire',
      'Fortnite',
      'Roblox',
      'C',
    ],
    [
      'Qual empresa criou o eFootball?',
      'EA',
      'Sony',
      'Rockstar',
      'Konami',
      'D',
    ],
    [
      'Qual personagem e um ourico azul?',
      'Mario',
      'Sonic',
      'Link',
      'Kirby',
      'B',
    ],
    [
      'Qual empresa publica Free Fire?',
      'Garena',
      'Nintendo',
      'Microsoft',
      'Valve',
      'A',
    ],
  ];

  perguntas.shuffle();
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
      print('${verde}Resposta correta! +10 pontos$reset');
      pontos += valorAcerto;
      acertos++;
    } else {
      print('${vermelho}Resposta errada! Alternativa correta: ${p[5]}$reset');
    }

    print('Pontuacao atual: $pontos');
  }

  print('\n====================================');
  print('          RESULTADO FINAL');
  print('====================================');
  print('Jogador: $nome');
  print('Acertos: $acertos');
  print('Erros: ${perguntas.length - acertos}');
  print('Pontuacao: $pontos/${perguntas.length * valorAcerto}');

  if (pontos == 100) {
    print('Classificacao: Gamer Lendario!');
  } else if (pontos >= 70) {
    print('Classificacao: Gamer Profissional!');
  } else if (pontos >= 50) {
    print('Classificacao: Gamer Intermediario!');
  } else {
    print('Classificacao: Gamer Iniciante!');
  }

  salvarPontuacao(nome, acertos * 10);
  print('Obrigado por jogar!');
}

void main() {
  while (true) {
    print('${azul}====================================$reset');
    print('${azul}       GAME QUIZ - DESAFIO GAMER$reset');
    print('${azul}====================================$reset');
    print('${verde}[1] Iniciar jogo$reset');
    print('${amarelo}[2] Ranking de jogadores$reset');
    print('${azul}[3] Regras do jogo$reset');
    print('${vermelho}[4] Sair$reset');
    print('${azul}====================================$reset');

    stdout.write('Escolha uma opcao: ');
    String? opcao = stdin.readLineSync();

    switch (opcao?.trim()) {
      case '1':
        iniciarJogo();
        break;

      case '2':
        mostrarRanking();
        break;

      case '3':
        print('\nREGRAS DO JOGO');
        print('O quiz possui 10 perguntas.');
        print('Responda com A, B, C ou D.');
        print('Facil: 5 pontos por acerto.');
        print('Medio: 10 pontos por acerto.');
        print('Dificil: 20 pontos por acerto.');
        print('Ranking baseado na quantidade de acertos.');
        break;
        

      case '4':
      case null:
        print('Obrigado por jogar!');
        return;

      default:
        print('Opcao invalida!');
    }
  }
}

void salvarPontuacao(String nome, int pontos) {
  final arquivo = File('ranking.txt');

  arquivo.writeAsStringSync('$nome|$pontos\n', mode: FileMode.append);
}

void mostrarRanking() {
  final arquivo = File('ranking.txt');

  print('\n====================================');
  print('       RANKING DE JOGADORES');
  print('====================================');

  if (!arquivo.existsSync()) {
    print('Nenhum jogador cadastrado ainda.');
    return;
  }

  final jogadores = arquivo
      .readAsLinesSync()
      .where((linha) => linha.contains('|'))
      .map((linha) => linha.split('|'))
      .where((dados) => dados.length == 2)
      .toList();

  jogadores.sort((a, b) => int.parse(b[1]).compareTo(int.parse(a[1])));

  for (int i = 0; i < jogadores.length; i++) {
    print('${i + 1} - ${jogadores[i][0]}: ${jogadores[i][1]} pontos');
  }
}
