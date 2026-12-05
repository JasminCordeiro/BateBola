# 🎾 BateBola

Sistema web para **agendamento de quadras de tênis**, feito em Flutter Web com Supabase.

Clientes consultam as quadras e reservam horários sem precisar criar conta. Proprietários fazem login para cadastrar quadras, acompanhar as reservas e gerar relatórios.

> Trabalho prático da disciplina **CSI405 – Gerência de Projetos de Software**
> Universidade Federal de Ouro Preto (UFOP) · ICEA/DECSI · 2026/2
> Prof. Igor Muzetti Pereira

🌐 **Aplicação publicada:** https://batebola-ufop.github.io/BateBola/
📄 **Relatório final:** [docs/relatorio-final.md](docs/relatorio-final.md) · **Toda a documentação:** [docs/](docs/README.md)

---

## 📌 Situação atual

| Parte | Situação |
|---|---|
| Telas do cliente: quadras, horários livres, reserva e confirmação | Prontas, ligadas ao Supabase |
| Login do proprietário e área restrita | Pronto |
| Painel do proprietário: cadastrar, editar, desativar e horários de funcionamento | Pronto, ligado ao Supabase |
| Agendamentos com filtros, relatório por período e exportação em CSV | Pronto |
| Visão geral, detalhes do agendamento e “Adicionar ao Google Agenda” | Pronto |
| Banco no Supabase: tabelas, regras de acesso (RLS) e funções de reserva e de horários livres | Pronto |

O rodapé da aplicação mostra a versão e o commit publicados (por exemplo `Versão 1.3.0 (a1b2c3d)`), para conferir o que está no ar.

---

## ✨ Funcionalidades

### Cliente (sem login)
- Consultar as quadras disponíveis
- Ver os horários livres de cada quadra por data
- Reservar um horário de **1 hora** informando **nome e telefone**
- Limite de **2 reservas por dia** por telefone

### Proprietário (com login)
- Entrar com e-mail e senha
- Cadastrar, editar e desativar quadras
- Definir os horários de funcionamento
- Consultar as reservas de cada quadra
- Gerar **relatório por período**, com as reservas e os clientes

---

## 🛠️ Tecnologias

