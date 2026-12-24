import Foundation

// Zweiter Teil des Wortschatzes (Aufbauwortschatz). Wird nach Wortschatz.swift eingelesen.
// Format wie dort: „Griechisch | Umschrift | Deutsch“, „@kategorie“ wechselt die Kategorie.
// WICHTIG: Neue Einträge nur ganz unten anhängen, sonst verschiebt sich der gespeicherte Lernfortschritt.
let wortschatz2 = """
@verb
ακολουθώ | akoluthó | ich folge
αγγίζω | angízo | ich berühre
αισθάνομαι | esthánome | ich fühle mich
αναρωτιέμαι | anarotiéme | ich frage mich
ανησυχώ | anisichó | ich mache mir Sorgen
αποφασίζω | apofasízo | ich entscheide
αργώ | argó | ich verspäte mich
αφήνω | afíno | ich lasse / verlasse
βάζω | vázo | ich lege / stelle
βαριέμαι | variéme | ich langweile mich
βιάζομαι | viázome | ich habe es eilig
γεννιέμαι | jenniéme | ich werde geboren
γίνομαι | jínome | ich werde
δανείζω | danízo | ich leihe (aus)
δέχομαι | déchome | ich akzeptiere
διαλέγω | dialégo | ich wähle aus
διορθώνω | diorthóno | ich korrigiere / repariere
διασκεδάζω | diaskedázo | ich amüsiere mich
διδάσκω | didásko | ich unterrichte
εκτιμώ | ektimó | ich schätze
ενδιαφέρομαι | endiaférome | ich interessiere mich
ενοχλώ | enochló | ich störe
εξαρτάται | exartáte | es kommt darauf an
ετοιμάζω | etimázo | ich bereite vor
εύχομαι | éfchome | ich wünsche
ζεσταίνω | zesténo | ich wärme auf
ζητάω | zitáo | ich bitte um / verlange
ζωγραφίζω | zografízo | ich male
θυμώνω | thimóno | ich werde wütend
καθαρίζω | katharízo | ich putze
καίω | kéo | ich verbrenne
καλώ | kaló | ich rufe / lade ein
καπνίζω | kapnízo | ich rauche
κερδίζω | kerdízo | ich gewinne / verdiene
κερνάω | kernáo | ich gebe einen aus
κλειδώνω | klidóno | ich schließe ab
κόβω | kóvo | ich schneide
κοιτάζω | kitázo | ich schaue an
κουβαλάω | kuvaláo | ich schleppe
κουράζομαι | kurázome | ich werde müde
κρυώνω | krióno | mir ist kalt
λείπω | lípo | ich fehle / bin weg
λειτουργεί | liturjí | es funktioniert
λύνω | líno | ich löse
μαζεύω | mazévo | ich sammle
μετακομίζω | metakomízo | ich ziehe um
μετράω | metráo | ich zähle / messe
μοιάζω | miázo | ich ähnele
μοιράζομαι | mirázome | ich teile
μπερδεύω | berdévo | ich verwechsle
νιώθω | niótho | ich fühle
νικάω | nikáo | ich siege
ντρέπομαι | drépome | ich schäme mich
ξαπλώνω | xaplóno | ich lege mich hin
ξεκινάω | xekináo | ich breche auf
ονειρεύομαι | onirévome | ich träume
οργανώνω | organóno | ich organisiere
παντρεύομαι | pandrévome | ich heirate
παραπονιέμαι | paraponiéme | ich beschwere mich
παρκάρω | parkáro | ich parke
περνάω | pernáo | ich gehe vorbei / verbringe
πέφτω | péfto | ich falle
πετάω | petáo | ich fliege / werfe
πηγαίνω | pijéno | ich gehe hin / fahre hin
πιάνω | piáno | ich fange / greife
πλησιάζω | plisiázo | ich nähere mich
ποτίζω | potízo | ich gieße
προσέχω | prosécho | ich passe auf
προσπαθώ | prospathó | ich versuche
προτείνω | protíno | ich schlage vor / empfehle
πονάω | ponáo | ich habe Schmerzen
ράβω | rávo | ich nähe
σβήνω | svíno | ich lösche / mache aus
σκέφτομαι | skéftome | ich denke
σπουδάζω | spudázo | ich studiere
στεναχωριέμαι | stenachoriéme | ich bin bedrückt
στρίβω | strívo | ich biege ab
συγχωρώ | sinchoró | ich verzeihe
συναντάω | sinandáo | ich treffe
συστήνω | sistíno | ich stelle vor
τακτοποιώ | taktopió | ich räume auf
ταιριάζω | teriázo | ich passe (zusammen)
τηγανίζω | tiganízo | ich brate
τρομάζω | tromázo | ich erschrecke
υπάρχω | ipárcho | ich existiere
υπογράφω | ipográfo | ich unterschreibe
υπόσχομαι | ipóschome | ich verspreche
φαίνεται | fénete | es scheint
φροντίζω | frondízo | ich kümmere mich
φτιάχνω | ftiáchno | ich stelle her / bereite zu
φυτεύω | fitévo | ich pflanze
φωνάζω | fonázo | ich rufe laut / schreie
χαιρετάω | cheretáo | ich grüße
χάνομαι | chánome | ich verirre mich
χρησιμοποιώ | chrisimopió | ich benutze
χρωστάω | chrostáo | ich schulde
ψήνω | psíno | ich backe / grille
ψωνίζω | psonízo | ich kaufe ein
απολαμβάνω | apolamváno | ich genieße
αποχαιρετώ | apocheretó | ich verabschiede mich
ανάβω | anávo | ich zünde an / schalte ein
γεμίζω | jemízo | ich fülle
αδειάζω | adiázo | ich leere
κατεβάζω | katevázo | ich lade herunter / hole herunter
ανεβάζω | anevázo | ich lade hoch / bringe hinauf
χτυπάω | chtipáo | ich schlage / klopfe
σπρώχνω | spróchno | ich drücke / schiebe
τραβάω | traváo | ich ziehe
κουνάω | kunáo | ich bewege / winke
κρύβω | krívo | ich verstecke
επιστρέφω | epistréfo | ich gebe zurück
εμπιστεύομαι | embistévome | ich vertraue
θαυμάζω | thavmázo | ich bewundere
κουβεντιάζω | kuvendiázo | ich plaudere
συζητάω | sizitáo | ich diskutiere
μεταφράζω | metafrázo | ich übersetze
επαναλαμβάνω | epanalamváno | ich wiederhole
προφέρω | proféro | ich spreche aus
ακούγεται | akújete | es klingt
μυρίζει | mirízi | es riecht
χρειάζεται | chriázete | es ist nötig
αξίζει | axízi | es lohnt sich
επιτρέπεται | epitrépete | es ist erlaubt
απαγορεύεται | apagorévete | es ist verboten
συμβαίνει | simvéni | es passiert
γίνεται | jínete | es geht / ist möglich
αρκεί | arkí | es reicht
πονάει | ponái | es tut weh
κλείνω ραντεβού | klíno randevú | ich mache einen Termin aus
κάνω λάθος | káno láthos | ich irre mich
κάνω βόλτα | káno vólta | ich gehe spazieren
κάνω διακοπές | káno diakopés | ich mache Urlaub
κάνω ψώνια | káno psónia | ich gehe einkaufen
κάνω κράτηση | káno krátisi | ich reserviere
παίρνω τηλέφωνο | pérno tiléfono | ich rufe an (umgangssprachlich)
βάζω βενζίνη | vázo venzíni | ich tanke
περνάω καλά | pernáo kalá | ich habe eine schöne Zeit
τα καταφέρνω | ta kataférno | ich schaffe es
έχω δίκιο | écho díkio | ich habe recht
έχω άδικο | écho ádiko | ich habe unrecht
έχω χρόνο | écho chróno | ich habe Zeit
νυστάζω | nistázo | ich bin schläfrig
ιδρώνω | idróno | ich schwitze
αναπνέω | anapnéo | ich atme
ζεσταίνομαι | zesténome | mir ist warm
ξυρίζομαι | xirízome | ich rasiere mich
χτενίζομαι | chtenízome | ich kämme mich
βουρτσίζω | burtsízo | ich bürste / putze (Zähne)
πλένομαι | plénome | ich wasche mich
ξεχωρίζω | xechorízo | ich unterscheide
συγκρίνω | singríno | ich vergleiche
ψηφίζω | psifízo | ich wähle (politisch)
ενημερώνω | enimeróno | ich informiere
γιορτάζω | jiortázo | ich feiere
καλωσορίζω | kalosorízo | ich heiße willkommen
χωρίζω | chorízo | ich trenne mich
ερωτεύομαι | erotévome | ich verliebe mich

@adj
ανοιχτός | anichtós | offen
κλειστός | klistós | zu
δυνατός | dinatós | stark
αδύνατος | adínatos | schwach / dünn
χοντρός | chondrós | dick
λεπτός | leptós | schlank
πλούσιος | plúsios | reich
φτωχός | ftochós | arm
σημαντικός | simandikós | wichtig
χρήσιμος | chrísimos | nützlich
άχρηστος | áchristos | nutzlos
επικίνδυνος | epikíndinos | gefährlich
ασφαλής | asfalís | sicher (ungefährlich)
δωρεάν | doreán | kostenlos
δημόσιος | dimósios | öffentlich
ιδιωτικός | idiotikós | privat
διάσημος | diásimos | berühmt
γνωστός | gnostós | bekannt
άγνωστος | ágnostos | unbekannt
ξένος | xénos | fremd / ausländisch
τοπικός | topikós | örtlich / lokal
παραδοσιακός | paradosiakós | traditionell
σύγχρονος | sínchronos | modern
αρχαίος | archéos | antik
ιστορικός | istorikós | historisch
ζωντανός | zondanós | lebendig
νεκρός | nekrós | tot
στεγνός | stegnós | trocken
βρεγμένος | vregménos | nass
υγρός | igrós | feucht
μαλακός | malakós | weich
σκληρός | sklirós | hart
καυτός | kaftós | glühend heiß
παγωμένος | pagoménos | eiskalt / gefroren
κατειλημμένος | katiliménos | besetzt
διαθέσιμος | diathésimos | verfügbar
απλός | aplós | schlicht / einfach
περίπλοκος | períplokos | kompliziert
τακτοποιημένος | taktopiiménos | ordentlich
ακατάστατος | akatástatos | unordentlich
άνετος | ánetos | bequem
ίσιος | ísios | gerade
στρογγυλός | strongilós | rund
τετράγωνος | tetrágonos | quadratisch
βαθύς | vathís | tief
ρηχός | richós | flach (Wasser)
χαμηλός | chamilós | niedrig
πλατύς | platís | breit
μακρινός | makrinós | fern
κοντινός | kondinós | nahe gelegen
ίδιος | ídios | gleich / derselbe
διαφορετικός | diaforetikós | unterschiedlich
όμοιος | ómios | ähnlich
κανονικός | kanonikós | normal
παράξενος | paráxenos | seltsam
συνηθισμένος | sinithisménos | gewöhnlich
σπάνιος | spánios | selten / rar
μοναδικός | monadikós | einzigartig
άνοστος | ánostos | fade
ώριμος | órimos | reif
ωμός | omós | roh
μπαγιάτικος | bajiátikos | altbacken
πεινασμένος | pinasménos | hungrig
διψασμένος | dipsasménos | durstig
ξύπνιος | xípnios | wach
μεθυσμένος | methisménos | betrunken
γυμνός | gimnós | nackt
ντυμένος | diménos | angezogen
χαλασμένος | chalasménos | kaputt / verdorben
σπασμένος | spasménos | zerbrochen
μεταχειρισμένος | metachirisménos | gebraucht

@essen
το κρουασάν | to kruasán | das Croissant
τα δημητριακά | ta dimitriaká | das Müsli
το ζαμπόν | to zambón | der Schinken
το μπέικον | to béikon | der Speck
η ομελέτα | i omeléta | das Omelett
τα αυγά μάτια | ta avgá mátia | die Spiegeleier
το τοστ | to tost | der Toast
η πίτσα | i pítsa | die Pizza
το μπέργκερ | to bérger | der Burger
η πίτα | i píta | das Fladenbrot
το πιτόγυρο | to pitójiro | das Gyros-Pita
η φασολάδα | i fasoláda | die Bohnensuppe
οι φακές | i fakés | die Linsen
τα ρεβίθια | ta revíthia | die Kichererbsen
η φάβα | i fáva | das Erbsenpüree (Fava)
το σαγανάκι | to saganáki | der gebratene Käse (Saganaki)
η γραβιέρα | i graviéra | der Graviera-Käse
η μυζήθρα | i mizíthra | der Mizithra-Käse
το χαλούμι | to chalúmi | der Halloumi
το στιφάδο | to stifádo | der Schmortopf (Stifado)
το κλέφτικο | to kléftiko | das Lamm aus dem Ofen (Kleftiko)
η μπριζόλα | i brizóla | das Kotelett
το φιλέτο | to filéto | das Filet
η γαλοπούλα | i galopúla | der Truthahn
το κουνέλι | to kunéli | das Kaninchen
ο σολομός | o solomós | der Lachs
ο τόνος | o tónos | der Thunfisch
οι σαρδέλες | i sardéles | die Sardinen
ο γαύρος | o gávros | die Sardelle
τα μύδια | ta mídia | die Miesmuscheln
ο αστακός | o astakós | der Hummer
η σουπιά | i supiá | die Sepia
το μαρούλι | to marúli | der Kopfsalat
το λάχανο | to láchano | der Kohl
το σπανάκι | to spanáki | der Spinat
το μπρόκολο | to brókolo | der Brokkoli
το κουνουπίδι | to kunupídi | der Blumenkohl
τα μανιτάρια | ta manitária | die Pilze
το καλαμπόκι | to kalambóki | der Mais
ο αρακάς | o arakás | die Erbsen
οι ελιές | i eliés | die Oliven
η κάπαρη | i kápari | die Kapern
ο μαϊντανός | o maindanós | die Petersilie
ο άνηθος | o ánithos | der Dill
η ρίγανη | i rígani | der Oregano
ο βασιλικός | o vasilikós | das Basilikum
η κανέλα | i kanéla | der Zimt
ο δυόσμος | o diósmos | die Minze
το αχλάδι | to achládi | die Birne
το κεράσι | to kerási | die Kirsche
το δαμάσκηνο | to damáskino | die Pflaume
το ρόδι | to ródi | der Granatapfel
ο ανανάς | o ananás | die Ananas
το ακτινίδιο | to aktinídio | die Kiwi
τα καρύδια | ta karídia | die Walnüsse
τα αμύγδαλα | ta amígdala | die Mandeln
τα φιστίκια | ta fistíkia | die Pistazien
το λουκούμι | to lukúmi | das Lukumi (Geleekonfekt)
η μπουγάτσα | i bugátsa | die Bougatsa (Cremetasche)
το γαλακτομπούρεκο | to galaktobúreko | der Grießpudding im Blätterteig
ο χαλβάς | o chalvás | der Halva
το ρυζόγαλο | to rizógalo | der Milchreis
η τούρτα | i túrta | die Torte
το μπισκότο | to biskóto | der Keks
η κρέμα | i kréma | die Creme / der Pudding
το ποτήρι κρασί | to potíri krasí | das Glas Wein
το καραφάκι | to karafáki | die kleine Karaffe
η ρετσίνα | i retsína | der Retsina
το μεταλλικό νερό | to metallikó neró | das Mineralwasser
ο καφές φίλτρου | o kafés fíltru | der Filterkaffee
ο καπουτσίνο | o kaputsíno | der Cappuccino
το γάλα σόγιας | to gála sójias | die Sojamilch
το τσάι του βουνού | to tsái tu vunú | der Bergtee
η πορτοκαλάδα | i portokaláda | die Orangenlimonade
το κρασί του σπιτιού | to krasí tu spitiú | der Hauswein
Τι έχετε για επιδόρπιο; | ti échete ja epidórpio? | Was haben Sie zum Nachtisch?
Είναι πικάντικο; | íne pikándiko? | Ist es scharf?
Χωρίς πάγο | chorís págo | Ohne Eis
Λίγο ακόμα, παρακαλώ | lígo akóma, parakaló | Noch etwas, bitte
Άλλο ένα, παρακαλώ | állo éna, parakaló | Noch eins, bitte
Το φαγητό είναι κρύο | to fajitó íne krío | Das Essen ist kalt
Δεν παρήγγειλα αυτό | den paríngila aftó | Das habe ich nicht bestellt
Έχετε κάτι χωρίς γλουτένη; | échete káti chorís gluténi? | Haben Sie etwas ohne Gluten?
Για εδώ ή για πακέτο; | ja edó i ja pakéto? | Zum Hieressen oder zum Mitnehmen?
Για πακέτο | ja pakéto | Zum Mitnehmen

@haus
το σαλόνι | to salóni | das Wohnzimmer
η κρεβατοκάμαρα | i krevatokámara | das Schlafzimmer
η τραπεζαρία | i trapezaría | das Esszimmer
ο διάδρομος | o diádromos | der Flur
η αυλή | i avlí | der Hof
η ταράτσα | i tarátsa | die Dachterrasse
η στέγη | i stéji | das Dach
ο τοίχος | o tíchos | die Wand
το πάτωμα | to pátoma | der Fußboden
το ταβάνι | to taváni | die Zimmerdecke
το υπόγειο | to ipójio | der Keller
το γκαράζ | to garáz | die Garage
ο καναπές | o kanapés | das Sofa
η πολυθρόνα | i polithróna | der Sessel
το ράφι | to ráfi | das Regal
το συρτάρι | to sirtári | die Schublade
ο καθρέφτης | o kathréftis | der Spiegel
το χαλί | to chalí | der Teppich
η κουρτίνα | i kurtína | der Vorhang
η λάμπα | i lámba | die Lampe
ο νεροχύτης | o nerochítis | die Spüle
η βρύση | i vrísi | der Wasserhahn
ο φούρνος μικροκυμάτων | o fúrnos mikrokimáton | die Mikrowelle
το πλυντήριο | to plindírio | die Waschmaschine
το πλυντήριο πιάτων | to plindírio piáton | die Spülmaschine
η κατσαρόλα | i katsaróla | der Kochtopf
το τηγάνι | to tigáni | die Pfanne
ο βραστήρας | o vrastíras | der Wasserkocher
η καφετιέρα | i kafetiéra | die Kaffeemaschine
η μπανιέρα | i baniéra | die Badewanne
ο νιπτήρας | o niptíras | das Waschbecken
η οδοντόβουρτσα | i odondóvurtsa | die Zahnbürste
η οδοντόκρεμα | i odondókrema | die Zahnpasta
το σαμπουάν | to sambuán | das Shampoo
το χαρτί υγείας | to chartí ijías | das Toilettenpapier
το πιστολάκι | to pistoláki | der Föhn
η χτένα | i chténa | der Kamm
η σκούπα | i skúpa | der Besen / Staubsauger
τα σκουπίδια | ta skupídia | der Müll
ο κάδος | o kádos | die Mülltonne
η ανακύκλωση | i anakíklosi | das Recycling
το απορρυπαντικό | to aporripandikó | das Waschmittel
το σίδερο | to sídero | das Bügeleisen
η πρίζα | i príza | die Steckdose
ο διακόπτης | o diakóptis | der Lichtschalter
η θέρμανση | i thérmansi | die Heizung
το καλοριφέρ | to kalorifér | der Heizkörper
το τζάκι | to dzáki | der Kamin
ο θερμοσίφωνας | o thermosífonas | der Warmwasserboiler
ο ηλιακός θερμοσίφωνας | o iliakós thermosífonas | der Solarboiler
το ρεύμα | to révma | der Strom
το φυσικό αέριο | to fisikó aério | das Erdgas
το ενοίκιο | to eníkio | die Miete
ο ιδιοκτήτης | o idioktítis | der Vermieter / Eigentümer
ο ενοικιαστής | o enikiastís | der Mieter
η πολυκατοικία | i polikatikía | das Mehrfamilienhaus
η μονοκατοικία | i monokatikía | das Einfamilienhaus
το κουδούνι | to kudúni | die Klingel
η κλειδαριά | i klidariá | das Türschloss
το ψαλίδι | to psalídi | die Schere
το σφουγγάρι | to sfungári | der Schwamm
η σφουγγαρίστρα | i sfungarístra | der Wischmopp
η κρεμάστρα | i kremástra | der Kleiderbügel
το κερί | to kerí | die Kerze
το βάζο | to vázo | die Vase
η γλάστρα | i glástra | der Blumentopf

@freizeit
ο ελεύθερος χρόνος | o eléftheros chrónos | die Freizeit
το χόμπι | to chóbi | das Hobby
ο αθλητισμός | o athlitismós | der Sport
το ποδόσφαιρο | to podósfero | der Fußball
το μπάσκετ | to básket | der Basketball
το τένις | to ténis | das Tennis
το βόλεϊ | to vólei | der Volleyball
η κολύμβηση | i kolímvisi | der Schwimmsport
η πεζοπορία | i pezoporía | das Wandern
η ποδηλασία | i podilasía | das Radfahren
το τρέξιμο | to tréximo | das Joggen
η γυμναστική | i gimnastikí | die Gymnastik
το γυμναστήριο | to gimnastírio | das Fitnessstudio
οι καταδύσεις | i katadísis | das Tauchen
το σέρφινγκ | to sérfing | das Surfen
το θαλάσσιο σκι | to thalássio ski | das Wasserskifahren
το καγιάκ | to kajiák | das Kajak
η ιστιοπλοΐα | i istioploía | das Segeln
το ψάρεμα | to psárema | das Angeln
η ορειβασία | i orivasía | das Bergsteigen
το σκι | to ski | das Skifahren
η μπάλα | i bála | der Ball
η ομάδα | i omáda | die Mannschaft
ο αγώνας | o agónas | das Spiel / der Wettkampf
το γήπεδο | to jípedo | das Stadion / Spielfeld
ο νικητής | o nikitís | der Sieger
το γκολ | to gol | das Tor (Sport)
το τάβλι | to távli | das Backgammon (Tavli)
η τράπουλα | i trápula | das Kartenspiel
το σκάκι | to skáki | das Schach
το παιχνίδι | to pechnídi | das Spiel / Spielzeug
η ζωγραφική | i zografikí | die Malerei
η ανάγνωση | i anágnosi | das Lesen
ο χορός | o chorós | der Tanz
το συρτάκι | to sirtáki | der Sirtaki
το μπουζούκι | to buzúki | die Bouzouki
η κιθάρα | i kithára | die Gitarre
το πιάνο | to piáno | das Klavier
η συναυλία | i sinavlía | das Konzert
το φεστιβάλ | to festivál | das Festival
το πανηγύρι | to panijíri | das Dorffest
η βόλτα | i vólta | der Spaziergang
η κρουαζιέρα | i kruaziéra | die Kreuzfahrt
η ξενάγηση | i xenájisi | die Führung
η έκθεση | i ékthesi | die Ausstellung
ο ζωολογικός κήπος | o zoologikós kípos | der Zoo
το λούνα παρκ | to lúna park | der Freizeitpark
το υδάτινο πάρκο | to idátino párko | der Wasserpark
η νυχτερινή ζωή | i nichteriní zoí | das Nachtleben
η διασκέδαση | i diaskédasi | die Unterhaltung
η παράσταση | i parástasi | die Vorstellung
ο ηθοποιός | o ithopiós | der Schauspieler
ο τραγουδιστής | o tragudistís | der Sänger
το περιοδικό | to periodikó | die Zeitschrift
η σειρά | i sirá | die Serie / Reihe
Τι κάνεις στον ελεύθερο χρόνο σου; | ti kánis ston eléfthero chróno su? | Was machst du in deiner Freizeit?
Μου αρέσει το διάβασμα | mu arési to diávasma | Ich lese gern
Παίζεις τάβλι; | pézis távli? | Spielst du Tavli?
Ποια ομάδα υποστηρίζεις; | pia omáda ipostirízis? | Welche Mannschaft unterstützt du?
Πάμε βόλτα; | páme vólta? | Gehen wir spazieren?
Πού μπορώ να νοικιάσω ποδήλατο; | pu boró na nikiáso podílato? | Wo kann ich ein Fahrrad mieten?
Πόσο κοστίζει η είσοδος; | póso kostízi i ísodos? | Was kostet der Eintritt?
Πάμε για χορό | páme ja choró | Gehen wir tanzen

@tiere
το ζώο | to zóo | das Tier
το άλογο | to álogo | das Pferd
ο γάιδαρος | o gáidaros | der Esel
η αγελάδα | i ageláda | die Kuh
το γουρούνι | to gurúni | das Schwein
η κότα | i kóta | das Huhn
ο κόκορας | o kókoras | der Hahn
η πάπια | i pápia | die Ente
το ποντίκι | to pondíki | die Maus
ο λαγός | o lagós | der Hase
η αλεπού | i alepú | der Fuchs
ο λύκος | o líkos | der Wolf
η αρκούδα | i arkúda | der Bär
το φίδι | to fídi | die Schlange
η σαύρα | i sávra | die Eidechse
η χελώνα | i chelóna | die Schildkröte
ο βάτραχος | o vátrachos | der Frosch
το δελφίνι | to delfíni | der Delfin
η φώκια | i fókia | die Robbe
ο καρχαρίας | o karcharías | der Hai
η μέδουσα | i médusa | die Qualle
ο αχινός | o achinós | der Seeigel
το καβούρι | to kavúri | die Krabbe
ο γλάρος | o gláros | die Möwe
ο αετός | o aetós | der Adler
το περιστέρι | to peristéri | die Taube
το χελιδόνι | to chelidóni | die Schwalbe
η πεταλούδα | i petalúda | der Schmetterling
η μύγα | i míga | die Fliege
το μυρμήγκι | to mirmíngi | die Ameise
η αράχνη | i aráchni | die Spinne
ο τζίτζικας | o dzídzikas | die Zikade
η κατσαρίδα | i katsarída | die Kakerlake
η φωλιά | i foliá | das Nest
το φυτό | to fitó | die Pflanze
το φύλλο | to fílo | das Blatt
το κλαδί | to kladí | der Ast
η ρίζα | i ríza | die Wurzel
το γρασίδι | to grasídi | das Gras
το τριαντάφυλλο | to triandáfilo | die Rose
ο πεύκος | o péfkos | die Kiefer
το κυπαρίσσι | to kiparíssi | die Zypresse
το ελαιόδεντρο | to eleódendro | der Olivenbaum
η συκιά | i sikiá | der Feigenbaum
η λεμονιά | i lemoniá | der Zitronenbaum
η βουκαμβίλια | i vukamvília | die Bougainvillea
το γιασεμί | to jiasemí | der Jasmin
ο θάμνος | o thámnos | der Strauch
ο κάκτος | o káktos | der Kaktus

@kultur
ο πολιτισμός | o politismós | die Kultur
η ιστορία | i istoría | die Geschichte
η αρχαιότητα | i archeótita | die Antike
οι αρχαίοι Έλληνες | i archéi éllines | die alten Griechen
ο θεός | o theós | der Gott
η θεά | i theá | die Göttin
η μυθολογία | i mithología | die Mythologie
ο Δίας | o días | Zeus
η Αθηνά | i athiná | Athene
ο Ποσειδώνας | o posidónas | Poseidon
η Ακρόπολη | i akrópoli | die Akropolis
ο Παρθενώνας | o parthenónas | der Parthenon
το αρχαίο θέατρο | to archéo théatro | das antike Theater
το άγαλμα | to ágalma | die Statue
η κολόνα | i kolóna | die Säule
τα ερείπια | ta erípia | die Ruinen
η ανασκαφή | i anaskafí | die Ausgrabung
ο αμφορέας | o amforéas | die Amphore
το ψηφιδωτό | to psifidotó | das Mosaik
η τέχνη | i téchni | die Kunst
ο καλλιτέχνης | o kallitéchnis | der Künstler
ο πίνακας | o pínakas | das Gemälde
η γκαλερί | i galerí | die Galerie
η αρχιτεκτονική | i architektonikí | die Architektur
η παράδοση | i parádosi | die Tradition
το έθιμο | to éthimo | der Brauch
η θρησκεία | i thriskía | die Religion
ορθόδοξος | orthódoxos | orthodox
ο παπάς | o papás | der Priester
η εικόνα | i ikóna | die Ikone / das Bild
το καντήλι | to kandíli | das Öllämpchen
η λειτουργία | i liturjía | der Gottesdienst
το ξωκλήσι | to xoklísi | die Kapelle
ο άγιος | o ájios | der Heilige
η Παναγία | i panajía | die Muttergottes
ο Δεκαπενταύγουστος | o dekapendávgustos | Mariä Himmelfahrt (15. August)
η Μεγάλη Εβδομάδα | i megáli evdomáda | die Karwoche
η Ανάσταση | i anástasi | die Auferstehung (Ostern)
Χριστός Ανέστη! | christós anésti! | Christus ist auferstanden!
Αληθώς Ανέστη! | alithós anésti! | Er ist wahrhaftig auferstanden!
τα κόκκινα αυγά | ta kókkina avgá | die roten Ostereier
το γλέντι | to glénti | die Feier / das Gelage
ο γάμος | o gámos | die Hochzeit
η βάφτιση | i váftisi | die Taufe
η ονομαστική γιορτή | i onomastikí jiortí | der Namenstag
η σημαία | i siméa | die Flagge
η εθνική γιορτή | i ethnikí jiortí | der Nationalfeiertag
η λογοτεχνία | i logotechnía | die Literatur
ο ποιητής | o piitís | der Dichter
το ποίημα | to píima | das Gedicht
η φιλοσοφία | i filosofía | die Philosophie
η δημοκρατία | i dimokratía | die Demokratie

@gefuehl
το συναίσθημα | to sinésthima | das Gefühl
η ευτυχία | i eftichía | das Glücklichsein
η λύπη | i lípi | die Traurigkeit
ο φόβος | o fóvos | die Angst
ο θυμός | o thimós | die Wut
η έκπληξη | i ékplixi | die Überraschung
η ελπίδα | i elpída | die Hoffnung
η νοσταλγία | i nostalgía | das Heimweh / die Nostalgie
η μοναξιά | i monaxiá | die Einsamkeit
το άγχος | to ánchos | der Stress
η ζήλια | i zília | die Eifersucht
η ντροπή | i dropí | die Scham
η εμπιστοσύνη | i embistosíni | das Vertrauen
ο έρωτας | o érotas | die Verliebtheit / Leidenschaft
η φιλία | i filía | die Freundschaft
το φιλί | to filí | der Kuss
η αγκαλιά | i angaliá | die Umarmung
το χαμόγελο | to chamójelo | das Lächeln
το δάκρυ | to dákri | die Träne
το κέφι | to kéfi | die gute Laune
το μεράκι | to meráki | die Hingabe (Meraki)
η φιλοξενία | i filoxenía | die Gastfreundschaft
Είμαι χαρούμενος | íme charúmenos | Ich bin froh
Είμαι κουρασμένος | íme kurasménos | Ich bin müde
Χαίρομαι πολύ | chérome polí | Ich freue mich sehr
Λυπάμαι | lipáme | Es tut mir leid
Λυπάμαι πολύ | lipáme polí | Es tut mir sehr leid
Μου λείπεις | mu lípis | Ich vermisse dich
Σ' αγαπώ | s' agapó | Ich liebe dich
Είσαι πολύ ευγενικός | íse polí evjenikós | Du bist sehr freundlich
Τι έπαθες; | ti épathes? | Was ist mit dir los?
Μην ανησυχείς | min anisichís | Mach dir keine Sorgen
Ηρέμησε | irémise | Beruhige dich
Έχω κέφι | écho kéfi | Ich bin gut gelaunt
Δεν έχω διάθεση | den écho diáthesi | Ich habe keine Lust
Έχω όρεξη | écho órexi | Ich habe Appetit / Lust
Φοβάμαι λίγο | fováme lígo | Ich habe ein bisschen Angst
λογικός | logikós | vernünftig
ηλίθιος | ilíthios | dumm
τρελός | trelós | verrückt
γενναίος | jennéos | mutig
ντροπαλός | dropalós | schüchtern
τεμπέλης | tembélis | faul
εργατικός | ergatikós | fleißig
ειλικρινής | ilikrinís | ehrlich
γενναιόδωρος | jenneódoros | großzügig
υπομονετικός | ipomonetikós | geduldig
ευχάριστος | efcháristos | angenehm
δυσάρεστος | disárestos | unangenehm
ήρεμος | íremos | gelassen
νευρικός | nevrikós | nervös
περήφανος | perífanos | stolz
ζηλιάρης | ziliáris | eifersüchtig
ερωτευμένος | erotevménos | verliebt
απογοητευμένος | apogoitevménos | enttäuscht
ανήσυχος | anísichos | besorgt
αγχωμένος | anchoménos | gestresst

@medien
ο υπολογιστής | o ipologistís | der Computer
το λάπτοπ | to láptop | der Laptop
το τάμπλετ | to táblet | das Tablet
η οθόνη | i othóni | der Bildschirm
το πληκτρολόγιο | to pliktrolójio | die Tastatur
ο εκτυπωτής | o ektipotís | der Drucker
το καλώδιο | to kalódio | das Kabel
τα ακουστικά | ta akustiká | die Kopfhörer
το μήνυμα | to mínima | die Nachricht
το email | to ímeil | die E-Mail
η ιστοσελίδα | i istoselída | die Webseite
η εφαρμογή | i efarmojí | die App
το σήμα | to síma | der Empfang / das Signal
το ραδιόφωνο | to radiófono | das Radio
οι ειδήσεις | i idísis | die Nachrichten (TV)
το κανάλι | to kanáli | der Fernsehsender
η διαφήμιση | i diafímisi | die Werbung
τα μέσα κοινωνικής δικτύωσης | ta mésa kinonikís diktíosis | die sozialen Medien
η ανάρτηση | i anártisi | der Beitrag (Post)
το βίντεο | to vídeo | das Video
η αναζήτηση | i anazítisi | die Suche
το αρχείο | to archío | die Datei
η σύνδεση | i síndesi | die Verbindung
το δίκτυο | to díktio | das Netzwerk
η μνήμη | i mními | der Speicher / das Gedächtnis
η κάρτα SIM | i kárta sim | die SIM-Karte
τα δεδομένα | ta dedoména | die mobilen Daten
το τηλεφώνημα | to tilefónima | der Anruf
Δεν έχω σήμα | den écho síma | Ich habe keinen Empfang
Η μπαταρία μου τελείωσε | i bataría mu telíose | Mein Akku ist leer
Μπορώ να φορτίσω το κινητό μου; | boró na fortíso to kinitó mu? | Kann ich mein Handy aufladen?
Έχετε Wi-Fi; | échete wai-fai? | Haben Sie WLAN?
Στείλε μου μήνυμα | stíle mu mínima | Schick mir eine Nachricht
Θα σου στείλω τη φωτογραφία | tha su stílo ti fotografía | Ich schicke dir das Foto
Ποιο είναι το email σου; | pio íne to ímeil su? | Wie ist deine E-Mail-Adresse?
Δεν λειτουργεί το ίντερνετ | den liturjí to índernet | Das Internet funktioniert nicht

@koerper
το μέτωπο | to métopo | die Stirn
το μάγουλο | to mágulo | die Wange
τα χείλη | ta chíli | die Lippen
το πηγούνι | to pigúni | das Kinn
ο αγκώνας | o angónas | der Ellbogen
ο καρπός | o karpós | das Handgelenk
το νύχι | to níchi | der Fingernagel
το στήθος | to stíthos | die Brust
η μέση | i mési | die Taille / der untere Rücken
ο αστράγαλος | o astrágalos | der Knöchel
η φτέρνα | i ftérna | die Ferse
το κόκαλο | to kókalo | der Knochen
το αίμα | to éma | das Blut
το στομάχι | to stomáchi | der Magen
οι πνεύμονες | i pnévmones | die Lunge
το συκώτι | to sikóti | die Leber
το νεφρό | to nefró | die Niere
ο εγκέφαλος | o engéfalos | das Gehirn
η πίεση | i píesi | der Blutdruck
ο διαβήτης | o diavítis | der Diabetes
η γρίπη | i grípi | die Grippe
ο ιός | o iós | das Virus
η μόλυνση | i mólinsi | die Infektion
η ναυτία | i naftía | die Übelkeit
ο εμετός | o emetós | das Erbrechen
η ζαλάδα | i zaláda | der Schwindel
η δυσκοιλιότητα | i diskiliótita | die Verstopfung
το κάταγμα | to kátagma | der Knochenbruch
η πληγή | i plijí | die Wunde
το διάστρεμμα | to diástremma | die Verstauchung
η συνταγή | i sindají | das Rezept
η ένεση | i énesi | die Spritze
ο επίδεσμος | o epídesmos | der Verband
ο λευκοπλάστης | o lefkoplástis | das Pflaster
το θερμόμετρο | to thermómetro | das Fieberthermometer
τα παυσίπονα | ta pafsípona | die Schmerzmittel
τα αντιβιοτικά | ta andiviotiká | die Antibiotika
το σιρόπι | to sirópi | der Hustensaft
οι σταγόνες | i stagónes | die Tropfen
το ραντεβού | to randevú | der Termin
έγκυος | éngios | schwanger
Είμαι έγκυος | íme éngios | Ich bin schwanger
Έχω πυρετό | écho piretó | Ich habe Fieber
Έχω διαβήτη | écho diavíti | Ich habe Diabetes
Κόπηκα | kópika | Ich habe mich geschnitten
Έπεσα | épesa | Ich bin gestürzt
Πού είναι το πλησιέστερο φαρμακείο; | pu íne to plisiéstero farmakío? | Wo ist die nächste Apotheke?
Χρειάζομαι κάτι για τον βήχα | chriázome káti ja ton vícha | Ich brauche etwas gegen Husten
Πόσες φορές την ημέρα; | póses forés tin iméra? | Wie oft am Tag?
Έχω ασφάλεια | écho asfália | Ich bin versichert
το εφημερεύον φαρμακείο | to efimerévon farmakío | die Notdienstapotheke

@reise
η απογείωση | i apojíosi | der Start (Flugzeug)
η προσγείωση | i prosjíosi | die Landung
ο πιλότος | o pilótos | der Pilot
η αεροσυνοδός | i aerosinodós | die Flugbegleiterin
η κάρτα επιβίβασης | i kárta epivívasis | die Bordkarte
ο έλεγχος διαβατηρίων | o élenchos diavatiríon | die Passkontrolle
το τελωνείο | to telonío | der Zoll
η θέση | i thési | der Sitzplatz
η θέση στο παράθυρο | i thési sto paráthiro | der Fensterplatz
η χειραποσκευή | i chiraposkeví | das Handgepäck
η ζώνη ασφαλείας | i zóni asfalías | der Sicherheitsgurt
το κατάστρωμα | to katástroma | das Deck
η καμπίνα | i kabína | die Kabine
η γραμμή | i grammí | die Linie
το ταξίμετρο | to taxímetro | das Taxameter
η εθνική οδός | i ethnikí odós | die Nationalstraße / Autobahn
τα διόδια | ta diódia | die Maut
η κίνηση | i kínisi | der Verkehr
το μποτιλιάρισμα | to botiliárisma | der Stau
το ατύχημα | to atíchima | der Unfall
το λάστιχο | to lásticho | der Reifen
η βλάβη | i vlávi | die Panne
το συνεργείο | to sinerjío | die Autowerkstatt
το τιμόνι | to timóni | das Lenkrad
τα φρένα | ta fréna | die Bremsen
το κράνος | to krános | der Helm
η πλήρης ασφάλεια | i plíris asfália | die Vollkasko
ο προορισμός | o proorismós | das Reiseziel
η διαδρομή | i diadromí | die Strecke
η απόσταση | i apóstasi | die Entfernung
το χιλιόμετρο | to chiliómetro | der Kilometer
το ταξιδιωτικό γραφείο | to taxidiotikó grafío | das Reisebüro
ο ταξιδιωτικός οδηγός | o taxidiotikós odigós | der Reiseführer (Buch)
τα αξιοθέατα | ta axiothéata | die Sehenswürdigkeiten
το τουριστικό γραφείο | to turistikó grafío | die Touristeninformation
Έχασα την πτήση μου | échasa tin ptísi mu | Ich habe meinen Flug verpasst
Η βαλίτσα μου χάθηκε | i valítsa mu cháthike | Mein Koffer ist verloren gegangen
Είναι ελεύθερη αυτή η θέση; | íne eléftheri aftí i thési? | Ist dieser Platz frei?
Πού να κατέβω; | pu na katévo? | Wo muss ich aussteigen?
Το αυτοκίνητο χάλασε | to aftokínito chálase | Das Auto ist kaputt
Γεμίστε το, παρακαλώ | jemíste to, parakaló | Volltanken, bitte
Πού μπορώ να παρκάρω; | pu boró na parkáro? | Wo kann ich parken?
Πόσο κάνει μέχρι το λιμάνι; | póso káni méchri to limáni? | Was kostet es bis zum Hafen?

@stadt
το δημαρχείο | to dimarchío | das Rathaus
η πρεσβεία | i presvía | die Botschaft
το προξενείο | to proxenío | das Konsulat
το αστυνομικό τμήμα | to astinomikó tmíma | die Polizeiwache
η πυροσβεστική | i pirosvestikí | die Feuerwehr
η βιβλιοθήκη | i vivliothíki | die Bibliothek
το νεκροταφείο | to nekrotafío | der Friedhof
ο φάρος | o fáros | der Leuchtturm
η προκυμαία | i prokiméa | die Uferpromenade
ο πεζόδρομος | o pezódromos | die Fußgängerzone
η λεωφόρος | i leofóros | der Boulevard
η γειτονιά | i jitoniá | das Viertel
το προάστιο | to proástio | der Vorort
το εμπορικό κέντρο | to emborikó kéndro | das Einkaufszentrum
το κομμωτήριο | to kommotírio | der Friseursalon
το κουρείο | to kurío | der Herrenfriseur
το καθαριστήριο | to katharistírio | die Reinigung
το βιβλιοπωλείο | to vivliopolío | die Buchhandlung
το ανθοπωλείο | to anthopolío | der Blumenladen
το κοσμηματοπωλείο | to kosmimatopolío | das Juweliergeschäft
η ψαραγορά | i psaragorá | der Fischmarkt
ο σταθμός λεωφορείων | o stathmós leoforíon | der Busbahnhof
το συντριβάνι | to sindriváni | der Springbrunnen
το κτίριο | to ktírio | das Gebäude
το παγκάκι | to pankáki | die Sitzbank
η ταμπέλα | i tabéla | das Schild
στο τέλος του δρόμου | sto télos tu drómu | am Ende der Straße
στο δεύτερο στενό | sto déftero stenó | in der zweiten Gasse
δίπλα στην εκκλησία | dípla stin ekklisía | neben der Kirche
απέναντι από την τράπεζα | apénandi apó tin trápeza | gegenüber der Bank
μετά το φανάρι | metá to fanári | nach der Ampel
Ψάχνω αυτή τη διεύθυνση | psáchno aftí ti diéfthinsi | Ich suche diese Adresse
Μπορείτε να μου το δείξετε στον χάρτη; | boríte na mu to díxete ston chárti? | Können Sie es mir auf der Karte zeigen?
Πόσα λεπτά με τα πόδια; | pósa leptá me ta pódia? | Wie viele Minuten zu Fuß?
Είναι ανοιχτό σήμερα; | íne anichtó símera? | Ist heute geöffnet?
Τι ώρα κλείνει; | ti óra klíni? | Wann schließt es?

@einkauf
η μπουτίκ | i butík | die Boutique
το κατάστημα ρούχων | to katástima rúchon | das Bekleidungsgeschäft
η ζώνη | i zóni | der Gürtel
η γραβάτα | i graváta | die Krawatte
το σακάκι | to sakáki | das Sakko
το παλτό | to paltó | der Mantel
το τζιν | to dzin | die Jeans
τα εσώρουχα | ta esórucha | die Unterwäsche
το σουτιέν | to sutién | der BH
η πιτζάμα | i pidzáma | der Schlafanzug
το μαντήλι | to mandíli | das Halstuch
το κασκόλ | to kaskól | der Schal
τα γάντια | ta gándia | die Handschuhe
οι μπότες | i bótes | die Stiefel
τα αθλητικά παπούτσια | ta athlitiká papútsia | die Turnschuhe
το κόσμημα | to kósmima | das Schmuckstück
το δαχτυλίδι | to dachtilídi | der Ring
το κολιέ | to kolié | die Halskette
τα σκουλαρίκια | ta skularíkia | die Ohrringe
το βραχιόλι | to vrachióli | das Armband
το άρωμα | to ároma | das Parfüm
τα καλλυντικά | ta kallindiká | die Kosmetik
το βαμβάκι | to vamváki | die Baumwolle
δερμάτινος | dermátinos | aus Leder
μάλλινος | mállinos | aus Wolle
χειροποίητος | chiropíitos | handgemacht
τα κεραμικά | ta keramiká | die Keramik
το θυμαρίσιο μέλι | to thimarísio méli | der Thymianhonig
η εγγύηση | i engíisi | die Garantie
η επιστροφή χρημάτων | i epistrofí chrimáton | die Rückerstattung
η ουρά | i urá | die Warteschlange
η προσφορά | i prosforá | das Angebot
Μου το τυλίγετε για δώρο; | mu to tilíjete ja dóro? | Können Sie es als Geschenk einpacken?
Μπορώ να το αλλάξω; | boró na to alláxo? | Kann ich es umtauschen?
Δεν μου κάνει | den mu káni | Es passt mir nicht
Μου κάνει | mu káni | Es passt mir
Είναι πολύ μεγάλο | íne polí megálo | Es ist zu groß
Είναι πολύ μικρό | íne polí mikró | Es ist zu klein
Το έχετε σε άλλο χρώμα; | to échete se állo chróma? | Haben Sie das in einer anderen Farbe?
Κάνετε έκπτωση; | kánete ékptosi? | Geben Sie Rabatt?
Τι ώρα ανοίγετε; | ti óra aníjete? | Wann öffnen Sie?

@gespraech
Τι συμβαίνει; | ti simvéni? | Was ist los?
Όλα καλά; | óla kalá? | Alles gut?
Όλα καλά | óla kalá | Alles in Ordnung
Τι νέα; | ti néa? | Was gibt's Neues?
Τίποτα το ιδιαίτερο | típota to idiétero | Nichts Besonderes
Πώς πέρασες; | pos pérases? | Wie war's?
Πέρασα πολύ ωραία | pérasa polí oréa | Ich hatte eine tolle Zeit
Τι έκανες χθες; | ti ékanes chthes? | Was hast du gestern gemacht?
Πήγαμε στην παραλία | pígame stin paralía | Wir waren am Strand
Έχεις ξαναέρθει στην Ελλάδα; | échis xanaérthi stin elláda? | Warst du schon mal in Griechenland?
Έρχομαι κάθε χρόνο | érchome káthe chróno | Ich komme jedes Jahr
Ποιο νησί σου αρέσει πιο πολύ; | pio nisí su arési pio polí? | Welche Insel gefällt dir am besten?
Τι μου προτείνεις να δω; | ti mu protínis na do? | Was soll ich mir ansehen?
Αξίζει να πάω; | axízi na páo? | Lohnt es sich hinzugehen?
Είναι μακριά από εδώ; | íne makriá apó edó? | Ist das weit von hier?
Πόσα χρόνια μένεις εδώ; | pósa chrónia ménis edó? | Wie viele Jahre wohnst du schon hier?
Γεννήθηκα εδώ | jenníthika edó | Ich bin hier geboren
Μιλάς πολύ καλά ελληνικά! | milás polí kalá elliniká! | Du sprichst sehr gut Griechisch!
Ευχαριστώ, προσπαθώ | efcharistó, prospathó | Danke, ich gebe mir Mühe
Πώς γράφεται; | pos gráfete? | Wie schreibt man das?
Μπορείς να μου το γράψεις; | borís na mu to grápsis? | Kannst du es mir aufschreiben?
Δεν σε άκουσα | den se ákusa | Ich habe dich nicht gehört
Τι είπες; | ti ípes? | Was hast du gesagt?
Εννοείς…; | ennoís…? | Meinst du …?
Έχεις χρόνο; | échis chróno? | Hast du Zeit?
Θέλεις κάτι να πιεις; | thélis káti na piís? | Möchtest du etwas trinken?
Κερνάω εγώ | kernáo egó | Ich lade dich ein
Την επόμενη φορά κερνάω εγώ | tin epómeni forá kernáo egó | Nächstes Mal zahle ich
Στην υγειά σου! | stin ijiá su! | Auf dich! / Gesundheit!
Πού να πάμε; | pu na páme? | Wohin sollen wir gehen?
Ό,τι θέλεις | ó,ti thélis | Wie du willst
Δεν με νοιάζει | den me niázi | Ist mir egal
Καλή ιδέα! | kalí idéa! | Gute Idee!
Ας πάμε | as páme | Lass uns gehen
Πρέπει να φύγω | prépi na fígo | Ich muss gehen
Ήταν χαρά μου | ítan chará mu | Es war mir eine Freude
Να προσέχεις | na proséchis | Pass auf dich auf
Κράτα επαφή | kráta epafí | Bleib in Kontakt
Θα σου γράψω | tha su grápso | Ich schreibe dir
Τι ώρα ξεκινάμε; | ti óra xekináme? | Wann brechen wir auf?
Είμαι έτοιμος | íme étimos | Ich bin fertig
Περίμενέ με | periméne me | Warte auf mich
Συγγνώμη για την καθυστέρηση | signómi ja tin kathistérisi | Entschuldigung für die Verspätung
Με συγχωρείς | me sinchorís | Entschuldige (du)
Ελάτε μέσα | eláte mésa | Kommen Sie herein
Καθίστε, παρακαλώ | kathíste, parakaló | Setzen Sie sich bitte
Σαν στο σπίτι σας | san sto spíti sas | Fühlen Sie sich wie zu Hause
Τι κάνει η οικογένεια; | ti káni i ikojénia? | Wie geht es der Familie?
Πώς πάει η δουλειά; | pos pái i duliá? | Wie läuft die Arbeit?
Μια χαρά | mia chará | Bestens
Χάλια | chália | Mies
Δεν ξέρω ακόμα | den xéro akóma | Ich weiß es noch nicht
Θα δούμε | tha dúme | Mal sehen
Μακάρι | makári | Hoffentlich
Ελπίζω πως ναι | elpízo pos ne | Ich hoffe es
Αποκλείεται | apoklíete | Ausgeschlossen
Σωστά | sostá | Stimmt
Δεν είναι έτσι | den íne étsi | So ist es nicht
Τι κρίμα! | ti kríma! | Wie schade!
Μην το λες! | min to les! | Sag bloß!
Δεν το πιστεύω! | den to pistévo! | Ich glaub's nicht!
Πολύ ενδιαφέρον | polí endiaféron | Sehr interessant

@zeit
η εποχή | i epochí | die Jahreszeit / Epoche
ο αιώνας | o eónas | das Jahrhundert
η δεκαετία | i dekaetía | das Jahrzehnt
η ημερομηνία | i imerominía | das Datum
το ημερολόγιο | to imerolójio | der Kalender
η προθεσμία | i prothesmía | die Frist
φέτος | fétos | dieses Jahr
πέρσι | pérsi | letztes Jahr
του χρόνου | tu chrónu | nächstes Jahr
την άλλη εβδομάδα | tin álli evdomáda | nächste Woche
την περασμένη εβδομάδα | tin perasméni evdomáda | letzte Woche
αυτόν τον μήνα | aftón ton mína | diesen Monat
τα μεσάνυχτα | ta mesánichta | Mitternacht
η αυγή | i avgí | die Morgendämmerung
το σούρουπο | to súrupo | die Abenddämmerung
Κάθε πότε; | káthe póte? | Wie oft?
μια φορά την εβδομάδα | mia forá tin evdomáda | einmal pro Woche
σπάνια | spánia | selten
συνήθως | siníthos | normalerweise
στο μεταξύ | sto metaxí | inzwischen
επιτέλους | epitélus | endlich
σύντομα | síndoma | in Kürze
τότε | tóte | damals / dann
από τότε | apó tóte | seitdem
μέχρι τότε | méchri tóte | bis dahin
στην ώρα μου | stin óra mu | pünktlich
έγκαιρα | éngera | rechtzeitig
η Πρωτοχρονιά | i protochroniá | Neujahr
η Καθαρά Δευτέρα | i kathará deftéra | Rosenmontag (Beginn der Fastenzeit)

@alltag
το σημειωματάριο | to simiomatário | das Notizbuch
το μολύβι | to molívi | der Bleistift
ο φάκελος | o fákelos | der Umschlag / Ordner
η σφραγίδα | i sfrajída | der Stempel
το έγγραφο | to éngrafo | das Dokument
η αίτηση | i étisi | der Antrag
η υπογραφή | i ipografí | die Unterschrift
ο φακός | o fakós | die Taschenlampe
το σπίρτο | to spírto | das Streichholz
το σκοινί | to skiní | das Seil
η κόλλα | i kólla | der Kleber
το κουτί | to kutí | die Schachtel / Dose
το καλάθι | to kaláthi | der Korb
τα κέρματα | ta kérmata | die Münzen
το χαρτονόμισμα | to chartonómisma | der Geldschein
η τσέπη | i tsépi | die Hosentasche
το μπρελόκ | to brelók | der Schlüsselanhänger
το ξυπνητήρι | to xipnitíri | der Wecker
ο θόρυβος | o thórivos | der Lärm
η ησυχία | i isichía | die Ruhe
η αλήθεια | i alíthia | die Wahrheit
το ψέμα | to pséma | die Lüge
η απόφαση | i apófasi | die Entscheidung
η ευκαιρία | i efkería | die Gelegenheit
η βοήθεια | i voíthia | die Hilfe
ο λόγος | o lógos | der Grund
το αποτέλεσμα | to apotélesma | das Ergebnis
η αλλαγή | i allají | die Änderung
η προσοχή | i prosochí | die Aufmerksamkeit
η συνήθεια | i siníthia | die Gewohnheit
το σχέδιο | to schédio | der Plan
το μυστικό | to mistikó | das Geheimnis
η ερώτηση | i erótisi | die Frage
η απάντηση | i apándisi | die Antwort
η λέξη | i léxi | das Wort
η πρόταση | i prótasi | der Satz / Vorschlag
το λεξικό | to lexikó | das Wörterbuch
το μάθημα | to máthima | die Unterrichtsstunde
η άσκηση | i áskisi | die Übung
η εξήγηση | i exíjisi | die Erklärung
η γνώμη | i gnómi | die Meinung
το παράδειγμα | to parádigma | das Beispiel
για παράδειγμα | ja parádigma | zum Beispiel
η κατάσταση | i katástasi | die Situation
το μέρος | to méros | der Ort / Teil
ο κόσμος | o kósmos | die Welt

@herkunft
η Ολλανδία | i ollandía | die Niederlande
το Βέλγιο | to véljio | Belgien
η Ισπανία | i ispanía | Spanien
η Πορτογαλία | i portogalía | Portugal
η Τουρκία | i turkía | die Türkei
η Πολωνία | i polonía | Polen
η Ρωσία | i rosía | Russland
η Σουηδία | i suidía | Schweden
η Δανία | i danía | Dänemark
οι Ηνωμένες Πολιτείες | i inoménes politíes | die USA
η Αυστραλία | i afstralía | Australien
το Μόναχο | to mónacho | München
η Βιέννη | i viénni | Wien
η Ζυρίχη | i ziríchi | Zürich
το Αμβούργο | to amvúrgo | Hamburg
η Κολωνία | i kolonía | Köln
η Φρανκφούρτη | i frankfúrti | Frankfurt
η Πελοπόννησος | i pelopónnisos | der Peloponnes
οι Κυκλάδες | i kikládes | die Kykladen
η Μύκονος | i míkonos | Mykonos
η Νάξος | i náxos | Naxos
η Χαλκιδική | i chalkidikí | Chalkidiki
τα Χανιά | ta chaniá | Chania
το Ηράκλειο | to iráklio | Heraklion
ο Αυστριακός | o afstriakós | der Österreicher
ο Ελβετός | o elvetós | der Schweizer
ο ξένος | o xénos | der Ausländer
η πρωτεύουσα | i protévusa | die Hauptstadt
η περιοχή | i periochí | die Region
η ηλικία | i ilikía | das Alter
ο δικηγόρος | o dikigóros | der Anwalt
ο λογιστής | o logistís | der Buchhalter
ο αρχιτέκτονας | o architéktonas | der Architekt
ο προγραμματιστής | o programmatistís | der Programmierer
ο ηλεκτρολόγος | o ilektrológos | der Elektriker
ο υδραυλικός | o idravlikós | der Klempner
ο κομμωτής | o kommotís | der Friseur
ο φούρναρης | o fúrnaris | der Bäcker
ο χασάπης | o chasápis | der Metzger
ο ταχυδρόμος | o tachidrómos | der Briefträger
ο επιχειρηματίας | o epichirimatías | der Unternehmer
ο άνεργος | o ánergos | der Arbeitslose
ο μισθός | o misthós | das Gehalt
η σύνταξη | i síndaxi | die Rente
Δουλεύω ως νοσοκόμα | dulévo os nosokóma | Ich arbeite als Krankenschwester
Σπουδάζω ιατρική | spudázo iatrikí | Ich studiere Medizin
Είμαι άνεργος | íme ánergos | Ich bin arbeitslos

@fam
οι παππούδες | i papúdes | die Großeltern
ο ανιψιός | o anipsiós | der Neffe
η ανιψιά | i anipsiá | die Nichte
ο γαμπρός | o gambrós | der Bräutigam / Schwiegersohn
η νύφη | i nífi | die Braut / Schwiegertochter
ο κουνιάδος | o kuniádos | der Schwager
η κουνιάδα | i kuniáda | die Schwägerin
τα δίδυμα | ta dídima | die Zwillinge
ο συγγενής | o singenís | der Verwandte
ο έφηβος | o éfivos | der Jugendliche
ο ενήλικας | o enílikas | der Erwachsene
ο γέρος | o jéros | der alte Mann
η γριά | i griá | die alte Frau
ο κολλητός | o kollitós | der beste Freund (umgangssprachlich)
η παρέα | i paréa | die Clique / Gesellschaft
Αυτός είναι ο άντρας μου | aftós íne o ándras mu | Das ist mein Mann
Αυτή είναι η γυναίκα μου | aftí íne i jinéka mu | Das ist meine Frau

@klein
όταν | ótan | wenn / als (zeitlich)
ενώ | enó | während
αφού | afú | da / nachdem
ώστε | óste | sodass
μήπως | mípos | etwa (in Fragen)
δηλαδή | diladí | das heißt
ωστόσο | ostóso | trotzdem
εκτός από | ektós apó | außer
αντί για | andí ja | statt
προς | pros | in Richtung
μεταξύ | metaxí | zwischen
γύρω από | jíro apó | um … herum
κοντά σε | kondá se | in der Nähe von
πάνω σε | páno se | auf
κάτω από | káto apó | unter
πίσω από | píso apó | hinter
μπροστά από | brostá apó | vor (örtlich)
ούτε… ούτε | úte… úte | weder … noch
είτε… είτε | íte… íte | entweder … oder
κάπου | kápu | irgendwo
πουθενά | puthená | nirgendwo
παντού | pandú | überall
κάποτε | kápote | irgendwann / einst
κάπως | kápos | irgendwie
κάποιος | kápios | jemand
όλος | ólos | ganz
μερικοί | merikí | einige
καθένας | kathénas | jeder Einzelne
τόσο | tóso | so (sehr)
ακόμα και | akóma ke | sogar
μόλις | mólis | gerade erst / sobald
πια | pia | nicht mehr (mit Verneinung)
δεν | den | nicht
μην | min | nicht (Verbot)
πάλι | páli | wieder
μαζί μου | mazí mu | mit mir
χωρίς εμένα | chorís eména | ohne mich
εμένα | eména | mich / mir (betont)
εσένα | eséna | dich / dir (betont)
του | tu | ihm / sein
της | tis | ihr (Besitz)
μας | mas | uns / unser
σας | sas | euch / Ihr
τους | tus | ihnen / ihr (Plural)
"""
