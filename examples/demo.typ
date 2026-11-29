// ============================================================================
// GeoNotes — Documento dimostrativo completo (Geologia Strutturale)
// ============================================================================

#import "../geonotes.typ": *

#show: geonotes.with(
  titolo: "Geologia Strutturale",
  sottotitolo: "Meccanica delle rocce, regimi tensionali e strutture deformative nella crosta superiore e intermedia",
  corso: "Corso di Laurea in Scienze Geologiche",
  istituzione: "Dipartimento di Scienze della Terra · Dispensa dimostrativa GeoNotes",
  docente: "Prof. Nome Docente",
  autore: "Redazione didattica GeoNotes",
  anno: "2026/2027",
  descrizione: "Appunti universitari dimostrativi progettati per verificare tutte le funzionalità editoriali del template GeoNotes: indice a tre livelli con esclusione del livello 4, numerazione limitata ai capitoli, intestazioni fisse sul capitolo corrente, tabelle centrate verticalmente, nuova sintassi per le formule nominate e note a piè di pagina.",
  formato: "a4",
  numerazione: "outer",
  indice: "completo",
  profondita-indice: 3,
  copertina: true,
  retro-copertina-bianco: true,
  stile-capitolo: "capitolo",
  nuova-pagina-capitolo: true,
  numerazione-per-capitolo: true,
  tema: "Blu",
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

// ============================================================================
// CAPITOLO 1
// ============================================================================
= Analisi dello sforzo nella crosta terrestre <cap-sforzo>

La descrizione meccanica della deformazione delle rocce richiede di distinguere con rigore tra le forze che agiscono su un volume crostale e la risposta geometrica del mezzo continuo. In ambito geologico, la distribuzione delle tensioni interne controlla l'orientazione delle fratture, la riattivazione delle faglie preesistenti e la geometria delle catene orogeniche 

@didattica2025strutturale.#footnote[In questa dispensa si adotta il formalismo continuo classico alla scala macroscopica dell'affioramento, trascurando le eterogeneità cristalline sub-millimetriche.]

A differenza dei corpi rigidi ideali, gli ammassi rocciosi naturali sono soggetti sia a forze di volume, legate principalmente all'accelerazione gravitazionale, sia a forze di superficie trasmesse attraverso le discontinuità tettoniche e i contatti fra blocchi litosferici adiacenti. Per trattare il problema in forma quantitativa è necessario introdurre il concetto di vettore trazione e di tensore degli sforzi di Cauchy.

== Vettore trazione e tensore degli sforzi <sec-tensore>

Consideriamo un elemento infinitesimo di roccia attraversato da un piano ideale di normale unitaria uscente $bold(n)$. Su tale superficie agisce una forza risultante $dif bold(F)$ proporzionale all'area elementare $dif A$.

#definizione(titolo: "Vettore trazione (o sforzo su un piano)")[
  Si definisce *vettore trazione* $bold(t)^((bold(n)))$ associato a una giacitura di normale unitaria $bold(n)$ il limite del rapporto tra la forza agente sull'elemento di superficie e l'area dell'elemento stesso, espresso dalla #rif-formula(<trazione>):
  #formula(nome: [Definizione del vettore trazione], etichetta: <trazione>)[
    $ bold(t)^((bold(n))) = lim_(Delta A -> 0) (Delta bold(F)) / (Delta A) = (dif bold(F)) / (dif A) $
  ]
  Le unità di misura nel Sistema Internazionale sono i pascal ($"Pa" = "N" / "m"^2$), ma in geologia strutturale si adottano abitualmente i megapascal ($1 "MPa" = 10^6 "Pa" = 10 "bar"$).
]

#attenzione(titolo: "Convenzione dei segni in geofisica e ingegneria")[
  Nella meccanica dei continui classica e in molti testi di ingegneria strutturale, la trazione è assunta positiva e la compressione negativa. Prima di applicare equazioni provenienti da manuali ingegneristici, verificare sempre la convenzione adottata per evitare errori di segno nel criterio di rottura.
]

#pausa()

