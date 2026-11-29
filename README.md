# Plantilles Quarto · BCN Checkpoint

Extensió de Quarto amb la identitat visual de BCN Checkpoint (logo i paleta de blaus de la web).

## Contingut

```
_extensions/bcncheckpoint/   ← l'extensió (no cal tocar-la)
  _extension.yml              formats: revealjs, html, typst (PDF), docx
  bcncheckpoint-revealjs.scss estil de presentacions
  bcncheckpoint-html.scss     estil d'informes web
  typst-template.typ          plantilla d'informe PDF
  bcncheckpoint-reference.docx  document de referència per a Word
  title-slide.html / title-block.html  portades amb el logo
  bcncheckpoint.lua           caixes i xifres clau també al PDF i al Word
  assets/                     logo, logo blanc, isotip
  fonts/                      Open Sans i Poppins (OFL) per al PDF
estils/bcn_paleta.R           tema ggplot2 + escales de color
estils/bcn_paleta.py          estil matplotlib
plantilles/presentacio.qmd    plantilla de presentació
plantilles/informe.qmd        plantilla d'informe (HTML + PDF + Word)
```

## Instal·lació

En un projecte nou (repositori públic):

```bash
quarto add AlbertDalmau/BCNChekpoint
```

Per actualitzar a la darrera versió:

```bash
quarto update AlbertDalmau/BCNChekpoint
```

Si el repositori és privat: `git clone` i copia `_extensions/` (i `estils/`) al projecte.

## Ús

Copia la plantilla que necessitis de `plantilles/` a la carpeta del producte i, al YAML del document, posa:

| Volem…             | `format:`                 | Renderitzar                                   |
|--------------------|---------------------------|-----------------------------------------------|
| Presentació        | `bcncheckpoint-revealjs`  | `quarto render presentacio.qmd`               |
| Informe web        | `bcncheckpoint-html`      | `quarto render informe.qmd --to bcncheckpoint-html` |
| Informe PDF        | `bcncheckpoint-typst`     | `quarto render informe.qmd --to bcncheckpoint-typst` |
| Informe Word       | `bcncheckpoint-docx`      | `quarto render informe.qmd --to bcncheckpoint-docx` |

Requereix Quarto ≥ 1.4 (provat amb 1.11). El PDF es genera amb Typst (inclòs a Quarto, no cal LaTeX).

## Paleta (només blaus)

| Nom            | Hex       | Ús                                  |
|----------------|-----------|-------------------------------------|
| blau           | `#0533CD` | Logo, títols, color principal       |
| blau-fosc      | `#021F80` | Subtítols, fons de diapositives fosques |
| blau-menu      | `#4E6ECC` | Franja (barra de menú de la web)    |
| blau-cel       | `#42A7D6` | Franja (bàner de la web), accents   |
| blau-enllaç    | `#2EA3F2` | Enllaços                            |
| blau-clar      | `#DCE4FB` | Fons de caixes, línies sota títols  |
| blau-pal       | `#F2F5FE` | Fons molt suau, files alternes      |
| text / gris    | `#333333` / `#666666` | Text principal / secundari |

Tipografia: **Poppins** (títols, geomètrica com el logo) i **Open Sans** (text, la de la web).

## Components

**Presentacions**

- `## Títol {.bcn-seccio background-color="#0533CD"}`: separador de secció
- `## Títol {.bcn-fosc background-color="#021F80"}`: diapositiva destacada en fons fosc
- `## Gràcies {.bcn-final background-color="#0533CD"}`: tancament
- `[87%]{.bcn-xifra}` + `[etiqueta]{.bcn-etiqueta}`: xifra clau
- `::: {.bcn-caixa}` / `::: {.bcn-caixa-cel}`: caixa destacada
- `[Font: …]{.bcn-font}`: nota de font a peu de diapositiva

**Informes**

- `::: {.bcn-caixa}` / `::: {.bcn-caixa-cel}`: funcionen en HTML, PDF i Word
- KPI en HTML i Word: `::: {.bcn-kpis}` amb `::: {.bcn-kpi}` a dins (veure `informe.qmd`). Al Word es converteixen en una taula d'una fila
- KPI en PDF: `bcn-kpi("87%", "retenció")` dins d'un bloc ```` ```{=typst} ````

**Gràfics**

- R: `source("estils/bcn_paleta.R")` i després `+ theme_bcn() + scale_fill_bcn()`
- Python: `from estils.bcn_paleta import aplica_estil_bcn; aplica_estil_bcn()`

## Notes

- **Word:** els estils (Títol, Encapçalament 1–3, Taula, «BCN Caixa», «BCN Caixa Cel», «BCN Xifra»…) són al document de referència i es poden editar des de Word. En obrir l'informe, Word demana actualitzar l'índex: digues que sí. Perquè es vegi igual cal tenir instal·lades Open Sans i Poppins (les trobaràs a `_extensions/bcncheckpoint/fonts/`). Si no hi són, Word en posa unes altres.

- Les fonts web es carreguen de Google Fonts. Si no hi ha connexió es fa servir Helvetica/Arial.
- En renderitzar el PDF, Quarto copia `logo.png` i `logo-blanc.png` a la carpeta del document. És normal.
