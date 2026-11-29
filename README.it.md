# GeoNotes

GeoNotes è un sistema editoriale Typst per appunti universitari di geologia e
testi scientifici lunghi. Offre un'API riutilizzabile e un template iniziale:
il codice editoriale vive nel pacchetto, mentre i documenti lo importano per
versione.

## Stato del pacchetto

Il repository pubblico di sviluppo è
[koryayo/GeoNotes](https://github.com/koryayo/GeoNotes). Il pacchetto è
preparato per `geonotes:1.0.0`, dichiara Typst 0.15.0 come versione minima e
non è ancora pubblicato su Typst Universe: la
[pull request #6542](https://github.com/typst/packages/pull/6542) è aperta e
attende la revisione upstream. Il 29 novembre 2026 la demo completa è stata
compilata in Oleafly: PDF di 16 pagine, compilazione riuscita in 0,7 s e
nessun errore riportato. Copertina e indice sono stati controllati
visivamente; l'indice resta su una pagina. Il template inizializzato è stato
compilato contro una copia locale del pacchetto. La miniatura della copertina
è stata generata a 2067 × 2924 px. Il test d'importazione da un secondo
documento indipendente resta da completare. L'indice è stato inoltre provato
con 16 capitoli e tre livelli: si estende su due pagine, conserva l'ordine e i
collegamenti, senza modificare il sorgente demo.

## Anteprima

[Apri il PDF della demo completa](examples/demo.pdf) (16 pagine, compilato in
Oleafly il 29 novembre 2026).

L'ambiente Oleafly usato nei log di partenza non ha installati EB Garamond,
Source Sans 3 e IBM Plex Mono. I default usano quindi famiglie disponibili in
quell'ambiente (`Libertinus Serif`, `Helvetica Neue`, `New Computer Modern Math`
e `Menlo`) per evitare avvisi ripetuti. I font possono essere sostituiti nella
configurazione; la disponibilità dei font dipende dal compilatore che genera il
PDF.

## Struttura

```text
typst.toml       Manifest del package e del template
lib.typ          API pubblica
geonotes.typ     Configurazione del documento e composizione dei moduli
config.typ       Valori predefiniti
modules/         Moduli interni
template/        File iniziale copiato in un nuovo progetto
examples/        Demo completa e risorse SVG
thumbnail.png    Miniatura della copertina del template
```

## Importazione in un documento esistente

Dopo la pubblicazione della versione 1.0.0:

```typst
#import "@preview/geonotes:1.0.0": *

#show: geonotes.with(
  titolo: "Geologia strutturale",
  sottotitolo: "Appunti delle lezioni",
  corso: "Scienze geologiche",
  autore: "Nome studente",
  anno: "2026/2027",
  tema: "Blu",
  colori: (
    definizione: "Blu",
    concetto: "Verde bosco",
    attenzione: "Rosso",
    esempio: "Viola",
    osservazione: "Arancio",
  ),
)

= Introduzione

Il testo del documento inizia qui.
```

Il manifest dichiara anche un template. Con Typst CLI, dopo la pubblicazione,
si può inizializzare un progetto con:

```sh
typst init @preview/geonotes:1.0.0
```

Il template importa il package per versione, così il codice di stile non viene
duplicato nel documento generato.

## Uso locale durante lo sviluppo

Per provare il package prima della pubblicazione, collocare la cartella del
progetto in una directory Typst locale. Su macOS il percorso tipico è:

```text
~/Library/Application Support/typst/packages/local/geonotes/1.0.0/
```

La cartella deve contenere `typst.toml`, `lib.typ`, `geonotes.typ`, `config.typ`
e `modules/`. I documenti importano quindi
`#import "@local/geonotes:1.0.0": *`. Il percorso effettivo può variare con la
configurazione del compilatore. La compatibilità di questo percorso con la
cache Oleafly non è ancora verificata.

## Pagina, capitoli e indice

I valori predefiniti sono A4, margini fronte-retro (interno 25 mm, esterno
20 mm, superiore 22 mm, inferiore 23 mm), nessun rientro e spaziatura fra
paragrafi. Il numero pagina è nel footer esterno: a destra sulle pagine
dispari, a sinistra sulle pari.

Il livello 1 è numerato come capitolo e inizia su una nuova pagina, pari o
dispari, senza salto forzato alla pagina dispari. I livelli 2 e 3 non sono
numerati. Il livello 4 resta nel testo ma non viene inserito nell'indice
predefinito. L'intestazione superiore segue l'ultimo capitolo.

Nell'indice i capitoli conservano numerazione, puntini, numero pagina e link.
Le voci di livello 2 e 3 mostrano solo il titolo, con link al punto del testo.
Dimensioni e spaziatura moderate sono centralizzate in `stile-indice` dentro
`config.typ`; i valori predefiniti sono stati verificati sulla demo a quattro
capitoli, che mantiene l'indice su una pagina.

## Tema e colori

Le palette disponibili sono `Rosso`, `Giallo`, `Arancio`, `Blu`, `Viola`,
`Verde`, `Verde bosco`, `Magenta` e `Porpora`. Ogni palette fornisce varianti
principale, chiara e scura. È possibile passare anche un record personalizzato
con `main`, `light` e `dark`.

`tema` controlla titoli, intestazioni, footer, link, numerazioni e dettagli delle
tabelle. `colori` assegna palette indipendenti ai callout:

```typst
#show: geonotes.with(
  tema: "Blu",
  colori: (
    definizione: "Blu",
    concetto: "Verde bosco",
    attenzione: "Rosso",
    esempio: "Viola",
    osservazione: "Arancio",
    approfondimento: "Magenta",
    riepilogo: "Porpora",
  ),
)
```

## Callout

Sono disponibili `#definizione[...]`, `#concetto[...]`, `#osservazione[...]`,
`#attenzione[...]`, `#esempio[...]`, `#approfondimento[...]` e `#riepilogo[...]`.
Ogni riquadro accetta il parametro opzionale `titolo` e `colore`, per esempio:

```typst
#definizione(titolo: "Faglia") [
  Una discontinuità che separa blocchi rocciosi con spostamento relativo.
]

#attenzione(colore: "Rosso", titolo: "Convenzione") [
  Specificare sempre la convenzione adottata per gli sforzi.
]
```

I contenuti possono comprendere testo, matematica, immagini ed elenchi. La
divisione di callout lunghi tra pagine è predisposta nel modulo; va ancora
verificata con una compilazione dedicata prima di dichiararla garantita.

## Formule e riferimenti

La funzione supporta un nome esplicito e una label Typst esplicita:

```typst
#formula(
  nome: [Legge di Hooke],
  etichetta: <legge-hooke>,
)[
  $ sigma = E dot epsilon $
]

Riferimento: #rif-formula(<legge-hooke>).
```

Questa forma esplicita è necessaria perché una label scritta dopo una chiamata
Typst viene applicata al contenuto restituito, e la funzione non riceve quella
label come argomento. Il supporto al suffisso `@etichetta[!]` e la numerazione
automatica per capitolo non sono ancora confermati da una compilazione dei casi
di prova; per ora non sono documentati come API stabile.

## Tabelle, figure e bibliografia

Le tabelle usano `#tabella(...)`, basata su `table` nativo. Si possono passare
`colonne`, `intestazione`, `righe`, `allineamento`, `didascalia` ed `etichetta`.
Per impostazione predefinita la prima colonna è a sinistra e le altre al centro;
le celle sono allineate verticalmente al centro.

```typst
#tabella(
  intestazione: ([Litotipo], [Densità], [Descrizione]),
  allineamento: (left, center, left),
  righe: (
    ([Granito], [2750], [Roccia magmatica intrusiva #linebreak() ricca di quarzo e feldspati]),
    ([Basalto], [2950], [Roccia vulcanica a grana fine]),
  ),
  didascalia: [Densità indicative di alcune rocce.],
)
```

Per le immagini sono disponibili `#figura(...)`, `#figura-affiancata(...)` e
`#griglia-figure(...)`. La bibliografia usa le funzioni native Typst
`#bibliography(...)` e `#cite(...)`; `#bibliografia(...)` è un wrapper opzionale.

## Note a piè di pagina

Si usa la sintassi nativa `#footnote[...]`. Dimensione, interlinea, spazio,
lunghezza e colore della linea divisoria si configurano in `note-pie`:

```typst
#show: geonotes.with(
  note-pie: (
    dimensione: 9.2pt,
    interlinea: 1.2,
    spazio-tra-note: 0.48em,
    distanza-testo: 1.25em,
    lunghezza-linea: 32%,
    spessore-linea: 0.5pt,
    colore-linea: auto,
  ),
)
```

## Spazio aggiuntivo fra paragrafi

Il backslash singolo è il linebreak nativo Typst e non viene ridefinito. Per
aggiungere spazio verticale usare `#pausa()`; la misura predefinita è
`spazio-paragrafo-extra: 1.8em` e si può cambiare centralmente:

```typst
#show: geonotes.with(spazio-paragrafo-extra: 2em)

Primo paragrafo.

#pausa()

Secondo paragrafo.
```

## Configurazione

Le opzioni sono definite in `config.typ` e possono essere sovrascritte in
`#show: geonotes.with(...)`. Oltre ai metadati, sono configurabili formato,
margini, font, spaziatura, copertina, profondità dell'indice, numerazione,
palette, callout, tabelle e note. I font preferiti si passano, ad esempio, con
`font: (testo: "EB Garamond", titoli: "Source Sans 3")` quando il compilatore
li ha installati.

## Oleafly

Il progetto Oleafly dichiara Typst 0.15.1 in `project.json`. La compilazione
riuscita è stata eseguita nell'app Oleafly il 29 novembre 2026; non è stato
possibile verificare il numero effettivo del compilatore con `oleafly typst
versions`, perché la CLI Oleafly non è installata su questa macchina. La
macchina corrente è macOS e non dispone della Docker CLI: non corrisponde
all'host Linux descritto per l'istanza server. Cache persistente, accesso alla
rete, mount del container e font dell'host server non sono stati verificati.

Dopo la pubblicazione, l'importazione consigliata è
`@preview/geonotes:<versione>` con versione esplicita. Typst scarica i pacchetti
`@preview` e li conserva nella propria cache; su Linux il percorso standard
deriva da `$XDG_CACHE_HOME` oppure da `~/.cache`, e `typst info` riporta i
percorsi effettivi. Nei container Oleafly la cache deve essere montata su un
volume persistente dedicato. Non è stata applicata alcuna modifica al server.
La compatibilità va ancora provata sul server e in un secondo progetto.

## Aggiornamento e versioni

Le versioni seguono SemVer. Le versioni pubblicate vanno mantenute immutabili:
patch per correzioni compatibili, minor per nuove funzioni compatibili, major
per cambi incompatibili. Per aggiornare un documento basta cambiare la versione
nell'importazione, dopo aver verificato la nuova release.

## Documentazione Typst

Per la sintassi del linguaggio e i riferimenti alle funzioni standard consultare
la [documentazione ufficiale Typst](https://typst.app/docs/). Le regole per
manifest e pubblicazione dei pacchetti sono nel
[repository ufficiale Typst Packages](https://github.com/typst/packages).

## Preparare una pubblicazione

Typst Universe richiede una directory `packages/preview/geonotes/1.0.0` nel
repository `typst/packages`, con manifest, API, moduli, README e licenza. Il
manifest dichiara la categoria `book`; prima della PR vanno definiti autore e
repository del progetto, verificato in modo conclusivo il nome, e aggiunta la
miniatura PNG o WebP lossless del template inizializzato (lato lungo almeno
1080 px, massimo 3 MiB). Il PDF corrente verifica la demo, non il template
inizializzato con import `@preview`.

Passi per una release successiva:

1. Verificare l'account/repository GitHub e fissare l'identità dell'autore.
2. Compilare il template inizializzato e un progetto indipendente.
3. Renderizzare il template e generare la miniatura richiesta dal repository.
4. Verificare licenze e attribuzioni di codice e risorse.
5. Copiare i soli file necessari nella directory versione corrispondente del
   repository `typst/packages`.
6. Ottenere conferma prima di aprire la pull request e risolvere i controlli
   automatici del repository.

La pubblicazione non viene eseguita da questo progetto.

## Demo e verifica

`examples/demo.typ` dimostra le funzioni del template e usa risorse relative
alla cartella `examples/`. `examples/demo.pdf` è l'esportazione aggiornata della
demo compilata nell'app Oleafly il 29 novembre 2026; è esclusa dal bundle
Typst Universe.
