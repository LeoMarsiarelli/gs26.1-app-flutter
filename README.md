# AgroOrbital Flutter — Cross-Platform App

> **Global Solution 2026.1 — FIAP Sistemas de Informação 3SIR**
> Disciplina: Desenvolvimento Cross Platform
> Professor: Heider Pinholi Lopes
> Aluno: Leonardo — RM 555366
## Sobre o app

Aplicativo Flutter **AgroOrbital** — versão cross-platform (Android + iOS) da plataforma de monitoramento agrícola por satélite. Faz parte do projeto AgroOrbital da Global Solution 2026.1 (tema **SPACE CONNECT** / Indústria Espacial).

A plataforma conecta o pequeno produtor rural brasileiro a dados orbitais públicos (CBERS-4A, Sentinel-2, Landsat 9, MODIS) para prevenir perdas climáticas e garantir conformidade ambiental conforme a Resolução CMN nº 5.268/2025, que torna a comprovação por satélite obrigatória no crédito rural a partir de janeiro de 2027.

## Stack

- **Flutter 3.19+** / **Dart 3.3+**
- **Material 3**
- **Navigator** nativo do Flutter (named routes via `onGenerateRoute`)
- **Sem dependências externas** além do SDK e `cupertino_icons` — minimiza risco de problemas de versão

## Fluxo de telas

```
┌─────────┐   ┌─────────┐   ┌──────────┐   ┌──────────────┐   ┌──────────────────┐
│ Splash  │ ▶ │  Intro  │ ▶ │   Home   │ ▶ │ Propriedades │ ▶ │ Detalhe          │
│ (logo)  │   │(PageView│   │Dashboard │   │ (filtro UF)  │   │ Propriedade      │
│         │   │ 3 pags) │   │   KPIs   │   │              │   │ (+ alertas dela) │
└─────────┘   └─────────┘   └─────┬────┘   └──────────────┘   └──────────────────┘
                                  │
                                  ▼
                            ┌──────────┐
                            │ Alertas  │
                            │ (filtro  │
                            │  sev.)   │
                            └──────────┘
```

**6 telas no total** — atende com folga ao mínimo de 4 telas (Splash e Intro não contam, mais 4 internas):

1. **Splash** — logo + nome + gradiente (atende item 1, 0,5pt)
2. **Intro** — 3 páginas com PageView, botões "Voltar" e "Avançar" (atende item 2, 1,0pt)
3. **Home / Dashboard** — KPIs em cards (Propriedades, Satélites, Alertas, Críticos) + botões de navegação
4. **Propriedades** — `ListView.separated` com `FilterChip` para filtrar por UF
5. **Detalhe da Propriedade** — dados + lista de alertas dessa propriedade (rota com argumento `int`)
6. **Alertas** — todos os alertas com filtro por severidade mínima (1 a 5)

## Estrutura do projeto

```
lib/
├── main.dart                       ← entry point
├── app.dart                        ← MaterialApp + onGenerateRoute
├── data/
│   ├── models.dart                ← Produtor, Propriedade, Satelite, Alerta, TipoAlerta
│   └── mock_repository.dart       ← dados em memória + métodos de filtro
├── theme/
│   ├── app_colors.dart            ← paleta OrbitalBlue + AgroGreen
│   └── app_theme.dart             ← ThemeData Material 3
├── navigation/
│   └── routes.dart                ← constantes de rotas nomeadas
├── widgets/                       ← componentes reutilizáveis (atende item 7)
│   ├── kpi_card.dart
│   ├── severity_badge.dart
│   ├── propriedade_card.dart
│   └── alerta_card.dart
└── screens/
    ├── splash_screen.dart
    ├── intro_screen.dart
    ├── home_screen.dart
    ├── propriedades_screen.dart
    ├── detalhe_propriedade_screen.dart
    └── alertas_screen.dart
```

**17 arquivos Dart** organizados em 5 pacotes funcionais.

## Como executar

