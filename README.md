# PCP Concelho de Benavente

Sítio da Organização Concelhia de Benavente do PCP. É um sítio estático: não precisa de servidor nem de base de dados. Funciona no GitHub Pages.

## Como está organizado

| Pasta ou ficheiro | O que contém |
|---|---|
| `conteudo/*.json` | Todo o conteúdo do sítio (agenda, posições, moções, eleitos, contactos, redes, textos gerais) |
| `conteudo/textos/` | O texto completo das posições e moções, um ficheiro `.txt` por cada |
| `conteudo/programas/` | Programas eleitorais em PDF, e as páginas em imagem para leitura no sítio |
| `fotos/` | Fotografias da agenda, do Contigo, das posições e moções |
| `fotos/eleitos/` | Retratos dos eleitos (formato 4:5) |
| `src/` | O código do sítio, em três partes |
| `index.html` | Gerado a partir de `src/`. Não se edita à mão |
| `build.sh` | Junta as partes de `src/` em `index.html` |

O conteúdo nunca está no código. Para acrescentar ou corrigir alguma coisa, mexe-se apenas nos ficheiros de `conteudo/` e `fotos/`.

## Acrescentar conteúdo

### Agenda (`conteudo/agenda.json`)

```json
{
  "id": "magusto-cdu-barrosa-2026",
  "data": "2026-11-22",
  "hora": "13:00",
  "titulo": "Magusto da CDU",
  "tipo": "Convívio",
  "local": "Casa do Povo da Barrosa",
  "freguesia": "Barrosa",
  "foto": "fotos/magusto-cdu-barrosa-2026.jpg",
  "texto": "Texto curto. Parágrafos separados por uma linha em branco."
}
```

Tipos possíveis: `Convívio`, `Sessão e debate`, `Cultura`, `Reunião`, `Eleições`, `Acção e protesto`.

As iniciativas com data futura aparecem em "Próximas". As outras passam sozinhas para "Anteriores".

### Contigo (`conteudo/presencas.json`)

Campos: `id`, `titulo`, `data`, `local`, `foto`, `texto`.

### Posições (`conteudo/posicoes.json`)

Campos: `id`, `titulo`, `tipo`, `data`, `orgao`, `foto`, `legenda`, `texto`, `destaque`, `link`, `linkTexto`.

- `tipo`: `Comunicado`, `Nota de imprensa`, `Pergunta`, `Intervenção`, etc.
- `texto`: nome do ficheiro em `conteudo/textos/` (por exemplo `orcamento-municipal-para-2027.txt`).
- `link`: endereço externo, ou ligação interna a outro artigo (`#c-<id>` para uma posição, `#m-<id>` para uma moção).

### Moções (`conteudo/mocoes.json`)

Como as posições, com mais o campo `votacao`:

```json
"votacao": {
  "resultado": "Aprovada por unanimidade",
  "favor": ["CDU", "PS"],
  "contra": [],
  "abstencao": ["PSD"]
}
```

### Ficheiros de texto (`conteudo/textos/*.txt`)

- Parágrafos separados por uma linha em branco.
- Linhas começadas por `- ` são listas.
- Uma linha só com `---` separa o texto da assinatura.

### Fotografias

- Nome do ficheiro igual ao `id` do conteúdo, em minúsculas, sem acentos e com hífenes.
- JPG com cerca de 1200 px de largura.
- Nos retratos dos eleitos, usar o formato 4:5 com a cara na parte de cima.

### Novo mandato

Em `conteudo/site.json`:

1. Actualizar `mandato` (nome e data das eleições).
2. Acrescentar o mandato que terminou a `mandatosAnteriores`.
3. Acrescentar os novos programas a `programas`.

## Alterar o código

1. Editar os ficheiros em `src/`.
2. Correr `./build.sh`.
3. Publicar `index.html` juntamente com as alterações.

## Ver o sítio no computador

O sítio carrega os ficheiros JSON, por isso não abre com duplo clique. Na pasta do sítio, corre:

```sh
python3 -m http.server 8000
```

Depois abre http://localhost:8000 no navegador.
