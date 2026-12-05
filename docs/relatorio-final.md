# BateBola — Relatório Final do Trabalho Prático

Versão de 05/12/2026.

## Identificação

Universidade Federal de Ouro Preto (UFOP) · ICEA · DECSI CSI405 – Gerência de Projetos de Software · Prof. Igor Muzetti Pereira · 2026/2 Trabalho Prático: sistema web para agendamento de quadras de tênis

| Integrante | Papel no projeto |
| --- | --- |
| Jasmin Andrade Cordeiro | Product Manager e Dev geral |
| Eduarda Gomes Camilo | UI/UX Designer |
| Guilherme Ferreira Freitas | Dev banco de dados / back-end |
| João Pedro Barbosa Lima | Dev geral (integração e qualidade) |
| Vitor Angelo dos Santos | Dev front-end |

**Repositório com o código-fonte:** [github.com/BateBola-Ufop/BateBola](https://github.com/BateBola-Ufop/BateBola) **Aplicação publicada:** [batebola-ufop.github.io/BateBola](https://batebola-ufop.github.io/BateBola/)

## 1. Introdução

Este relatório apresenta o planejamento e o acompanhamento do BateBola, uma aplicação web em Flutter para agendar quadras de tênis, desenvolvida entre 30/09 e 04/12/2026 por um grupo de 5 pessoas. O objetivo do trabalho foi aplicar os conceitos do Guia PMBOK para definir, organizar, estimar e acompanhar um projeto de software real, do documento de visão ao protótipo funcional.

**O problema.** Em muitos espaços esportivos, o aluguel de quadras é combinado por telefone, mensagem ou caderno. O cliente não sabe quais horários estão livres, e o proprietário perde tempo com atendimento, corre o risco de marcar duas pessoas no mesmo horário e não tem histórico confiável das locações.

**A solução.** Um sistema web com dois perfis:

- **Cliente**, sem conta: consulta as quadras e os horários livres e reserva 1 hora informando nome completo e telefone, com no máximo 2 horários por dia.
- **Proprietário**, com login: cadastra e gerencia as quadras, define quando ficam disponíveis, consulta os agendamentos e gera relatórios por período, com a identificação dos clientes.

A aplicação usa Flutter Web na interface, Supabase (PostgreSQL e autenticação) no banco e no login, e GitHub Pages na publicação.

**Organização do relatório.** A seção 2 traz as premissas e restrições. A seção 3 apresenta os sete artefatos pedidos no enunciado: visão, requisitos, EAP, cronograma, riscos, qualidade e custos. A seção 4 descreve como o projeto foi executado e controlado, incluindo o replanejamento de novembro. A seção 5 reúne a conclusão e as lições aprendidas.

## 2. Premissas e restrições

O enunciado permite que o grupo defina características do sistema, desde que registradas como premissas. As premissas P1–P9 e as restrições R1–R8 vêm do documento de visão (v1.2); P10–P13 foram definidas durante o desenvolvimento.

| ID | Premissa |
| --- | --- |
| P1 | Aplicação Flutter Web responsiva, acessada pelo navegador do celular ou do computador, sem publicação em lojas de aplicativos |
| P2 | Supabase e hospedagem disponíveis; plano gratuito suficiente no desenvolvimento |
| P3 | Um único espaço esportivo, com um proprietário e uma ou mais quadras |
| P4 | O cliente é identificado pelo telefone; o limite de 2 horários por dia é por telefone |
| P5 | Horários de 1 hora cheia, dentro do funcionamento definido pelo proprietário |
| P6 | Sem pagamento pelo sistema; o pagamento é combinado com o proprietário |
| P7 | A conta do proprietário é criada pela equipe; não há cadastro aberto de proprietários |
| P8 | O acesso à internet é responsabilidade dos usuários |
| P9 | 5 integrantes, 4 horas por dia útil cada |
| P10 | Não é possível reservar um horário que já passou |
| P11 | Reservas com até 30 dias de antecedência |
| P12 | O nome do cliente precisa ter nome e sobrenome |
| P13 | Quadras removidas são apenas desativadas, para preservar o histórico dos relatórios |

| ID | Restrição |
| --- | --- |
| R1 | Entrega até 06/12/2026, com protótipo funcional para a apresentação |
| R2 | Aplicação web em Flutter |
| R3 | No máximo 5 integrantes |
| R4 | Orçamento limitado: ferramentas gratuitas sempre que possível |
| R5 | O cliente não cria conta; informa só nome completo e telefone |
| R6 | Cada reserva tem 1 hora; no máximo 2 horários por dia por cliente |
| R7 | Só nome e telefone do cliente são coletados (LGPD) |
| R8 | Código no GitHub, com link neste relatório |

> P10–P13 já estão implementadas nas regras do banco. Se o grupo aprovar o pagamento simulado ou o convite de jogadores (#73), P6 e R7 mudam aqui.

## 3. Artefatos do projeto

Cada subseção resume um artefato; a versão completa está no documento indicado, nesta mesma pasta `docs/`.

### 3.1 Documento de visão

Define o problema, os dois perfis de usuário, a perspectiva do produto, as premissas e restrições e a licença MIT. Versão 1.2 de 28/10/2026.

> **Documento completo:** [visao.md](visao.md), seções 1 a 3.

### 3.2 Documento de requisitos

11 requisitos funcionais (RF01–RF06 do cliente, RF07–RF11 do proprietário), 10 histórias de usuário no escopo (HU01–HU10), 8 cenários de teste (CT01–CT08) e 11 requisitos não funcionais (RNF01–RNF11). As histórias HU11–HU40 foram levantadas, mas ficaram fora do escopo desta versão.

> **Documento completo:** [visao.md](visao.md), seções 4 e 5.

### 3.3 Estrutura Analítica do Projeto (EAP)

7 entregas e 26 pacotes de trabalho. No GitHub, cada entrega virou um épico, e os pacotes foram divididos em 65 tasks de até 2 dias.

1. Gerenciamento do projeto
   1. Kickoff e premissas
   2. Documento de visão
   3. Documento de requisitos
   4. EAP
   5. Cronograma
   6. Planilha de custos
   7. Plano de riscos
   8. Plano de qualidade
   9. Organização do GitHub e replanejamento
2. Projeto do sistema
   1. Fluxos, guia visual e protótipo das telas
   2. Modelagem do banco de dados
   3. Configuração do ambiente (Flutter, Supabase, CI e publicação)
3. Módulo do proprietário
   1. Login
   2. Cadastro e gerenciamento de quadras
   3. Horários de funcionamento
4. Módulo do cliente
   1. Consulta de quadras
   2. Consulta de horários
   3. Reserva de 1 hora
   4. Regra de 2 horários por dia
5. Consultas e relatórios do proprietário
   1. Consulta de agendamentos
   2. Relatório por período
6. Testes e qualidade
   1. Testes automatizados e funcionais
   2. Correção de defeitos
   3. Publicação
7. Encerramento
   1. Relatório final
   2. Revisão e .zip

> **Diagrama e dicionário:** [eap.md](eap.md).

### 3.4 Cronograma

Planejamento híbrido: marcos e escopo fixos, com acompanhamento semanal. O cronograma original previa o protótipo em 17/11; em 24/11 ele foi replanejado, com desenvolvimento em paralelo e o M2 em 02/12. A linha de base original ficou salva no GanttProject para comparar planejado e realizado.

| Marco | Linha de base | Replanejado |
| --- | --- | --- |
| M1 – Planejamento concluído | 23/10 | 23/10 (cumprido) |
| M2 – Protótipo funcional | 17/11 | 02/12 |
| M3 – Entrega no Moodle | 04/12 | 04/12 (prazo final 06/12) |

> **Documento completo:** [cronograma.md](cronograma.md). **A completar pelo grupo:** imagem do Gantt replanejado (linha de base × realizado, T52).

### 3.5 Plano de gerenciamento de riscos

10 riscos em 6 categorias, com probabilidade, impacto, resposta, responsável e sinal de alerta. O mais grave é o R02 (integração Flutter e Supabase, crítico); R01, R03, R04 e R05 são altos. Valor monetário esperado de R$ 4.617,53, acima da reserva de R$ 3.387,02.

> **Documento completo:** [riscos.md](riscos.md).

### 3.6 Plano de gerenciamento da qualidade

12 métricas do produto e 8 do processo, cada uma com meta, forma de medir e responsável; atividades de garantia e de controle da qualidade; classificação de defeitos e critérios de aceitação do M2 e do M3.

> **Documento completo:** [qualidade.md](qualidade.md).

### 3.7 Planilha de custos

Estimativa bottom-up a partir das horas do cronograma: R$ 33.870,23 de subtotal, R$ 3.387,02 de reserva de contingência (10%) e R$ 37.257,25 no total. O controle usa valor agregado (PV, EV, AC, CPI) por fase.

> **Documento completo:** [custos.md](custos.md), revisado com os papéis atuais da equipe. **A completar pelo grupo:** horas reais.

## 4. Execução e controle do projeto

### 4.1 Organização do trabalho no GitHub

A EAP foi levada para o GitHub: 7 épicos (um por entrega), 65 tasks como sub-issues, milestones para o M2 e o M3, e um quadro de projeto com os campos Papel, Estimativa, Horas reais, Pacote EAP e Iteração semanal. Cada task traz o critério de pronto, o rastreio para requisitos e riscos e, quando atende um item do enunciado, o requisito citado na descrição. Labels marcam o caminho crítico, os riscos e as tasks candidatas a corte.

A branch principal foi protegida: todo código entra por pull request com revisão de outra pessoa, seguindo as regras do `CONTRIBUTING.md` (Definition of Ready e Definition of Done).

### 4.2 Papéis

O plano original usava 5 papéis genéricos (gerente, analista, dois desenvolvedores, designer e testador). Em novembro, a equipe passou para papéis ligados ao trabalho de desenvolvimento: Product Manager, UI/UX Designer, Dev banco de dados / back-end, Dev geral (integração e qualidade) e Dev front-end. O papel de testador foi dividido entre o Dev geral (testes automatizados) e a Designer (testes manuais e com usuários).

### 4.3 Replanejamento de 24/11

Na data do M2 original (17/11), o desenvolvimento ainda não tinha começado. O grupo replanejou o cronograma:

- **Situação:** backlog de 235 h para 180 h de capacidade até 04/12, incluindo a reserva.
- **Decisão:** manter o escopo completo, usar a reserva e o fim de semana de 05 e 06/12, e deixar 2 tasks marcadas como plano B de corte.
- **Novas datas:** M2 em 02/12 e M3 em 04/12, com desenvolvimento em paralelo usando dados simulados.
- **Linha de base:** a original foi preservada no GanttProject para a análise de desvio.

### 4.4 Controle de mudanças

Toda funcionalidade nova passou por solicitação de mudança, com impacto em horas, prazo, requisitos e riscos (risco R10):

| Solicitação | Impacto estimado | Situação |
| --- | --- | --- |
| Link de convite para informar os jogadores (#73) | 11–12 h; muda R7 e traz parte das HU23 e HU27 | Em análise |
| Pagamento simulado | 10–11 h; muda P6 e traz a HU17 | Em análise |
| Telas sociais do protótipo (perfil, seguidores, notificações) | Fora do escopo do enunciado | Adiadas para a versão 2 |

### 4.5 Comunicação e partes interessadas

| Parte interessada | Interesse | Como foi envolvida |
| --- | --- | --- |
| Professor | Aplicação dos conceitos do PMBOK e protótipo funcional | Verificação do TP (20 e 23/10), entregas no Moodle e apresentações (11 e 15/12) |
| Equipe | Divisão justa do trabalho e prazo viável | Reunião semanal, quadro do projeto, issues e revisão de PRs |
| Proprietário de quadra (usuário) | Agenda organizada e relatórios | Requisitos RF07–RF11 e teste com usuários |
| Cliente (usuário) | Reservar rápido, sem criar conta | Requisitos RF01–RF06, RNF04 e teste com usuários |

> **A completar pelo grupo:** canal de comunicação usado no dia a dia e como foram tratados os conflitos e a carga de trabalho na semana da Prova 2 (04/12).

### 4.6 Acompanhamento semanal

Cada semana fechou com uma ata: entregas, decisões, riscos revisados e ações por pessoa. A última, de 30/11 a 04/12, registra 25 PRs integrados à `main`, a integração com o Supabase concluída e 99 testes automatizados.

> **Ata:** [semana de 30/11 a 04/12 (T43)](atas/2026-11-30-a-12-04.md).

### 4.7 Situação do produto em 05/12

A versão **1.3.0** está publicada e ligada ao Supabase: os dados simulados ficaram só para desenvolvimento e testes. Entre 04 e 05/12 entraram 12 PRs (#93 a #104), e a `main` tem 99 testes automatizados passando.

| Parte | Situação |
| --- | --- |
| Lista de quadras, horários livres, reserva e confirmação (RF01–RF06) | Pronto, no Supabase (#98) |
| Login do proprietário e proteção da área restrita (T18, T19) | Pronto (#99) |
| Cadastro, edição, desativação e horários de funcionamento das quadras (RF07–RF09) | Pronto, no Supabase (#102) |
| Lista de agendamentos com filtros e relatório por período (RF10, RF11) | Pronto (#100) |
| Exportar o relatório em CSV (T33, opcional) | Pronto (#103) |
| Extras do protótipo: visão geral, detalhes do agendamento com WhatsApp e “Adicionar ao Google Agenda” | Prontos (#103) |
| Banco: tabelas, RLS, funções de reserva e de horários livres | Pronto no Supabase |
| CI (formato, análise e testes) e publicação automática no Pages | Pronto; o rodapé mostra a versão e o commit publicados |
| Cenários CT01–CT08 no site publicado e teste de compatibilidade (T36, T37) | **A completar pelo grupo** |

## 5. Conclusão e lições aprendidas

> **A escrever pelo grupo depois do M3.** O enunciado pede uma conclusão sobre os aprendizados, e as apresentações de 11 e 15/12 também cobram as lições aprendidas. O rascunho está em [Lições aprendidas (T46)](licoes-aprendidas.md); os dados vêm do quadro do projeto (Horas reais), da planilha de custos e do GanttProject.

### Planejado × realizado

| Indicador | Planejado | Realizado |
| --- | --- | --- |
| Data do M2 | 17/11 (original) · 02/12 (replanejado) | 03/12 com dados simulados; integração com o Supabase em 04/12 |
| Horas do backlog | 235 h |  |
| Desvio médio das estimativas por épico | até 25% |  |
| Cenários de teste aprovados | 8 de 8 | 99 testes automatizados passando; CT01–CT08: **a completar** (T36) |
| Defeitos encontrados / corrigidos | – |  |
| CPI e SPI no M3 | pelo menos 0,9 |  |

### Perguntas para o grupo

- [ ] Quais riscos do plano aconteceram de fato? As respostas planejadas funcionaram?
- [ ] Por que o desenvolvimento começou depois do previsto, e o que o replanejamento mudou na prática?
- [ ] As estimativas por três pontos ficaram perto das horas reais? Onde erramos mais?
- [ ] O que funcionou na organização pelo GitHub (épicos, revisão de PR, quadro) e o que atrapalhou?
- [ ] Como a troca de papéis afetou a divisão do trabalho?
- [ ] Que habilidades interpessoais (comunicação, conflitos, confiança) fizeram diferença?
- [ ] O que o grupo faria diferente num próximo projeto?
