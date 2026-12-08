<!-- padrao-phaiolli:inicio (bloco igual em todos os repositorios da conta Phaiolli; mude no phaiolli-repositorio-padrao e sincronize) -->
# Padrão Phaiolli

## Regras
- A branch principal (`main`) só recebe PR com os checks verdes. Eu mesmo faço o merge; não há segundo revisor.
- Branch: `tipo/numero-da-issue-descricao-curta` (`feature/`, `fix/`, `docs/`, `chore/`). Sem issue, `tipo/descricao-curta`. Nome automático do Orca (`Phaiolli/...`) serve para exploração; renomeie antes de abrir o PR.
- Commits no padrão Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`).
- Todo PR usa o template do repositório: o que mudou, por quê, como testar, riscos.
- Spec curta antes de funcionalidade nova, em `docs/specs/`. Decisão de arquitetura vira ADR em `docs/adr/`.
- Projeto pessoal pode experimentar biblioteca ou abordagem nova, desde que um ADR curto diga por quê.
- Nada de código, dado ou segredo da Monstra aqui. São contas separadas.
- Segredos só em `.env`, fora do git. `.env.example` lista as variáveis sem valores.

## Projeto novo
- Nasce do repositório modelo `Phaiolli/phaiolli-repositorio-padrao`, sempre pelo comando `novo-repo NOME` (cria a partir do modelo e já protege a `main`). Nunca `gh repo create` direto.
- Stack preferida: Next.js + TypeScript estrito + Tailwind no frontend; FastAPI + `uv` + `structlog` no backend; Supabase no banco, com schema só por migration.

## Definição de pronto
- Testes passando, lint e tipos sem erro, mostrados na resposta.
- PR aberto com a descrição preenchida. O merge é meu.

## Worktree
- `scripts/setup-worktree.sh` prepara a worktree (copia `.env`, instala dependências). Passo exclusivo deste projeto vai em `scripts/setup-project.sh`.
<!-- padrao-phaiolli:fim -->

# Este projeto

## O que é
Uma ou duas frases: para que serve e quem usa.

## Comandos
- Instalar: `...`
- Rodar local: `...`
- Testes: `...`
- Lint e tipos: `...`

## Estrutura
Onde fica cada coisa importante.

## Cuidados deste projeto
O que já deu problema aqui e não pode se repetir.