Il vettore trazione può essere scomposto in due componenti ortogonali rispetto al piano considerato: una componente normale $sigma_n$, perpendicolare alla superficie, e una componente tangenziale (o di taglio) $tau$, parallela al piano stesso. In geologia strutturale si adotta quasi universalmente la *convenzione geomeccanica dei segni*, secondo cui gli sforzi di compressione sono positivi ($sigma_n > 0$) e quelli di trazione sono negativi ($sigma_n < 0$).

=== Rappresentazione matriciale in coordinate cartesiane

Per descrivere completamente lo stato tensionale in un punto della crosta senza dover specificare il vettore trazione su ogni possibile piano passante per quel punto, si introduce il *tensore degli sforzi di Cauchy* $bold(sigma)$. In un sistema cartesiano ortogonale $(x_1, x_2, x_3)$, il tensore assume la forma di matrice $3 times 3$:

#formula(nome: [Tensore degli sforzi di Cauchy], etichetta: <tensore-cauchy>)[$ bold(sigma) = mat(
  sigma_(11), sigma_(12), sigma_(13);
  sigma_(21), sigma_(22), sigma_(23);
  sigma_(31), sigma_(32), sigma_(33)
) $]

Per il principio di conservazione del momento angolare in assenza di coppie distribuite interne, il tensore degli sforzi è simmetrico ($sigma_(i j) = sigma_(j i)$). Di conseguenza, delle nove componenti apparenti soltanto sei risultano indipendenti.

#concetto(titolo: "Esistenza degli sforzi principali")[
  Poiché $bold(sigma)$ è un tensore reale e simmetrico, esiste sempre almeno una terna di assi ortogonali principali lungo i quali tutte le componenti tangenziali si annullano. Gli autovalori corrispondenti sono gli *sforzi principali* $sigma_1 >= sigma_2 >= sigma_3$.
]

Nel riferimento principale, la matrice della #rif-formula(<tensore-cauchy>) si diagonalizza e il calcolo del vettore trazione su un piano arbitrario di coseni direttori $(l, m, n)$ si riduce alla relazione lineare $t_i = sigma_i n_i$.

==== Scomposizione idrostatica e deviatorica

È spesso utile separare il contributo responsabile delle variazioni di volume da quello che induce distorsione e scorrimento lungo le faglie. Questa intestazione di livello 4 è visualizzata regolarmente nel corpo del testo ma resta esclusa dall'indice automatico.#footnote[Il parametro centralizzato `profondita-indice: 3` esclude automaticamente le intestazioni di livello 4 e superiori dall'indice generale senza alterare la resa nel corpo del testo.] Si definisce quindi lo *sforzo medio* (o pressione litostatica equivalente) come:

#formula(nome: [Sforzo medio (pressione litostatica equivalente)], etichetta: <pressione-media>)[$ p = sigma_m = 1 / 3 (sigma_1 + sigma_2 + sigma_3) = 1 / 3 sum_(i=1)^3 sigma_(i i) $]

Sottraendo la componente isotropa $p bold(I)$ dal tensore totale si ottiene il *tensore deviatorico* $bold(s) = bold(sigma) - p bold(I)$, la cui traccia è identicamente nulla.

#osservazione[
  In prima approssimazione, la deformazione duttile dei minerali silicatici dipende soprattutto dagli invarianti del tensore deviatorico $bold(s)$, mentre la pressione media $p$ governa l'attrito interno e la transizione tra comportamento fragile e plastico.
]

== Equilibrio litostatico e pressione dei fluidi <sec-litostatico>

In un blocco crostale stratificato di spessore $z$ e densità variabile $rho(z)$, lo sforzo verticale $sigma_v$ prodotto dal peso della colonna rocciosa sovrastante è dato dall'integrale:

#formula(nome: [Carico litostatico verticale], etichetta: <litostatico>)[$ sigma_v (z) = integral_0^z rho(zeta) g dif zeta approx overline(rho) g z $]

