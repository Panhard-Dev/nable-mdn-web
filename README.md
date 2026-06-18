# Nable MDN Web Docs Subset

Subset oficial do MDN Web Docs preparado para uso em RAG/funil da Nable.

Fonte upstream:

- Repositorio: https://github.com/mdn/content
- Commit: `8ede916a8af8537114db737b914cef1d721fda84`
- Site: https://developer.mozilla.org/en-US/docs/Web

## Conteudo Incluido

Este repo inclui apenas os caminhos pedidos:

- `files/en-us/web/html`
- `files/en-us/web/css`
- `files/en-us/web/javascript`
- `files/en-us/web/api`
- `files/en-us/web/http`
- `files/en-us/web/svg`
- `files/en-us/web/accessibility`
- `files/en-us/web/performance`
- `files/en-us/web/security`
- `files/en-us/learn_web_development`

Total atual: `12.104` arquivos Markdown.

## Licenca e Atribuicao

O conteudo vem do projeto MDN Web Docs.

- Prosa: CC-BY-SA 2.5
- Exemplos/snippets de codigo: CC0 ou MIT, conforme data/origem

Veja [MDN-LICENSE.md](./MDN-LICENSE.md). Ao redistribuir ou publicar derivados,
mantenha atribuicao ao MDN contributors/Mozilla e respeite ShareAlike quando
aplicavel.

## Uso na Nable

Recomendacao: indexar como funil separado, por exemplo:

```txt
nable-funil-mdn-web
```

Assim o ranking da Nable consegue controlar o peso de MDN sem misturar tudo nos
funis principais.

Categorias sugeridas:

```txt
mdn_web_reference
mdn_learn_tutorials
```

## Atualizacao

Para atualizar a partir do upstream, use:

```bash
./scripts/update-from-mdn.sh
```

Depois revise o diff, ajuste este README se a contagem mudar, e faca commit.
