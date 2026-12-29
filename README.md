# ai-skills

Minhas skills para o Claude Code e o Codex. As duas ferramentas leem os mesmos arquivos.

| Skill | O que faz | Claude Code | Codex |
|---|---|---|---|
| pente-fino | Compara o que foi feito com o que foi pedido e revisa arquitetura, código, segurança e dados | `/pente-fino` | `$pente-fino` |

## Instalar em um computador (uma vez)

Clone em uma pasta que não vai mudar de lugar. Troque `SEU-USUARIO` pelo seu usuário do GitHub.

**Windows (PowerShell)**

```powershell
cd $HOME\Documents
git clone https://github.com/SEU-USUARIO/ai-skills.git
cd ai-skills
powershell -ExecutionPolicy Bypass -File .\instalar.ps1
```

**Linux, macOS ou WSL**

```bash
git clone https://github.com/SEU-USUARIO/ai-skills.git ~/ai-skills
bash ~/ai-skills/instalar.sh
```

Depois, abra uma sessão nova do Claude Code ou do Codex.

O instalador cria atalhos em `~/.claude/skills` (Claude Code) e `~/.agents/skills` (Codex) que apontam para este repositório. Se mover a pasta do repositório, rode o instalador de novo.

## Atualizar

- **Mudou uma skill que já existia:** `git pull`.
- **Entrou uma skill nova:** `git pull` e rode o instalador de novo.

## Criar outra skill

1. Crie a pasta `skills/nome-da-skill/` (minúsculas e hífens).
2. Dentro dela, crie um `SKILL.md`:

   ```markdown
   ---
   name: nome-da-skill
   description: O que faz e quando usar.
   ---

   Instruções para a IA seguir.
   ```

3. Rode o instalador, teste e faça o commit.

No cabeçalho, use só `name` e `description` para funcionar igual nas duas ferramentas.