Con una densità media crostale $overline(rho) approx 2700 "kg/m"^3$ e accelerazione di gravità $g = 9.81 "m/s"^2$, il gradiente litostatico della #rif-formula(<litostatico>) risulta pari a circa $26.5 "MPa/km"$.

#esempio(titolo: "Stima dello sforzo verticale e della pressione efficace a 4 km")[
  Supponiamo di analizzare una successione carbonatica mesozoica situata alla profondità $z = 4.0 "km"$ con densità media $overline(rho) = 2650 "kg/m"^3$ e pori saturi d'acqua in condizioni idrostatiche ($rho_w = 1020 "kg/m"^3$).

  + Lo sforzo litostatico totale vale:
    #formula(numerata: false)[$ sigma_v = 2650 times 9.81 times 4000 approx 104.0 "MPa" $]
  + La pressione idrostatica del fluido interstiziale vale:
    #formula(numerata: false)[$ P_f = rho_w g z = 1020 times 9.81 times 4000 approx 40.0 "MPa" $]
  + Applicando il principio di Terzaghi per lo *sforzo verticale efficace*:
    #formula(numerata: false)[$ sigma_v^' = sigma_v - P_f = 104.0 - 40.0 = 64.0 "MPa" $]

  Un aumento anomalo della pressione dei fluidi ($P_f -> lambda sigma_v$ con $lambda > 0.7$) riduce drasticamente lo sforzo normale efficace sui piani di faglia, favorendo il distacco di grandi falde di ricoprimento anche lungo superfici poco inclinate.
]

#approfondimento(titolo: "Effetto della pressione dei pori secondo Biot")[
  Nella formulazione completa della poroelasticità lineare, la riduzione dello sforzo normale è pesata dal coefficiente di Biot $alpha in [0, 1]$, legato al rapporto tra la compressibilità della matrice solida e quella dello scheletro roccioso: $sigma_n^' = sigma_n - alpha P_f$. Nelle rocce sedimentarie molto porose o fratturate si assume spesso $alpha approx 1$, tornando così alla forma classica di Terzaghi.
]

La @tab-densita riassume i valori tipici di densità e gradiente litostatico utilizzati nei modelli preliminari di bacino, insieme a una sintetica caratterizzazione tessiturale.

