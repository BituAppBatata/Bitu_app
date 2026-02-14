# bitu.com - Biblioteca de Jogos

Um app Flutter para gerenciar uma biblioteca de jogos com suporte a múltiplas plataformas (PlayStation, Xbox, Nintendo, Rockstar).

## Recursos

- 🎮 Splash screen animado com efeito de explosão
- 📱 Interface responsiva com tema escuro
- 🔍 Busca de jogos
- ☁️ Integração com nuvem (10TB)
- 🎯 Navegação por plataformas

## Como executar localmente

### Pré-requisitos
- Flutter SDK instalado
- Dart SDK (incluído no Flutter)

### Passos

1. Clone o repositório:
```bash
git clone <seu-repositorio>
cd bitu_app
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute em desenvolvimento:
```bash
flutter run -d web
```

4. Para build de produção:
```bash
flutter build web --release
```

## Deploy na Vercel

O projeto está configurado para deploy automático na Vercel.

```bash
vercel --prod
```

## Estrutura do Projeto

```
bitu_app/
├── lib/
│   └── main.dart          # Código principal do app
├── pubspec.yaml           # Dependências do Flutter
├── vercel.json            # Configuração para Vercel
└── README.md              # Este arquivo
```

## Tecnologias

- **Flutter**: Framework para desenvolvimento mobile e web
- **Dart**: Linguagem de programação
- **Vercel**: Plataforma de hospedagem

## Licença

MIT License

---

Desenvolvido com ❤️ usando Flutter
