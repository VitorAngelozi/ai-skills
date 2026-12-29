---
name: pente-fino
description: Revisão completa do trabalho feito. Compara as mudanças no código com o que foi pedido na conversa e verifica arquitetura, bugs, segurança, dados e sobras. Use quando a pessoa pedir pente-fino, revisão geral, "confere tudo", "vê se está de acordo com o que pedi" ou "revisa antes de eu subir". Não use para corrigir um erro pontual nem para explicar código.
---

# Pente-fino

Revise o trabalho como alguém que vai responder por ele em produção. A pergunta principal é: **o que foi feito é o que a pessoa pediu, funciona e cabe bem neste projeto?**

Muitas vezes foi você mesmo que escreveu o código nesta conversa. Isso atrapalha, porque você tende a lembrar do que quis fazer e não do que ficou no arquivo. Por isso, releia os arquivos e o diff do zero e não trate nada como certo só porque foi dito antes.

## Limite: revisar não é corrigir

Durante a revisão, não altere arquivos, banco, dependências nem o estado do git (nada de commit, pull, checkout, stash ou reset). A pessoa precisa ver os problemas antes de decidir. Corrija só depois que ela escolher o que quer corrigir, a não ser que ela já tenha pedido "revisa e corrige".

## 1. Defina o alcance

Use o que a pessoa escreveu junto com o comando:

- **Nada:** revise as mudanças atuais.
- **Um arquivo, pasta ou funcionalidade:** revise aquilo e o que depende dele.
- **"tudo" ou "projeto":** revise o projeto. Comece pelas partes de maior risco (login e permissões, dinheiro, dados de clientes, integrações, tarefas em fila) e diga no final o que não chegou a olhar.

## 2. Monte a lista do que foi pedido

Percorra a conversa inteira e liste:

- o que a pessoa pediu, inclusive os detalhes ditos de passagem;
- as decisões tomadas, e o que ela recusou ou mudou de ideia (vale a última versão);
- as restrições ("não mexe em X", "tem que continuar funcionando Y").

Leia também as regras do projeto, se existirem: `CLAUDE.md`, `AGENTS.md`, `README`, documentos de planejamento.

Se a conversa for nova e não tiver a demanda, procure pistas no nome da branch, nos commits e nos documentos. Se ainda assim não der para saber, pergunte em uma frase o que a mudança deveria fazer. Não invente a demanda a partir do código: nesse caso o código sempre pareceria certo.

## 3. Veja o que mudou de verdade

Em um repositório git, olhe `git status`, `git diff`, `git diff --staged` e os arquivos novos ainda não rastreados, que não aparecem no diff. Se o trabalho já foi commitado, compare com a branch principal ou veja os commits ligados à conversa.

Leia os arquivos alterados inteiros, não só as linhas do diff. Depois procure quem usa o que mudou: rotas, telas, jobs, comandos, testes e outras chamadas. Muitos defeitos aparecem no arquivo que ninguém alterou.

## 4. Passe o pente

Use estes ângulos e aprofunde nos que importam para a mudança:

1. **Demanda:** cada item da lista foi feito, feito pela metade, esquecido ou feito diferente? Foi incluído algo que ninguém pediu?
2. **Funcionamento:** o que acontece com valor vazio, dado repetido, clique duplo, serviço externo fora do ar, erro no meio do processo?
3. **Arquitetura:** a mudança segue o padrão que o projeto já usa? A responsabilidade está no lugar certo? Duplica algo que já existe? Está mais complicada do que o problema exige?
4. **Segurança:** falta verificar login ou permissão? Alguém acessa dado de outro usuário trocando um ID? Em sistema com vários clientes (multi-tenant), toda consulta, job, cache e arquivo está separado por cliente? Há senha ou chave no código ou nos logs?
5. **Dados:** a migration funciona em uma tabela que já tem registros? Pode perder dado? Falta transação, índice ou regra de unicidade?
6. **Desempenho:** consulta dentro de loop (N+1), listagem sem limite, trabalho pesado dentro da requisição?
7. **Produção:** precisa de variável nova no `.env`, migration, build, fila reiniciada ou permissão de pasta? Isso está escrito em algum lugar?
8. **Sobras:** código morto, `dd()`, `console.log`, comentário antigo, arquivo temporário, dado de teste.

Avalie a arquitetura pelo tamanho e pela fase deste projeto. Sugerir camadas e padrões "de livro" que não resolvem um problema real também é um erro.

## 5. Confirme antes de afirmar

Alarme falso faz a pessoa gastar tempo e deixar de confiar na revisão. Para cada suspeita:

- aponte o arquivo e a linha;
- descreva a situação concreta em que dá errado;
- tente derrubar a própria suspeita: talvez um middleware, uma validação ou uma regra do banco já resolva;
- se não conseguir confirmar, descarte ou ponha em "Não consegui confirmar", nunca como fato.

Rode os testes, o lint e a checagem de tipos que o projeto já tiver, quando for seguro. **Antes de rodar testes, confira qual banco eles usam.** No Laravel, por exemplo, `RefreshDatabase` apaga as tabelas do banco configurado: veja `phpunit.xml` e `.env.testing`, e se há configuração em cache. Se o banco puder ser o real ou o de desenvolvimento, não rode e avise.

Nunca diga que testou algo que só leu. Se encontrar uma senha ou chave, diga onde ela está sem repetir o valor.

## 6. Entregue o relatório

Escreva no idioma da pessoa, em linguagem simples, dizendo o que cada problema causa na prática. Comece pelo veredito. Omita as seções vazias.

```markdown
# Pente-fino: <o que foi revisado>

**Veredito:** Pode subir | Corrigir antes de subir | Não está pronto
<uma ou duas frases com o motivo>

## Demanda
| O que foi pedido | Situação | Onde / observação |
|---|---|---|
| ... | Feito / Parcial / Faltou / Diferente | ... |

## Problemas

### 1. [Grave | Médio | Leve] <problema em uma frase>
- **Onde:** `caminho/arquivo.php:42`
- **O que acontece:** <situação concreta e consequência>
- **Como corrigir:** <sugestão curta>

## Arquitetura
<avaliação curta: o que está bem encaixado, o que mudaria e por quê>

## Não consegui confirmar
<suspeitas e como tirar a dúvida>

## O que verifiquei
<testes e comandos que rodou, com o resultado; o que só leu; o que ficou de fora>
```

Gravidade:

- **Grave:** perde ou vaza dados, quebra uma função principal, abre falha de segurança ou descumpre o pedido central.
- **Médio:** falha em situação menos comum ou vai atrapalhar a manutenção em breve.
- **Leve:** limpeza e clareza. Liste no máximo cinco, para não esconder o que importa.

Se não houver problema relevante, diga isso claramente e não invente achados para encher o relatório.

Termine perguntando quais itens a pessoa quer corrigir, citando os números. Depois de corrigir, revise de novo as partes alteradas, porque uma correção também pode quebrar outra coisa.