#tabella(
  etichetta: <tab-densita>,
  colonne: (1.2fr, 0.75fr, 0.85fr, 2.2fr),
  allineamento: (left, center, center, left),
  didascalia: [Densità di massa, gradiente litostatico e caratteristiche tessiturali dei principali litotipi crostali (celle centrate verticalmente).],
  intestazione: ([Litotipo], [Densità ($"kg/m"^3$)], [Gradiente ($"MPa/km"$)], [Descrizione geomeccanica]),
  righe: (
    ([Arenaria quarzosa], [2500], [24.5], [Roccia sedimentaria clastica caratterizzata da tessitura granulare con porosità intergranulare moderata e cementazione silicea o carbonatica.]),
    ([Calcare micritico], [2700], [26.5], [Roccia carbonatica a grana finissima, spesso stratificata in banchi decimetrici interessati da stiloliti e vene di calcite.]),
    ([Granito a grana fine], [2750], [27.0], [Roccia magmatica intrusiva isotropa #linebreak() a comportamento prevalentemente fragile nelle condizioni della crosta superiore.]),
    ([Basalto massivo], [2950], [28.9], [Roccia magmatica effusiva densa con elevata resistenza alla compressione e fratturazione colonnare da raffreddamento.]),
    ([Peridotite mantellica], [3300], [32.4], [Roccia ultrafemica ricca in olivina e pirosseni rappresentativa del mantello litosferico sub-crostale.]),
  ),
  nota: [I valori riportati sono indicativi e variano in funzione di diagenesi, grado metamorfico e fratturazione.],
)

#riepilogo(titolo: "Concetti chiave del capitolo")[
  - Lo stato tensionale in un punto è descritto dal tensore simmetrico $bold(sigma)$ (#rif-formula(<tensore-cauchy>)), caratterizzato da tre sforzi principali ortogonali $sigma_1 >= sigma_2 >= sigma_3$.
  - La convenzione geologica assume positive le compressioni; la pressione media $p$ (#rif-formula(<pressione-media>)) è pari a un terzo della traccia del tensore.
  - La presenza di fluidi in pressione riduce gli sforzi normali tramite il principio dello sforzo efficace $sigma_n^' = sigma_n - P_f$.
]

// ============================================================================
// CAPITOLO 2
// ============================================================================
= Reologia e criteri di rottura fragile <cap-rottura>

Nella crosta superiore, caratterizzata da basse temperature e pressioni confinanti moderate, la maggior parte dei litotipi risponde ai carichi tettonici con una fase iniziale approssimativamente elastica seguita da fratturazione o scorrimento lungo piani discreti. Lo studio quantitativo di questa transizione si fonda sul legame costitutivo di Hooke e sull'inviluppo di rottura di Mohr-Coulomb @modello2024mohr.

== Comportamento elastico lineare e legge di Hooke <sec-elastico>

Per piccole deformazioni infinitesime $bold(epsilon)$, la relazione tra sforzi e deformazioni in un mezzo isotropo omogeneo coinvolge due sole costanti elastiche indipendenti: il modulo di Young $E$ e il coefficiente di Poisson $nu$.#footnote[Nei materiali rocciosi naturali isotropi il coefficiente di Poisson varia tipicamente tra $0.15$ e $0.35$. Valori apparenti superiori a $0.5$ in prove di laboratorio indicano generalmente la presenza di microfessurazione dilatante e l'uscita dal campo puramente elastico, fenomeno molto frequente nelle arenarie porose e nei graniti sottoposti a compressione uniassiale prossima al picco di resistenza.]

#formula(nome: [Legge di Hooke generalizzata], etichetta: <hooke>)[$ epsilon_(i j) = (1 + nu) / E sigma_(i j) - nu / E delta_(i j) sum_(k=1)^3 sigma_(k k) $]

Nel caso monodimensionale, la #rif-formula(<hooke>) si riduce alla relazione lineare $sigma_1 = E epsilon_1$, mentre la deformazione trasversale soddisfa $epsilon_3 = -nu epsilon_1$. Quando invece il mezzo è confinato lateralmente ($epsilon_2 = epsilon_3 = 0$), lo sforzo orizzontale indotto dal solo peso litostatico risulta proporzionale allo sforzo verticale tramite il rapporto $nu / (1 - nu)$:

Il riferimento breve è @hooke; quello esteso è @hooke[!].

#formula(numerata: false)[$ sigma_h = nu / (1 - nu) sigma_v $]

== Il cerchio di Mohr e il criterio di Mohr-Coulomb <sec-mohr>

In condizioni bidimensionali (sul piano contenente $sigma_1$ e $sigma_3$), le componenti normale $sigma_n$ e tangenziale $tau$ del vettore trazione su un piano la cui normale forma un angolo $theta$ con l'asse di $sigma_1$ sono espresse dalle equazioni parametriche del *cerchio di Mohr*:

#formula(nome: [Equazioni parametriche del cerchio di Mohr], etichetta: <mohr-sistema>)[$ cases(
  sigma_n = (sigma_1 + sigma_3) / 2 + (sigma_1 - sigma_3) / 2 cos(2 theta),
  tau = (sigma_1 - sigma_3) / 2 sin(2 theta)
) $]

La rappresentazione grafica della #rif-formula(<mohr-sistema>) nel piano $(sigma_n, tau)$ è illustrata nella @fig-mohr. Ogni punto lungo la semicirconferenza superiore corrisponde all'orientazione di un piano materiale specifico; la massima tensione tangenziale si raggiunge per $2 theta = 90 degree$, ossia sui piani inclinati a $45 degree$ rispetto a $sigma_1$.

#figura(
  image("assets/cerchio-mohr.svg"),
  larghezza: 84%,
  bordo: true,
  etichetta: <fig-mohr>,
  didascalia: [Diagramma di Mohr-Coulomb nel piano $(sigma_n, tau)$: cerchio rappresentativo dello stato tensionale, inviluppo lineare di rottura di coesione $c$ e pendenza $tan phi$, e punto di tangenza corrispondente all'angolo di taglio $2 theta$.],
)