| Camada | Ferramenta |
|---|---|
| Interface | [Flutter](https://flutter.dev) 3.50.1 (Web), Dart 3.14 |
| Rotas | `go_router`, com `#` na URL |
| Idioma, datas e máscaras | `intl` (pt-BR, horário de Brasília), `mask_text_input_formatter` |
| Banco de dados e login | [Supabase](https://supabase.com) (PostgreSQL + Auth), migrações pela Supabase CLI |
| CI e hospedagem | GitHub Actions e GitHub Pages |
| Protótipo | Figma |
| Cronograma | GanttProject |

---

## 📁 Estrutura

```
BateBola/
├── lib/
│   ├── main.dart
│   ├── app/            # app e rotas
│   ├── core/           # layout, tema, utilitários, widgets comuns e versão
│   └── features/
│       ├── agendamento/    # cliente: quadras, horários, reserva e confirmação
│       ├── quadras/        # proprietário: painel e formulário de quadras
│       ├── auth/           # proprietário: login
│       ├── painel/         # proprietário: agendamentos
│       └── relatorios/     # proprietário: relatório por período
├── supabase/
│   ├── migrations/     # tabelas, regras de acesso e funções
│   └── seeds/          # dados de exemplo
├── test/
├── docs/               # resumos dos entregáveis e guias
└── web/
```

---

## 🚀 Como rodar

> 🆕 **Primeira vez?** Siga o passo a passo em [`docs/primeira-execucao.md`](docs/primeira-execucao.md): instalação do Flutter, onde abrir a aplicação, como testar o PR de alguém e problemas comuns.

### Pré-requisitos
- Flutter **3.50.1** (canal stable, Dart 3.14), a versão fixada para todo o grupo. Confira com `flutter --version`; se estiver mais antigo, rode `flutter upgrade`
- `flutter doctor` com `[√]` em **Flutter** e **Chrome** (Android e Visual Studio não são necessários)
- Google Chrome
- Um projeto criado no [Supabase](https://supabase.com)

### 1. Clonar
```bash
git clone https://github.com/BateBola-Ufop/BateBola.git
cd BateBola
flutter pub get
```

### 2. Configurar o Supabase
1. No painel do Supabase, abra **SQL Editor**.
2. Rode, em ordem, os arquivos de `supabase/migrations/` (ou `npx supabase db push`, com a Supabase CLI ligada ao projeto).
3. (Opcional) Rode o `supabase/seeds/seed_v1.sql` para ter quadras de exemplo.
4. Em **Project Settings → Data API**, copie a **Project URL**; em **API Keys**, a chave **publishable** (antiga `anon`).

Sem as chaves, a aplicação abre do mesmo jeito, com os dados simulados.

### 3. Executar e testar
```bash
flutter run -d chrome \
  --dart-define=SUPABASE_URL=https://SEU-PROJETO.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=SUA_ANON_KEY
```

Para rodar as mesmas verificações do CI:

```bash
dart format --set-exit-if-changed lib test
flutter analyze
flutter test
```

> ⚠️ Nunca coloque a chave `service_role` no código nem no repositório. A aplicação web usa apenas a chave pública (`anon`).

---

## 🌐 Publicação

A publicação é automática: a cada merge no `main`, o workflow [`deploy.yml`](.github/workflows/deploy.yml) gera o build e publica no GitHub Pages. Também dá para rodar manualmente em **Actions → Publicação no GitHub Pages → Run workflow**.

Endereço: **https://batebola-ufop.github.io/BateBola/**

As chaves do Supabase ficam nos secrets do repositório (**Settings → Secrets and variables → Actions**): `SUPABASE_URL` e `SUPABASE_ANON_KEY`.

Para gerar o mesmo build na sua máquina:

```bash
flutter build web --base-href /BateBola/ \
  --dart-define=SUPABASE_URL=... \
  --dart-define=SUPABASE_ANON_KEY=...
```

> O `--base-href` precisa ser o nome do repositório, com as maiúsculas (`/BateBola/`), senão a página publicada abre em branco.

### Verificação automática (CI)

Em cada pull request, o workflow [`ci.yml`](.github/workflows/ci.yml) roda `dart format`, `flutter analyze` e `flutter test`. O PR só deve ser mergeado com a verificação verde.

---

## 🌿 Fluxo de trabalho

- As tarefas ficam nas [issues](https://github.com/BateBola-Ufop/BateBola/issues) e no [quadro do projeto](https://github.com/users/JasminCordeiro/projects/4).
- `main` é a versão publicada e só recebe código por pull request.
- Cada tarefa é feita em uma branch própria, com o ID da task: `feature/T27-funcao-reserva`, `fix/T39-limite-reservas` etc.
- Cada pull request é revisado por pelo menos uma pessoa antes do merge.

Padrão de commit:
```
feat(T26): adiciona tela de horários
fix(T39): corrige limite de 2 reservas por dia
docs(T50): registra decisões técnicas
```

As regras completas estão em [`CONTRIBUTING.md`](CONTRIBUTING.md).

---

## 📄 Documentação do projeto

Resumos dos entregáveis de gerência de projeto, em [`docs/`](docs/):

- [Visão e requisitos](docs/visao.md)
- [Decisões técnicas](docs/decisoes.md)
- [Equipe e papéis](docs/equipe.md)
- [Cronograma](docs/cronograma.md)
- [Custos](docs/custos.md)
- [Riscos](docs/riscos.md)
- Guias do código: [rotas](docs/rotas.md), [componentes](docs/componentes.md), [dados simulados](docs/dados-simulados.md), [idioma e datas](docs/idioma-e-datas.md) e [modelo do banco](docs/db/schema_bate_bola.md)

---

## 👥 Equipe

| Nome | Papel |
|---|---|
| Eduarda Gomes Camilo | UI/UX Designer |
| Guilherme Ferreira Freitas | Dev banco de dados / back-end |
| Jasmin Andrade Cordeiro | Product Manager e Dev geral |
| João Pedro Barbosa Lima | Dev geral (integração e qualidade) |
| Vitor Angelo dos Santos | Dev front-end |
