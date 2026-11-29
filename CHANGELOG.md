# Changelog

Le modifiche sono annotate per release secondo Semantic Versioning.

## 1.0.0 — preparazione iniziale (non pubblicata)

- Aggiunto l'entrypoint pubblico `lib.typ` e il manifest `typst.toml`.
- Aggiunto un template iniziale che importa GeoNotes per versione.
- Corretto l'accesso ai campi delle voci dell'indice: in Typst 0.15 il corpo
  della voce si ottiene con `body()`.
- Sostituiti gli elenchi di famiglie font non presenti nell'ambiente Oleafly con
  i fallback disponibili, per rimuovere i warning ripetuti.
- Aggiunta la funzione configurabile `#pausa()`; il backslash resta il
  linebreak nativo.
- Centralizzati in `stile-indice` i parametri di dimensione e spaziatura, con
  un incremento moderato della gerarchia verticale.
- Compilata la demo in Oleafly il 29 novembre 2026: PDF aggiornato di 16 pagine,
  build riuscita in 0,7 s; indice di una pagina con quattro capitoli e voci
  Heading Level 2 e 3, verificato visivamente.
- Verificato l'indice con un sorgente temporaneo di stress test (16 capitoli e
  tre livelli): due pagine, struttura e collegamenti mantenuti; il sorgente
  demo è stato ripristinato prima della build finale.
- Aggiornata l'esportazione `examples/demo.pdf`; il manifest la esclude dal
  bundle del pacchetto.
- Riscritto il README per distinguere i test eseguiti da quelli ancora aperti.

Questa release non è pubblicata e non è ancora pronta per una PR Typst Universe.
Restano da verificare l'importazione da un progetto indipendente, la miniatura
del template inizializzato, l'identità/repository del progetto e l'ambiente
server Oleafly. La data 1.0.0 è provvisoria finché la release non sarà approvata.
