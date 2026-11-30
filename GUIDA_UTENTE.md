# Guida utente GeoNotes

Guida pratica alla sintassi Typst e alle funzioni esposte da GeoNotes 1.0.0. Il pacchetto è pensato principalmente per appunti universitari in italiano: nomi dei componenti, etichette generate e testo predefinito della copertina sono in italiano.

## 1. Come funziona un documento Typst

Typst combina testo normale e comandi. Il testo normale forma i paragrafi; `#` introduce un’espressione o una funzione; `$...$` compone la matematica; `=`, `==` e `===` creano titoli gerarchici. GeoNotes applica il suo stile al documento tramite una regola `show`.

La struttura minima è:

```typst
#import "@local/geonotes:1.0.0": *

#show: geonotes.with(
  titolo: "Geologia strutturale",
  sottotitolo: "Appunti delle lezioni",
  corso: "Scienze geologiche",
  autore: "Nome Cognome",
  anno: "2026/2027",
  tema: "Blu",
)

= Introduzione

Qui inizia il testo.
```

Metti gli import e `#show: geonotes.with(...)` all’inizio del file, prima dei titoli e del corpo. In Oleafly l’import locale funziona se il pacchetto è nel percorso `typst-packages/local/geonotes/1.0.0/` del progetto e i pacchetti del progetto sono abilitati. Per la versione pubblicata su Typst Universe, quando disponibile, l’import usa `@preview/geonotes:1.0.0` al posto di `@local/geonotes:1.0.0`.

> Se compare `unknown variable: definizione`, verifica che l’import includa `: *` oppure che importi esplicitamente `definizione`. La forma senza selettore importa il modulo come valore e non mette i singoli nomi nello scope.

Import selettivo alternativo:

```typst
#import "@local/geonotes:1.0.0": geonotes, definizione, formula, figura
```

## 2. Regole base di Typst

### Testo e formattazione inline

```typst
Testo normale, *grassetto*, _corsivo_, `codice`.
```

`*...*` dà enfasi in grassetto, `_..._` usa il corsivo e i backtick racchiudono codice inline. Per testo tipografico usa le virgolette dritte nel codice Typst: `"testo"`.

### Paragrafi e interruzioni

Una riga vuota separa i paragrafi. GeoNotes gestisce automaticamente interlinea, giustificazione e spazio tra paragrafi; non aggiungere righe vuote o comandi `\` per simulare spaziatura verticale.

```typst
Primo paragrafo.

Secondo paragrafo.

#pausa()

Paragrafo dopo uno spazio verticale extra.
```

`#pausa()` inserisce lo spazio extra configurato da `spazio-paragrafo-extra`. Il backslash singolo `\` in Typst significa interruzione di riga, non paragrafo vuoto.

### Titoli e struttura

```typst
= Capitolo
== Sezione
=== Sottosezione
==== Paragrafo di quarto livello
```

I titoli di livello 1 sono i capitoli; quelli inferiori formano sezioni e sottosezioni. Per impostazione predefinita viene numerato solo il livello 1. L’indice è generato automaticamente dai titoli. Non scrivere a mano numeri di capitolo nel testo dei titoli: lascia che GeoNotes li generi.

### Liste

```typst
- Primo elemento
- Secondo elemento
  - Sotto-elemento

+ Primo passaggio
+ Secondo passaggio

/ Termine: spiegazione del termine.
```

Usa `-` per elenchi puntati, `+` per elenchi numerati e `/` per liste descrittive. La resa tipografica viene armonizzata dal tema.

### Etichette e riferimenti incrociati

Le etichette Typst sono racchiuse tra parentesi angolari e devono essere uniche nel documento:

```typst
= Struttura della faglia <struttura-faglia>

Come descritto nella sezione @struttura-faglia, ...
```

Usa nomi semplici, senza spazi, per esempio `<fig-profilo-faglia>` o `<eq-mohr-coulomb>`. Riutilizzare un’etichetta crea riferimenti ambigui o errori. Per figure, formule e tabelle, passa l’etichetta al componente oppure aggiungila alla figura prodotta, come negli esempi seguenti.

## 3. Configurazione del documento