Tuttavia, nelle rocce reali la rottura per taglio non avviene lungo i piani a $45 degree$, bensì lungo superfici più prossime alla direzione di $sigma_1$, poiché l'attrito interno si oppone allo scorrimento proporzionalmente allo sforzo normale agente sul piano.

#definizione(titolo: "Criterio lineare di Mohr-Coulomb")[
  Un piano roccioso giunge a rottura per taglio quando la tensione tangenziale agente $abs(tau)$ eguaglia la resistenza critica espressa dalla relazione lineare:
  #formula(nome: [Criterio di rottura di Mohr-Coulomb], etichetta: <mohr-coulomb>)[$ abs(tau) = c + sigma_n^' tan phi $]
  dove $c$ rappresenta la *coesione intrinseca* del materiale e $phi$ l'*angolo di attrito interno* (tipicamente $25 degree <= phi <= 40 degree$ per la maggior parte delle rocce coerenti).
]

Dalla condizione geometrica di tangenza tra il cerchio descritto dalla #rif-formula(<mohr-sistema>) e la retta della #rif-formula(<mohr-coulomb>) nella @fig-mohr, si ricava l'angolo $theta^*$ tra la normale al piano di frattura e $sigma_1$:

#formula(nome: [Orientazione critica dei piani di taglio], etichetta: <angolo-rottura>)[$ 2 theta^* = 90 degree + phi arrow.r.double alpha^* = 90 degree - theta^* = 45 degree - phi / 2 $]

dove $alpha^*$ indica l'angolo acuto formato dal piano di faglia neoformato rispetto alla direzione dello sforzo massimo compressivo $sigma_1$. Per una roccia con $phi = 30 degree$, ci si attendono quindi coppie di fratture coniugate inclinate a circa $30 degree$ rispetto a $sigma_1$.

#esempio(titolo: "Verifica di stabilità di un piano roccioso in condizioni crostali")[
  Consideriamo un ammasso arenaceo caratterizzato da coesione $c = 8.0 "MPa"$ e angolo di attrito interno $phi = 32 degree$ ($tan phi approx 0.625$). In un determinato settore crostale si stimano gli sforzi principali efficaci $sigma_1^' = 95 "MPa"$ e $sigma_3^' = 25 "MPa"$.

  Calcoliamo dapprima il centro e il raggio del cerchio di Mohr:
  - Centro: $sigma_m^' = (95 + 25) / 2 = 60.0 "MPa"$
  - Raggio (sforzo di taglio massimo): $tau_"max" = (95 - 25) / 2 = 35.0 "MPa"$

  Valutiamo ora la distanza critica richiesta per la tangenza con l'inviluppo di Coulomb:
  #formula(numerata: false)[$ tau_"crit" = sigma_m^' sin phi + c cos phi $]
  Sostituendo $sin 32 degree approx 0.530$ e $cos 32 degree approx 0.848$, si ottiene:
  #formula(numerata: false)[$ tau_"crit" = 60.0 times 0.530 + 8.0 times 0.848 = 31.8 + 6.78 = 38.58 "MPa" $]

  Poiché il raggio attuale ($35.0 "MPa"$) è inferiore al valore critico ($38.58 "MPa"$), l'ammasso roccioso integro rimane in campo elastico stabile. Tuttavia, se la pressione dei fluidi aumentasse di $Delta P_f = 10 "MPa"$, il cerchio traslerebbe verso sinistra fino a intersecare l'inviluppo di #rif-formula(<mohr-coulomb>), innescando la rottura per incremento di pressione dei pori.
]

=== Confronto fra parametri meccanici di laboratorio

La @tab-proprieta raccoglie valori rappresentativi ottenuti da prove triassiali standard su campioni integri, utili per confrontare la resistenza di rocce sedimentarie, ignee e metamorfiche.