### Pré-requisitos
- **Flutter SDK 3.19 ou superior** ([instalação](https://docs.flutter.dev/get-started/install))
- **Android Studio** (com Android SDK) e/ou **Xcode** (Mac, para iOS)
- Um dispositivo Android (API 24+) ou iOS conectado, ou um emulador/simulador rodando

### Passo a passo

1. **Extrair o ZIP** em uma pasta de sua escolha (sem espaços ou acentos no caminho).

2. **Gerar os artefatos das plataformas** (esta etapa cria as pastas `android/`, `ios/`, etc. que não foram incluídas no ZIP):

   ```bash
   cd agroorbital_flutter
   flutter create .
   ```

   > Esse comando é seguro — só cria os arquivos das plataformas que estiverem faltando, sem mexer no `lib/`, `pubspec.yaml`, README ou nada já existente. É a forma oficial recomendada pelo time do Flutter para "reidratar" um projeto.

3. **Baixar as dependências:**

   ```bash
   flutter pub get
   ```

4. **Verificar o ambiente** (opcional, mas útil):

   ```bash
   flutter doctor
   flutter devices
   ```

5. **Rodar o app:**

   ```bash
   flutter run
   ```

   Se houver mais de um dispositivo/emulador, o Flutter pergunta qual usar.

### Pelo Android Studio / IntelliJ

1. **File → Open** → selecione a pasta `agroorbital_flutter`
2. Aguarde o pub get automático
3. Selecione um dispositivo no dropdown
4. Clique em **Run** (▶) ou aperte **Shift+F10**

### Pelo VS Code

1. **File → Open Folder** → selecione `agroorbital_flutter`
2. Instale a extensão **Flutter** se ainda não tiver
3. Abra `lib/main.dart`
4. Aperte **F5** ou clique em "Run and Debug"

## Componentes Compose pedidos pela rubrica

O briefing pede: "Column, Row, Card, ListView e Scaffold" (terminologia Compose, equivalentes em Flutter). Todos foram usados intensamente:

| Componente Flutter | Uso |
|---|---|
| `Scaffold` | Todas as telas (Splash, Intro, Home, Propriedades, Detalhe, Alertas) |
| `Column` | Layout principal de quase todas as telas |
| `Row` | KPIs lado a lado, info-chips, headers de cards |
| `Card` | KpiCard, PropriedadeCard, AlertaCard, card "Sobre o projeto" |
| `ListView` / `ListView.builder` / `ListView.separated` | Home (rolagem), Propriedades, Alertas, Detalhe |
| `PageView` | Tela de Introdução com 3 páginas |
| `FilterChip` | Filtros de UF e severidade |
| `AppBar` | TopBar de todas as telas internas |
| `ElevatedButton` / `OutlinedButton` / `TextButton` | Navegação e ações |
| `Icon` | Ícones em todos os elementos visuais |
| `AnimatedContainer` | Indicadores de página na Intro |

## Interações com o usuário (item 5 da rubrica)

- **Navegação** entre 6 telas com Navigator nativo + named routes
- **Filtro por UF** na tela de Propriedades (FilterChip)
- **Filtro por severidade mínima** na tela de Alertas (FilterChip 1–5)
- **PageView** com avançar/voltar e indicadores na Intro
- **Pular intro** com botão na top bar
- **Card clicável** abre a tela de detalhe da propriedade (passa argumento via `pushNamed`)
- **Botão de notificações** no AppBar da Home leva direto para Alertas

## Dados mockados

Em `data/mock_repository.dart`, mantém coerência com o backend Spring Boot (Disciplina 2) e o app Android (Disciplina 4):

- **4 Produtores** (João, Maria, Pedro, Ana)
- **4 Satélites** (CBERS-4A, Sentinel-2, Landsat 9, MODIS)
- **6 Propriedades** (Vale do Ribeira/SP e Adrianópolis/PR — duas UFs pra demonstrar o filtro)
- **8 Alertas** (severidades variadas de 1 a 5, tipos diferentes)

Métodos públicos no repositório:
- `propriedadesPorUf(uf)` — filtra propriedades
- `propriedadePorId(id)` — busca individual
- `alertasPorPropriedade(propriedadeId)` — alertas de uma propriedade
- `alertasPorSeveridadeMinima(min)` — filtro de severidade
- `ufsDisponiveis()` — lista de UFs para os chips
- Getters de KPI: `totalPropriedades`, `totalSatelites`, `totalAlertas`, `alertasCriticos`

## Boas práticas aplicadas (item 6 da rubrica)

- **Separação de responsabilidades** em pacotes (`data`, `theme`, `widgets`, `navigation`, `screens`)
- **Componentes reutilizáveis** (`KpiCard`, `SeverityBadge`, `PropriedadeCard`, `AlertaCard`) que aparecem em múltiplas telas
- **Tema centralizado** em `AppTheme.light` com paleta Material 3
- **Estados imutáveis** (`data class` no Models, `const` em widgets sempre que possível)
- **Estado reativo** com `setState` + `StatefulWidget` onde necessário (Intro, Propriedades, Alertas)
- **Nomes em português** alinhados ao domínio (Produtor, Propriedade, Alerta, Satelite)
- **`const constructors`** usados em todas as widgets para otimização
- **`super.key`** em todos os widgets (sintaxe Dart 2.17+)
- **Lints** ativados via `flutter_lints` no `pubspec.yaml`

## Próximos passos (pós-GS)

- Integração real com a API REST do backend Spring Boot (Disciplina 2) via `http` ou `dio`
- Persistência offline com `sqflite` ou `drift`
- Notificações push via `firebase_messaging`
- Mapas interativos com `flutter_map` (OpenStreetMap) para visualizar polígonos das propriedades
- Autenticação OAuth2 com `flutter_appauth`
- Testes de widget e integração

## Solução de problemas

### "Could not find a file named pubspec.yaml" ou "Target file not found"
Você precisa rodar `flutter create .` dentro da pasta `agroorbital_flutter` antes do primeiro run, conforme o passo 2 acima.

### Erros de compilação na primeira vez
Rode `flutter clean && flutter pub get` e tente de novo.

### `withOpacity` aparece com risco no editor
A partir do Flutter 3.27 essa API foi marcada como deprecated em favor de `withValues(alpha:)`. Para Flutter 3.19–3.26 continua funcionando normalmente — só aparece como warning, não como erro.

### Versão do Flutter
Para conferir: `flutter --version`. Se estiver abaixo de 3.19, atualize com `flutter upgrade`.