`geonotes.with(...)` accetta le opzioni del file `config.typ`. I dizionari annidati vengono uniti in profondità: puoi modificare una sola voce, per esempio `font.titoli`, lasciando intatte le altre.

### Metadati e copertina

Opzioni: `titolo`, `sottotitolo`, `autore`, `docente`, `corso`, `anno`, `istituzione`, `descrizione`, `copertina`, `retro-copertina-bianco`.

```typst
#show: geonotes.with(
  titolo: "Geologia strutturale",
  sottotitolo: "Appunti delle lezioni",
  autore: "Nome Cognome",
  docente: "Nome docente",
  corso: "Scienze geologiche",
  anno: "2026/2027",
  istituzione: "Università",
  descrizione: "Dispensa del corso",
  copertina: true,
  retro-copertina-bianco: true,
)
```

`autore` è usato come autore del PDF; se manca, GeoNotes usa `docente` come metadato autore. `retro-copertina-bianco: true` lascia il retro della copertina bianco e fa iniziare indice e testo su una pagina dispari. Per non avere la copertina imposta `copertina: false`.

### Pagina, margini, intestazioni e numeri

- `formato`: formato pagina; predefinito `"a4"`.
- `margini`: dizionario con `inside`, `outside`, `top`, `bottom`; valori predefiniti 25, 20, 22 e 23 mm.
- `numerazione`: `"outer"`, `"inner"`, `"center"` o `"none"`; `"outer"` colloca i numeri in basso a destra sulle pagine dispari e a sinistra sulle pari.
- `stile-numero-pagina`: stringa di numerazione Typst, predefinita `"1"`.
- `intestazione-pari`, `intestazione-dispari`: `"capitolo"`, `"titolo"`, `"sezione"` (solo opzione dispari) oppure `"none"`.
- `linea-intestazione`: mostra o nasconde il filetto sotto l’intestazione.
- `intestazione-capitolo`: se `false`, sopprime l’header sulla pagina di apertura di un capitolo.

Il testo dell’header usa il colore neutro secondario; il numero del capitolo e il filetto riprendono il tema principale. La configurazione pubblica attuale non offre un colore indipendente dedicato al testo dell’header.

### Lingua e tipografia

- `lingua` e `regione`: predefiniti `"it"` e `"IT"`.
- `dimensione-testo`: predefinita `11.5pt`.
- `font`: dizionario `testo`, `titoli`, `matematica`, `codice`.
- `interlinea`: fattore numerico (predefinito `1.3`) oppure lunghezza Typst.
- `spazio-paragrafi`: spazio fra paragrafi.
- `spazio-paragrafo-extra`: spazio inserito da `#pausa()`.
- `allineamento`: `true` per testo giustificato.
- `rientro`: rientro di prima riga; predefinito `0pt`.

```typst
#show: geonotes.with(
  dimensione-testo: 11pt,
  font: (testo: "Libertinus Serif", titoli: "Helvetica Neue"),
  interlinea: 1.3,
  spazio-paragrafi: 0.8em,
  rientro: 0pt,
)
```

I font devono essere disponibili nell’ambiente di compilazione. Se un font manca, Typst può sostituirlo o segnalare un warning: usa famiglie installate sul server Oleafly e sul computer di chi compilerà il documento.

### Capitoli, numerazione e indice

- `stile-capitolo`: `"capitolo"` (predefinito), `"numerato"` o `"nessuno"`.
- `nuova-pagina-capitolo`: `true` per iniziare un nuovo capitolo su una nuova pagina; `false` per continuare. Sono riconosciuti anche `"any"` e `"always"`.
- `apertura-capitolo`: `"editoriale"`, `"classica"` o `"compatta"`.
- `numerazione-per-capitolo`: collega la numerazione di definizioni, esempi, figure, tabelle e formule al capitolo.
- `profondita-numerazione`: livelli di titolo numerati (predefinito `1`).
- `spaziatura-titoli`: dizionario con spaziature `cap-sopra`, `cap-sotto`, `sez-sopra`, `sez-sotto`, `sottosez-sopra`, `sottosez-sotto`, `par-sopra`, `par-sotto`.
- `indice`: `"completo"`, `"sintetico"`, `"nessuno"` oppure un intero per la profondità.
- `profondita-indice`: livelli inclusi nell’indice (predefinito `3`).
- `stile-indice`: dizionario per dimensioni e spaziature dell’indice.

