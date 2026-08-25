# Calculadora de Rendimento — Propspeed® Brasil

Prévia pública da Calculadora de Rendimento em português, publicada no GitHub Pages
para conferência do time comercial e da Oceanmax enquanto a hospedagem do
`propspeed.com.br` não existe.

**Esta não é a versão de produção.** A versão que vale é o plugin WordPress em
`site-br/wordpress/plugin-propspeed-calculadora/`, que roda pelo shortcode
`[propspeed-calculadora]`. Esta página é o mesmo código de interface e o mesmo
modelo de cálculo, sem o WordPress do outro lado.

## O que difere da versão de produção

| | Prévia (esta página) | Produção (WordPress) |
|---|---|---|
| Modelo de rendimento | idêntico | idêntico |
| Interface e idiomas | idênticos | idênticos |
| Envio do formulário | **desligado** — mostra a tela de sucesso sem gravar nada | grava a estimativa e dispara os dois e-mails |
| Links de aplicadores, contato e política | âncoras vazias | páginas reais do site |
| Indexação | `noindex` | indexável |

O envio desligado é intencional: sem back-end, um formulário que parecesse
funcionar perderia lead de verdade. A própria página avisa isso no topo.

O `noindex` também é intencional — esta prévia não deve competir com o
`propspeed.com.br` no buscador nem aparecer como endereço oficial da marca.

## De onde vem o conteúdo

As tabelas de rendimento foram transcritas do bundle da calculadora oficial
(`calculator.propspeed.com`, chunk `440`, build de ago/2026) e conferidas contra
o resultado do original. Nenhum número é estimativa nossa. A lógica completa
está documentada em `site-br/logica-de-calculo.md`.

Ilustrações, fotos de produto e logo saem do banco global da Propspeed.

## Como regerar

A fonte é `../calculadora-br.html`. O `index.html` daqui é aquele arquivo com o
esqueleto HTML que uma página hospedada precisa — `<!doctype>`, `<head>` com
charset, viewport e metadados. Nada do conteúdo é alterado.

```bash
./gerar.sh
```

Depois: `git add -A && git commit && git push`. O GitHub Pages republica sozinho.

O `.nojekyll` impede o Jekyll de processar o diretório — o arquivo é um HTML
único de 5 MB com tudo embutido (fontes, SVG e fotos em base64), sem
dependência externa nenhuma.