#tabella(
  etichetta: <tab-proprieta>,
  compatta: true,
  colonne: (1.2fr, 0.7fr, 0.6fr, 0.7fr, 0.65fr, 0.8fr),
  allineamento: (left, center, center, center, center, center),
  didascalia: [Parametri elastici e di rottura Mohr-Coulomb per campioni rocciosi integri a temperatura ambiente.],
  intestazione: ([Litologia], [$E$ (GPa)], [$nu$], [$c$ (MPa)], [$phi$ (°)], [$sigma_c$ (MPa)]),
  righe: (
    ([Argillite compatta], [8 -- 18], [0.28], [3 -- 9], [22 -- 28], [20 -- 55]),
    ([Arenaria quarzosa], [20 -- 45], [0.22], [10 -- 25], [32 -- 38], [65 -- 140]),
    ([Calcare micritico], [35 -- 60], [0.26], [12 -- 28], [30 -- 36], [70 -- 160]),
    ([Marmo saccaroide], [45 -- 70], [0.25], [15 -- 25], [31 -- 35], [80 -- 145]),
    ([Granito a grana fine], [50 -- 80], [0.21], [25 -- 45], [40 -- 50], [140 -- 230]),
    ([Basalto massivo], [65 -- 95], [0.24], [30 -- 55], [42 -- 52], [160 -- 280]),
  ),
)

#attenzione[
  I parametri misurati su carote integre di scala centimetrica sovrastimano sistematicamente la resistenza alla scala dell'affioramento, dove reti di giunti, piani di strato e foliazioni riducono drasticamente la coesione efficace dell'ammasso.
]

// ============================================================================
// CAPITOLO 3
// ============================================================================
= Geometria e cinematica di faglie e pieghe <cap-strutture>

L'orientazione delle strutture deformative osservabili sul terreno riflette direttamente l'assetto degli assi principali dello sforzo al momento della loro formazione. Nell'ipotesi di Anderson, la superficie topografica libera impone che una delle direzioni principali di sforzo sia approssimativamente verticale e le altre due orizzontali @sintesi2023pieghe.

== Classificazione dinamica di Anderson delle faglie <sec-anderson>

Combinando le tre possibili orientazioni verticali di $sigma_1$, $sigma_2$ e $sigma_3$ con l'angolo di taglio $alpha^* = 45 degree - phi / 2$ ricavato nella #rif-formula(<angolo-rottura>), si ottengono i tre regimi tettonici fondamentali:

+ *Regime distensivo* ($sigma_1$ verticale): genera faglie dirette (normali) con inclinazione tipica intorno a $60 degree$.
+ *Regime compressivo* ($sigma_3$ verticale): produce faglie inverse e sovrascorrimenti con inclinazione tipica attorno a $30 degree$.
+ *Regime trascorrente* ($sigma_2$ verticale): sviluppa faglie sub-verticali con movimento orizzontale destro o sinistro.

#figura-affiancata(
  (
    (
      contenuto: image("assets/faglia-diretta.svg"),
      didascalia: [Faglia diretta con $sigma_1$ verticale e tetto ribassato rispetto al letto.],
    ),
    (
      contenuto: image("assets/faglia-inversa.svg"),
      didascalia: [Faglia inversa con $sigma_1$ orizzontale e tetto rialzato sopra il letto.],
    ),
  ),
  etichetta: <fig-regimi-faglie>,
  didascalia: [Confronto cinematico tra i regimi distensivo e compressivo secondo il modello di Anderson.],
)

Come mostrato nella @fig-regimi-faglie, la distinzione tra blocco di tetto (*hanging wall*) e blocco di letto (*footwall*) è geometricamente univoca ogniqualvolta il piano di faglia non sia rigorosamente verticale.

== Sovrascorrimenti e piegamento associato <sec-sovrascorrimenti>