### Tema e colori

Colori predefiniti: `"Blu"`, `"Verde"`, `"Verde bosco"`, `"Rosso"`, `"Arancio"`, `"Giallo"`, `"Viola"`, `"Magenta"`, `"Porpora"`.

```typst
#show: geonotes.with(
  tema: "Verde bosco",
  monocromatico: false,
  colori: (
    definizione: "Blu",
    concetto: "Verde bosco",
    osservazione: "Arancio",
    attenzione: "Rosso",
    esempio: "Viola",
    approfondimento: "Magenta",
    riepilogo: "Porpora",
  ),
)
```

`tema` controlla il colore principale di titoli, accenti, numeri e filetti. `colori` personalizza separatamente ogni tipo di callout. `monocromatico: true` usa la palette calibrata per il bianco e nero. Per un colore personalizzato passa una triade `main`, `light`, `dark`, ad esempio:

```typst
#show: geonotes.with(
  tema: (main: rgb("#315B63"), light: rgb("#EEF4F4"), dark: rgb("#203E44")),
)
```

Lo stesso formato di colore personalizzato è accettato nelle voci di `colori` e nel parametro `colore` dei callout.

### Riquadri, figure, tabelle, note e bibliografia

- `riquadri`: `padding-x`, `padding-y`, `spessore-bordo`, `raggio`, `spazio-esterno`, `soglia-rottura`, `numerazione-definizioni`, `numerazione-esempi`.
- `spazio-figure` e `spazio-formule`: spazio verticale attorno a figure e formule.
- `tabelle`: `righe-alternate`, `padding-x`, `padding-y`.
- `note-pie`: `dimensione`, `interlinea`, `spazio-tra-note`, `distanza-testo`, `lunghezza-linea`, `spessore-linea`, `colore-linea`.
- `bibliografia`: `titolo` e `stile` Hayagriva (predefinito `"chicago-author-date"`).

Questi dizionari possono essere personalizzati per singole chiavi senza riscrivere gli altri valori.

## 4. Callout didattiche

Ogni callout si scrive con `#funzione[contenuto]`. I nomi sono in italiano e sono tutti esportati dal pacchetto.

```typst
#definizione(titolo: "Permeabilità")[
  Proprietà di un materiale che descrive la sua capacità di lasciar circolare un fluido.
]

#concetto(titolo: "Porosità") [Il rapporto tra volume dei vuoti e volume totale del materiale.]
#osservazione[La porosità da sola non garantisce la circolazione dell’acqua.]
#attenzione[Non confondere permeabilità e porosità.]
#esempio(titolo: "Arenaria") [Una roccia porosa e con pori interconnessi può essere permeabile.]
#approfondimento(titolo: "Fratture") [Le fratture possono aumentare la permeabilità secondaria.]
#riepilogo[Porosità = capacità di contenere; permeabilità = capacità di trasmettere.]
```

Opzioni disponibili:

- Tutte: `titolo`, `colore`.
- `definizione` ed `esempio`: anche `numerata` (`true`, `false` o `auto`).
- Se omesso, `numerata: auto` segue `riquadri.numerazione-definizioni` o `riquadri.numerazione-esempi`.
- `colore` sovrascrive per quella singola callout la palette predefinita o il tema assegnato in `colori`.

La soglia `riquadri.soglia-rottura` determina quando un riquadro molto alto può spezzarsi tra pagine. Non inserire interruzioni di pagina manuali dentro un callout salvo necessità.

## 5. Formule ed equazioni

Il testo matematico inline va tra `$...$`; per espressioni complesse usa la sintassi matematica Typst (`dot`, `times`, `frac`, `sqrt`, pedici con `_`, apici con `^`). Le equazioni a blocco si possono scrivere con la sintassi Typst nativa oppure con `#formula` per nome, etichetta e riferimento coerenti.

