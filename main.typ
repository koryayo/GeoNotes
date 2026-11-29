// ============================================================================
// GeoNotes — Documento iniziale pronto per la scrittura
// ============================================================================
// Per l'esempio completo con tutte le funzionalità vedi `examples/demo.typ`.

#import "geonotes.typ": *

#show: geonotes.with(
  titolo: "Titolo del corso o della dispensa",
  sottotitolo: "Appunti delle lezioni",
  corso: "Corso di Laurea in Scienze Geologiche",
  docente: "Nome Docente",
  autore: "Nome Studente",
  anno: "2026/2027",
  formato: "a4",
  tema: "Blu",
  numerazione: "outer",
  indice: "completo",
  copertina: true,
)

= Introduzione

Questo file costituisce la base operativa per iniziare immediatamente a redigere nuovi appunti con il template *GeoNotes*.

#definizione(titolo: "Esempio di definizione")[
  Una definizione scientifica viene evidenziata con bordo laterale blu petrolio e sfondo azzurro chiarissimo, mantenendo piena leggibilità anche in stampa.
]

== Primi contenuti

Un normale ritorno a capo con riga vuota genera un nuovo paragrafo con spaziatura automatica e senza rientro iniziale.

#concetto[
  Per consultare una dimostrazione estesa di tutte le funzionalità (formule, tabelle, figure geologiche, riferimenti incrociati e bibliografia), compila `examples/demo.typ`.
]



#lorem(200)
#pausa()
#lorem(200)
