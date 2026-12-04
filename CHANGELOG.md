# Changelog

Totes les millores de l'extensió `bcncheckpoint`. Format: [versió] – data.

## [1.6.1] – 2026-12-04

### Afegit
- Pictogrames `mon` (public), `feina` (work), `revelacio` (record_voice_over), `substancies` (medication), `flux` (filter_alt) i `hospital` (local_hospital), Material Symbols Rounded (Apache 2.0), en les cinc variants. Els fa servir l'estudi BCN Checkpoint+.

### Canviat
- `bcnFigura()` també reconeix els selectors amb `method: "update"` (canvien la versió i l'ordre de les categories alhora).
- El títol «Figura N. Títol» s'alinea al marge esquerre del gràfic (`xref: container`) i no a l'àrea de dibuix: amb etiquetes llargues a l'eix ja no se superposa a la barra d'eines.

## [1.6.0] – 2026-12-03

### Afegit
- **Figures identificables** (`bcnFigura()` a `bcncheckpoint-html.html`): els gràfics plotly creats amb `figura()` porten a dalt «Figura N. Títol (vista)» i la versió triada; el títol i el nom del PNG de la càmera canvien sols amb els botons i les pestanyes.
- L'opció triada dels botons i desplegables de plotly i la pestanya activa dels gràfics surten en blau fort amb lletra blanca (també en una captura de pantalla).

## [1.5.0] – 2026-12-02

### Afegit
- Pictogrames de proves i resultats (Material Symbols Rounded, Apache 2.0) en les cinc variants (-blau, -blanc, -clar, -cercle, -cercle-clar): `tira-rapida`, `serologia`, `pcr`, `pcr-finger`, `carrega-viral`, `arn`, `reactiu`, `infeccio-activa` i `taxa`. Els fa servir el quadre de comandament de VHC.

## [1.4.1] – 2026-11-29

### Afegit
- Pictograma `psicologia` (Material Design *Psychology*) en les cinc variants: -blau, -blanc, -clar, -cercle i -cercle-clar.

## [1.4.0] – 2026-11-29

### Afegit
- Documents en diversos idiomes: `bcn-navegacio` accepta `inici-text` (a més de `resum-text`) per traduir els botons de navegació.
- Selector d'idioma sota el menú: `.bcn-idiomes` (idioma actiu en blau, la resta com a enllaços).

## [1.3.1] – 2026-11-29

### Afegit
- Targetes amb pictograma: `.bcn-kpi-centre`, `.bcn-kpi-icona`, `.bcn-kpi-seccio`; títol i selector centrats (`.bcn-selector-titol`, `.bcn-selector-centre`).

## [1.3.0] – 2026-11-29

### Afegit
- `assets/icones/`: pictogrames (Material Design, Apache 2.0) en blau, blanc, clar i dins de cercle, per a presentacions i dashboards.
- `assets/bcncheckpoint-plantilla.pptx`: plantilla PowerPoint 16:9 per generar presentacions amb `officer` (R).
- `assets/logo-petit.png`: logo reduït per a taules i Excel.

## [1.2.0] – 2026-11-29

### Afegit
- Filtre `bcn-navegacio` (HTML): botons "Inici de secció" i "Resum anual" a cada subsecció.
- `bcncheckpoint-html.html`: els elements `.bcn-sota-menu` es col·loquen sota l'índex lateral; els gràfics es redimensionen en obrir pestanyes o desplegables.
- Estils `.bcn-nav`, `.bcn-sota-menu`, `.bcn-desplegable`, `.bcn-taula-cap` i `.bcn-taula-peu`.

## [1.1.0] – 2026-11-29

### Afegit
- Components de dashboard per a HTML: `.bcn-banner`, `.bcn-selector`, targetes enllaçables (`a.bcn-kpi`), `.bcn-kpi-inc`, pestanyes `.bcn-grafics`, estil de taules interactives DT i botons d'exportació, `.bcn-tornar`.

## [1.0.1] – 2026-11-29

### Canviat
- Plantilles d'exemple mogudes a `plantilles/`.

## [1.0.0] – 2026-11-28

### Afegit
- Formats Quarto: `bcncheckpoint-revealjs`, `bcncheckpoint-html`, `bcncheckpoint-typst` (PDF) i `bcncheckpoint-docx` (Word).
- Paleta corporativa només amb blaus, extreta del logo i de la web.
- Portades amb el logo en blanc (presentació, HTML, PDF) i capçalera amb logo (Word).
- Components: `.bcn-caixa`, `.bcn-caixa-cel`, `.bcn-xifra`, `.bcn-etiqueta`, `.bcn-kpis`/`.bcn-kpi`, `.bcn-seccio`, `.bcn-fosc`, `.bcn-final`, `.bcn-font`.
- Filtre Lua perquè caixes i xifres clau funcionin també en PDF i Word.
- Paletes per a gràfics: `estils/bcn_paleta.R` (ggplot2) i `estils/bcn_paleta.py` (matplotlib).
- Fonts Open Sans i Poppins (llicència OFL) incloses per al PDF.