```typst
La legge di Hooke si scrive $ sigma = E dot epsilon $.

#formula(
  nome: [Legge di Hooke],
  etichetta: <legge-hooke>,
)[
  $ sigma = E dot epsilon $
]

La #rif-formula(<legge-hooke>) lega sforzo e deformazione.
```

Per ottenere anche il nome con `@legge-hooke[!]`, passa l'etichetta come parametro `etichetta:` nella chiamata, così GeoNotes può associarla al nome:

```typst
#formula(
  nome: [Legge di Hooke],
  etichetta: <legge-hooke>,
)[$ sigma = E dot epsilon $]
```

La forma abbreviata `#formula("Legge di Hooke")[$ ... $] <legge-hooke>` resta valida per mostrare il nome sopra l'equazione e creare il normale riferimento `@legge-hooke`, ma l'etichetta aggiunta dopo la chiamata non viene associata al nome; in quella forma `@legge-hooke[!]` può quindi mostrare solo il numero.

`formula` accetta `nome`, `numerata` (predefinito `true`), `etichetta` e `nota`. Con `numerata: false` la formula è senza numero. Le equazioni vengono numerate per capitolo quando `numerazione-per-capitolo` è attivo. `#rif-formula(<legge-hooke>)` è la funzione dedicata compatibile con i documenti esistenti.

## 6. Figure e immagini

Metti le immagini nel progetto e usa percorsi relativi al documento principale. Dai a ogni figura un’etichetta univoca.

```typst
#figura(
  image("figures/faglia.svg"),
  didascalia: [Sezione schematica di una faglia inversa.],
  larghezza: 80%,
  etichetta: <fig-faglia-inversa>,
)

Come mostra la @fig-faglia-inversa, ...
```

`figura` accetta `contenuto`, `didascalia`, `larghezza`, `allineamento`, `posizionamento`, `bordo`, `etichetta`. Se `larghezza` è `auto`, mantiene la dimensione del contenuto; puoi specificare percentuali o lunghezze Typst. `bordo: true` aggiunge una cornice leggera.

Per pannelli affiancati usa `figura-affiancata` oppure `griglia-figure`:

```typst
#figura-affiancata(
  (
    (contenuto: image("figures/faglia-diretta.svg"), didascalia: [Diretta]),
    (contenuto: image("figures/faglia-inversa.svg"), didascalia: [Inversa]),
  ),
  didascalia: [Confronto tra due cinematismi.],
  colonne: (1fr, 1fr),
  etichetta: <fig-confronto-faglie>,
)
```

`figura-affiancata` accetta `elementi`, `didascalia`, `colonne`, `spaziatura`, `etichette-lettere`, `posizionamento`, `etichetta`. Gli elementi possono essere contenuti (ad esempio `image(...)`) o dizionari con `contenuto` e, facoltativamente, `didascalia`. `griglia-figure` usa gli stessi elementi e accetta `colonne` (predefinito `2`), `didascalia`, `spaziatura`, `posizionamento`, `etichetta`.

## 7. Tabelle

Usa `#tabella` per tabelle con intestazione, righe alternate, didascalia e nota:

```typst
#tabella(
  intestazione: ([Litologia], [Permeabilità]),
  righe: (
    ([Argilla], [Bassa]),
    ([Sabbia], [Da media ad alta]),
  ),
  didascalia: [Classificazione qualitativa esemplificativa.],
  nota: [La permeabilità reale dipende anche da fratture e grado di saturazione.],
  etichetta: <tab-permeabilita>,
)

I dati della @tab-permeabilita sono indicativi.
```

`tabella` accetta `colonne`, `intestazione`, `righe`, `didascalia`, `allineamento`, `larghezza`, `righe-alternate`, `compatta`, `nota`, `posizionamento`, `etichetta`. Le righe sono tuple/array di celle e devono avere lo stesso numero di colonne dell’intestazione. Se `colonne` è omesso, GeoNotes divide lo spazio equamente; per default la prima colonna è allineata a sinistra e le successive al centro. Per layout molto particolari si può usare direttamente `#table(...)` di Typst.

## 8. Bibliografia e citazioni

Typst usa file `.bib` o fonti Hayagriva. Con un file BibTeX:

```typst
Nel testo si cita una fonte @rossi2024.

#bibliography("references.bib")
```

GeoNotes imposta stile e titolo della bibliografia tramite l’opzione `bibliografia`. È disponibile anche il wrapper `#bibliografia(fonte, titolo: auto, stile: auto, completa: false)`. `fonte` può essere il percorso del file, contenuto bibliografico già caricato oppure un elemento `#bibliography(...)` già costruito. Metti il file bibliografico nel progetto e verifica che ogni chiave citata (qui `rossi2024`) esista nel file.

## 9. Esempio completo essenziale

```typst
#import "@local/geonotes:1.0.0": *

#show: geonotes.with(
  titolo: "Geologia strutturale",
  sottotitolo: "Appunti delle lezioni",
  autore: "Nome Cognome",
  corso: "Scienze geologiche",
  anno: "2026/2027",
  tema: "Verde bosco",
  indice: "completo",
  copertina: true,
)

= Introduzione

Questo documento usa GeoNotes per mantenere coerenti impaginazione, titoli e riquadri.

#definizione(titolo: "Faglia") [
  Discontinuità nella roccia lungo la quale si è verificato uno spostamento relativo.
]

== Cinematica

#formula(nome: [Sforzo normale], etichetta: <sforzo-normale>)[
  $ sigma_n = F_n / A $
]

Si veda la #rif-formula(<sforzo-normale>).

#figura(
  image("figures/faglia.svg"),
  didascalia: [Schema della geometria della faglia.],
  etichetta: <fig-geometria-faglia>,
)
```

## 10. Errori frequenti e controlli

1. **`unknown variable: definizione`**: usa `#import "@local/geonotes:1.0.0": *` oppure un import selettivo che includa `definizione`.
2. **`package not found`**: controlla nome, versione e percorso. Per Oleafly verifica `typst-packages/local/geonotes/1.0.0/typst.toml` e che i pacchetti locali del progetto siano abilitati.
3. **Etichetta duplicata o riferimento irrisolto**: assegna a ogni `<label>` un nome unico e assicurati che il riferimento corrisponda esattamente.
4. **Immagine non trovata**: usa un percorso relativo corretto rispetto al file `.typ` principale e includi l’immagine nel progetto.
5. **Chiave di citazione sconosciuta**: controlla la chiave nel `.bib` e che il file passato a `bibliography` sia corretto.
6. **Font sconosciuto**: scegli un font presente nell’ambiente in cui compili.
7. **Comandi chiamati senza `#`**: testo come `definizione(...)` è normale testo; la chiamata Typst richiede `#definizione(...)`.
8. **Paragrafi spaziati con `\` ripetuti**: usa una riga vuota per separare paragrafi e `#pausa()` solo quando serve spazio extra.

Se la compilazione fallisce, correggi prima il primo errore del log e ricompila: gli errori successivi possono dipendere dal primo.

## 11. Elenco delle funzioni pubbliche

| Funzione | Uso |
|---|---|
| `geonotes` | Configurazione globale: `#show: geonotes.with(...)` |
| `definizione` | Riquadro di definizione, numerabile |
| `concetto` | Riquadro “Concetto chiave” |
| `osservazione` | Riquadro di osservazione |
| `attenzione` | Riquadro di avvertenza |
| `esempio` | Riquadro di esempio, numerabile |
| `approfondimento` | Riquadro di approfondimento |
| `riepilogo` | Riquadro di riepilogo |
| `formula` | Equazione nominata, numerazione e label |
| `rif-formula` | Riferimento dedicato alle formule |
| `figura` | Figura singola con didascalia e label |
| `figura-affiancata` | Figure affiancate con didascalia comune |
| `griglia-figure` | Griglia di figure con numero di colonne configurabile |
| `tabella` | Tabella editoriale con didascalia e nota |
| `bibliografia` | Wrapper per la bibliografia Typst |
| `pausa` | Spazio verticale extra tra paragrafi |

Per il dettaglio aggiornato dei valori predefiniti consulta `config.typ`; per i componenti usa anche `template/main.typ` e il documento dimostrativo del repository.