Nelle catene a pieghe e sovrascorrimenti (*fold-and-thrust belts*), le superfici di taglio non mantengono un'inclinazione costante ma seguono traiettorie a gradinata (*ramps and flats*), sfruttando i livelli stratigrafici meno competenti (marne, evaporiti, argille) come orizzonti di scollamento basale.#footnote[L'angolo di rampa tipico nei sedimenti carbonatici oscilla frequentemente tra $20 degree$ e $30 degree$, in accordo con il criterio della #rif-formula(<angolo-rottura>) per angoli d'attrito intorno a $30 degree$--$40 degree$.]

#figura(
  image("assets/sezione-geologica.svg"),
  larghezza: 100%,
  bordo: true,
  etichetta: <fig-sezione>,
  didascalia: [Sezione geologica schematica di una struttura compressiva: il piano di sovrascorrimento porta la successione carbonatica di tetto a sovrapporsi sulle unità marnose e arenacee di letto sotto l'azione di $sigma_1$ sub-orizzontale.],
)

Nella sezione geologica di @fig-sezione, la propagazione della faglia inversa genera un'anticlinale asimmetrica nel blocco di tetto. Per valutare il raccorciamento totale $Delta L = L_0 - L_f$ della successione stratigrafica, si ricorre al bilanciamento delle sezioni mediante la conservazione della lunghezza dei letti competenti o dell'area trasversale:

#formula(nome: [Deformazione lineare longitudinale (raccorciamento)], etichetta: <raccorciamento>)[$ e = (L_f - L_0) / L_0 = - (Delta L) / L_0 $]

#osservazione[
  In presenza di pieghe caratterizzate da notevole ispessimento in cerniera (classi 1C o 2 di Ramsay), il solo metodo della lunghezza degli strati sottostima il raccorciamento reale rispetto alla stima ottenuta dalla #rif-formula(<raccorciamento>); in tali contesti è preferibile il bilanciamento per aree.
]

=== Riconoscimento sul terreno in affioramento

Durante il rilevamento geologico di campagna, l'identificazione della cinematica di un piano di faglia si basa su indicatori mesoscopici coerenti:

- strie meccaniche e gradini di accrescimento in calcite o quarzo sui piani di taglio;
- pieghe di trascinamento (*drag folds*) nei livelli adiacenti al contatto tettonico;
- fratture sintetiche $R$ e antitetiche $R'$ di Riedel all'interno della zona di faglia;
- duplicazione o elisione stratigrafica osservabile alla scala cartografica.

==== Note pratiche di campagna

Anche questa sotto-sezione di livello 4 compare normalmente nel flusso del capitolo ma rimane esclusa dall'indice grazie a `profondita-indice: 3`. Quando si misurano piani di faglia con bussola da geologo, registrare sempre giacitura del piano, *pitch* o *trend/plunge* delle strie e senso del movimento dedotto dai gradini mineralizzati.

#riepilogo(titolo: "Sintesi operativa per il rilevamento strutturale")[
  L'integrazione fra analisi del tensore degli sforzi (@cap-sforzo), verifica dell'inviluppo di rottura di Mohr-Coulomb (@cap-rottura) e lettura geometrica delle strutture (@cap-strutture) consente di ricostruire la storia deformativa di un settore crostale. Ogni interpretazione in sezione deve rispettare sia la compatibilità cinematica sia i vincoli meccanici imposti dai litotipi coinvolti.
]

// ============================================================================
// CAPITOLO 4
// ============================================================================
= Deformazione duttile e zone di taglio profonde <cap-duttile>

Al di sotto della transizione fragile-duttile — collocata tipicamente tra $10$ e $15 "km"$ di profondità nella crosta continentale quarzo-feldspatica — l'aumento della temperatura attiva meccanismi di deformazione plastica intracristallina, quali lo scorrimento delle dislocazioni e la diffusione atomica. In queste condizioni la roccia fluisce in modo continuo senza perdere coesione macroscopica @didattica2025strutturale.

== Flusso visco-plastico e legge di potenza <sec-reologia-duttile>

La velocità di deformazione duttile $dot(epsilon)$ in regime stazionario dipende fortemente dallo sforzo differenziale $(sigma_1 - sigma_3)$ e dalla temperatura assoluta $T$ secondo la legge reologica di Arrhenius a potenza:

#formula(nome: [Legge di potenza del flusso duttile (Arrhenius)], etichetta: <arrhenius>)[$ dot(epsilon) = A (sigma_1 - sigma_3)^n exp(- Q / (R T)) $]

dove $A$ è una costante pre-esponenziale dipendente dal minerale e dal contenuto in fluidi, $n$ è l'esponente dello sforzo (tipicamente $n approx 3$ per il quarzo in regime di *dislocation creep*), $Q$ è l'energia di attivazione apparente e $R$ è la costante universale dei gas.

#concetto(titolo: "Sensibilità termica della resistenza duttile")[
  Poiché la temperatura compare nell'esponenziale della #rif-formula(<arrhenius>), anche un modesto incremento del gradiente geotermico riduce di ordini di grandezza la viscosità efficace della crosta medio-inferiore, localizzando la deformazione lungo fasce milonitiche continue.
]

== Foliazioni tettoniche e indicatori cinematici <sec-miloniti>

All'interno delle zone di taglio duttili, il taglio semplice progressivo ruota i piani materiali verso la direzione di massimo allungamento finito, generando tessiture planari e lineari altamente organizzate.

#definizione(titolo: "Foliazione milonitica e lineazione di stiramento")[
  Una *foliazione milonitica* è una superficie penetrativa generata per ricristallizzazione dinamica e riduzione della granulometria in una zona di taglio duttile; su di essa si sviluppa una *lineazione di stiramento* parallela alla direzione di trasporto tettonico.
]

#approfondimento(titolo: "Termobarometria e stima dei paleosforzi")[
  La dimensione media dei neoblasti di quarzo ricristallizzati dinamicamente è inversamente proporzionale allo sforzo differenziale agente durante la deformazione. Applicando paleopiezometri calibrati sperimentalmente, è possibile stimare l'intensità dello sforzo differenziale antico direttamente in sezione sottile.
]

L'interpretazione del senso di taglio (destro, sinistro, normale o inverso) richiede l'osservazione su sezioni orientate perpendicolarmente alla foliazione e parallelamente alla lineazione di stiramento. In questa geometria, strutture asimmetriche come porfiroclasti a coda $sigma$ e $delta$, strutture S-C e pesci di mica forniscono un'indicazione cinematica univoca.

#approfondimento(titolo: "Test di un riquadro che prosegue su più pagine")[
  Nelle zone di taglio crostali la deformazione non è distribuita in modo uniforme. Le bande milonitiche registrano spesso una localizzazione progressiva del flusso, mentre i domini meno deformati conservano strutture e minerali preesistenti. La ricostruzione di questa evoluzione richiede di integrare osservazioni alla scala dell'affioramento, analisi microstrutturali e vincoli termobarometrici.

  La foliazione può derivare dalla rotazione di minerali lamellari, dalla crescita orientata di nuovi cristalli o dall'appiattimento di aggregati preesistenti. La lineazione di stiramento registra la direzione di massimo allungamento sul piano della foliazione, ma non coincide necessariamente con il verso di trasporto. Per determinarlo occorrono indicatori asimmetrici osservati in sezioni orientate, come porfiroclasti con code, strutture S-C, vene en echelon e pieghe di trascinamento.

  L'associazione mineralogica fornisce ulteriori vincoli sulle condizioni di deformazione. La ricristallizzazione dinamica del quarzo, la crescita di miche sin-cinematiche e le reazioni metamorfiche possono delimitare intervalli di temperatura e pressione; tuttavia, la composizione del fluido, la dimensione dei grani e la storia di raffreddamento modificano le cinetiche osservate. Per questo motivo un singolo indicatore non basta a definire un percorso pressione-temperatura-tempo univoco.

  Un'interpretazione robusta confronta le geometrie misurate con modelli cinematici alternativi e dichiara le incertezze di orientazione, scala e campionamento. Il riquadro è volutamente lungo per controllare la divisione del componente tra pagine mantenendo titolo, bordo e contenuto leggibili.
]

#bibliografia(read("references.bib", encoding: none))
