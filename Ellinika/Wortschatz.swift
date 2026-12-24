import Foundation

// Grundwortschatz für den Urlaub: Wörter und feste Wendungen, um sich auf Griechisch zu unterhalten.
// Format: eine Zeile pro Eintrag „Griechisch | Umschrift | Deutsch“, „@kategorie“ wechselt die Kategorie.
// WICHTIG: Neue Einträge nur ganz unten anhängen. Die Position bestimmt die ID,
// unter der der Lernfortschritt (Leitner-Fach) gespeichert ist.
let extraWords: [(String, String, String, Cat)] = {
    var out: [(String, String, String, Cat)] = []
    var cat = Cat.alltag
    for line in [wortschatz, wortschatz2].joined(separator: "\n").split(separator: "\n") {
        let t = line.trimmingCharacters(in: .whitespaces)
        if t.isEmpty { continue }
        if t.hasPrefix("@") { cat = Cat(rawValue: String(t.dropFirst())) ?? cat; continue }
        let p = t.split(separator: "|").map { $0.trimmingCharacters(in: .whitespaces) }
        guard p.count == 3 else { continue }
        out.append((p[0], p[1], p[2], cat))
    }
    return out
}()

private let wortschatz = """
@gruss
Καλό απόγευμα | kaló apójevma | Schönen Nachmittag
Καλό βράδυ | kaló vrádi | Schönen Abend
Καλώς ήρθες | kalós írthes | Willkommen (du)
Καλώς ήρθατε | kalós írthate | Willkommen (Sie / ihr)
Καλώς σας βρήκα | kalós sas vríka | Schön, hier zu sein (Antwort auf Willkommen)
Γεια χαρά | jia chará | Hallo / Tschüss (locker)
Τι κάνετε; | ti kánete? | Wie geht es Ihnen?
Πολύ καλά | polí kalá | Sehr gut
Έτσι κι έτσι | étsi ki étsi | So lala
Όχι άσχημα | óchi áschima | Nicht schlecht
Κι εσύ; | ki esí? | Und du?
Ευχαριστώ πολύ | efcharistó polí | Vielen Dank
Τίποτα | típota | Keine Ursache
Παρακαλώ πολύ | parakaló polí | Gern geschehen
Ορίστε | oríste | Bitte sehr / Hier, bitte
Με συγχωρείτε | me sinchoríte | Verzeihung (höflich)
Συγγνώμη, δεν κατάλαβα | signómi, den katálava | Entschuldigung, ich habe nicht verstanden
Εντάξει | endáxi | In Ordnung
Κανένα πρόβλημα | kanéna próvlima | Kein Problem
Δεν πειράζει | den pirázi | Macht nichts
Καλή όρεξη | kalí órexi | Guten Appetit
Στην υγειά μας! | stin ijiá mas! | Prost!
Γεια μας! | jia mas! | Zum Wohl!
Καλό ταξίδι | kaló taxídi | Gute Reise
Καλές διακοπές | kalés diakopés | Schöne Ferien
Καλή διασκέδαση | kalí diaskédasi | Viel Spaß
Καλή επιτυχία | kalí epitichía | Viel Erfolg
Χρόνια πολλά | chrónia pollá | Alles Gute (zum Fest)
Καλά Χριστούγεννα | kalá christújenna | Frohe Weihnachten
Καλή χρονιά | kalí chroniá | Frohes neues Jahr
Περαστικά | perastiká | Gute Besserung
Συγχαρητήρια | sincharitíria | Herzlichen Glückwunsch
Καλή εβδομάδα | kalí evdomáda | Schöne Woche
Καλό Σαββατοκύριακο | kaló savvatokíriako | Schönes Wochenende
Καλό μήνα | kaló mína | Schönen Monat (Gruß zum Monatsanfang)
Καλή συνέχεια | kalí sinéchia | Weiterhin alles Gute
Να 'σαι καλά | na 'se kalá | Danke dir! (wörtl. Mögest du wohlauf sein)
Τα λέμε αύριο | ta léme ávrio | Bis morgen
Τα λέμε αργότερα | ta léme argótera | Bis später
Καλή αντάμωση | kalí andámosi | Auf ein Wiedersehen
Θα τα πούμε | tha ta púme | Wir sprechen uns
Χάρηκα πολύ | chárika polí | Hat mich sehr gefreut
Επίσης | epísis | Gleichfalls / ebenfalls
Μάλιστα | málista | Jawohl / Genau

@gespraech
Πώς σε λένε; | pos se léne? | Wie heißt du?
Πώς σας λένε; | pos sas léne? | Wie heißen Sie?
Από πού είσαι; | apó pu íse? | Woher kommst du?
Από πού είστε; | apó pu íste? | Woher kommen Sie?
Είμαι από τη Γερμανία | íme apó ti jermanía | Ich komme aus Deutschland
Είμαι από την Αυστρία | íme apó tin afstría | Ich komme aus Österreich
Είμαι από την Ελβετία | íme apó tin elvetía | Ich komme aus der Schweiz
Πού μένεις; | pu ménis? | Wo wohnst du?
Μένω στο Βερολίνο | méno sto verolíno | Ich wohne in Berlin
Πόσων χρονών είσαι; | póson chronón íse? | Wie alt bist du?
Είμαι τριάντα χρονών | íme triánda chronón | Ich bin dreißig Jahre alt
Τι δουλειά κάνεις; | ti duliá kánis? | Was machst du beruflich?
Είμαι εδώ για διακοπές | íme edó ja diakopés | Ich bin im Urlaub hier
Πρώτη φορά στην Ελλάδα | próti forá stin elláda | Zum ersten Mal in Griechenland
Μου αρέσει πολύ εδώ | mu arési polí edó | Mir gefällt es hier sehr
Πόσο καιρό μένεις; | póso keró ménis? | Wie lange bleibst du?
Μία εβδομάδα | mía evdomáda | Eine Woche
Δύο εβδομάδες | dío evdomádes | Zwei Wochen
Μιλάτε γερμανικά; | miláte jermaniká? | Sprechen Sie Deutsch?
Μιλάτε αγγλικά; | miláte angliká? | Sprechen Sie Englisch?
Μιλάω λίγα ελληνικά | miláo líga elliniká | Ich spreche ein bisschen Griechisch
Μαθαίνω ελληνικά | mathéno elliniká | Ich lerne Griechisch
Μιλήστε πιο αργά, παρακαλώ | milíste pio argá, parakaló | Sprechen Sie bitte langsamer
Μπορείτε να το επαναλάβετε; | boríte na to epanalávete? | Können Sie das wiederholen?
Τι σημαίνει αυτό; | ti siméni aftó? | Was bedeutet das?
Πώς λέγεται αυτό στα ελληνικά; | pos léjete aftó sta elliniká? | Wie heißt das auf Griechisch?
Πώς το λέτε; | pos to léte? | Wie sagt man das?
Δεν ξέρω | den xéro | Ich weiß nicht
Νομίζω πως ναι | nomízo pos ne | Ich glaube schon
Νομίζω πως όχι | nomízo pos óchi | Ich glaube nicht
Σίγουρα | sígura | Bestimmt / sicher
Βέβαια | vévea | Natürlich
Αλήθεια; | alíthia? | Wirklich?
Τέλεια! | télia! | Perfekt!
Ωραία! | oréa! | Schön! / Prima!
Μπράβο! | brávo! | Bravo! / Gut gemacht!
Τι ωραία! | ti oréa! | Wie schön!
Κρίμα | kríma | Schade
Έλα! | éla! | Komm! / Na komm!
Πάμε! | páme! | Los geht's! / Gehen wir!
Περίμενε λίγο | perímene lígo | Warte kurz
Μια στιγμή | mia stigmí | Einen Moment
Σιγά σιγά | sigá sigá | Immer mit der Ruhe
Δεν έχω ιδέα | den écho idéa | Keine Ahnung
Έχεις δίκιο | échis díkio | Du hast recht
Συμφωνώ | simfonó | Ich stimme zu
Μου αρέσει | mu arési | Es gefällt mir
Δεν μου αρέσει | den mu arési | Es gefällt mir nicht
Μου αρέσουν τα νησιά | mu arésun ta nisiá | Ich mag die Inseln
Τι κάνεις απόψε; | ti kánis apópse? | Was machst du heute Abend?
Θέλεις να πάμε για καφέ; | thélis na páme ja kafé? | Wollen wir einen Kaffee trinken gehen?
Ναι, με χαρά | ne, me chará | Ja, gern
Δυστυχώς δεν μπορώ | distichós den boró | Leider kann ich nicht
Ίσως αύριο | ísos ávrio | Vielleicht morgen
Τι ώρα; | ti óra? | Um wie viel Uhr?
Πού θα βρεθούμε; | pu tha vrethúme? | Wo treffen wir uns?
Ποιο είναι το τηλέφωνό σου; | pio íne to tiléfonó su? | Wie ist deine Telefonnummer?
Είμαι παντρεμένος | íme pandreménos | Ich bin verheiratet (Mann)
Είμαι παντρεμένη | íme pandreméni | Ich bin verheiratet (Frau)
Έχω δύο παιδιά | écho dío pediá | Ich habe zwei Kinder
Έχεις αδέρφια; | échis adérfia? | Hast du Geschwister?
Τι σου αρέσει να κάνεις; | ti su arési na kánis? | Was machst du gern?
Μου αρέσει να κολυμπάω | mu arési na kolimbáo | Ich schwimme gern
Είναι υπέροχα! | íne ipérocha! | Es ist wunderbar!
Πολύ ωραίο | polí oréo | Sehr schön
Πόσο ωραίο μέρος! | póso oréo méros! | Was für ein schöner Ort!
Τι προτείνεις; | ti protínis? | Was empfiehlst du?
Ξέρεις ένα καλό εστιατόριο; | xéris éna kaló estiatório? | Kennst du ein gutes Restaurant?
Πού είναι…; | pu íne…? | Wo ist …?
Υπάρχει…; | ipárchi…? | Gibt es …?
Έχετε…; | échete…? | Haben Sie …?
Μπορώ να…; | boró na…? | Kann ich …?
Μπορείτε να με βοηθήσετε; | boríte na me voithísete? | Können Sie mir helfen?
Χρειάζομαι… | chriázome… | Ich brauche …
Ευχαριστώ για όλα | efcharistó ja óla | Danke für alles
Ήταν υπέροχα | ítan ipérocha | Es war wunderbar
Θα ξανάρθω | tha xanártho | Ich komme wieder
Μου έλειψες | mu élipses | Du hast mir gefehlt

@zahl
μηδέν | midén | null
έντεκα | éndeka | elf
δώδεκα | dódeka | zwölf
δεκατρία | dekatría | dreizehn
δεκατέσσερα | dekatéssera | vierzehn
δεκαπέντε | dekapénde | fünfzehn
δεκαέξι | dekaéxi | sechzehn
δεκαεπτά | dekaeptá | siebzehn
δεκαοκτώ | dekaoktó | achtzehn
δεκαεννέα | dekaennéa | neunzehn
είκοσι ένα | íkosi éna | einundzwanzig
τριάντα | triánda | dreißig
σαράντα | saránda | vierzig
πενήντα | penínda | fünfzig
εξήντα | exínda | sechzig
εβδομήντα | evdomínda | siebzig
ογδόντα | ogdónda | achtzig
ενενήντα | enenínda | neunzig
εκατόν πενήντα | ekatón penínda | hundertfünfzig
διακόσια | diakósia | zweihundert
τριακόσια | triakósia | dreihundert
πεντακόσια | pendakósia | fünfhundert
χίλια | chília | tausend
δύο χιλιάδες | dío chiliádes | zweitausend
ένα εκατομμύριο | éna ekatommírio | eine Million
ένας | énas | ein (männlich)
μία | mía | eine (weiblich)
πρώτος | prótos | erster
δεύτερος | défteros | zweiter
τρίτος | trítos | dritter
τέταρτος | tétartos | vierter
πέμπτος | pémptos | fünfter
τελευταίος | teleftéos | letzter
μισό | misó | halb
ένα τέταρτο | éna tétarto | ein Viertel
διπλός | diplós | doppelt
μία φορά | mía forá | einmal
δύο φορές | dío forés | zweimal
ο αριθμός | o arithmós | die Zahl / Nummer
Πόσοι; | pósi? | Wie viele?
λίγοι | líji | wenige
πολλοί | pollí | viele
αρκετά | arketá | genug
πάνω από | páno apó | mehr als
περίπου | perípu | ungefähr

@zeit
η μέρα | i méra | der Tag
η νύχτα | i níchta | die Nacht
το πρωί | to proí | der Morgen
το μεσημέρι | to mesiméri | der Mittag
το απόγευμα | to apójevma | der Nachmittag
το βράδυ | to vrádi | der Abend
απόψε | apópse | heute Abend
μεθαύριο | methávrio | übermorgen
προχθές | prochthés | vorgestern
η ώρα | i óra | die Stunde / Uhrzeit
το λεπτό | to leptó | die Minute
το δευτερόλεπτο | to defterólepto | die Sekunde
μισή ώρα | misí óra | eine halbe Stunde
η εβδομάδα | i evdomáda | die Woche
ο μήνας | o mínas | der Monat
ο χρόνος | o chrónos | die Zeit / das Jahr
το Σαββατοκύριακο | to savvatokíriako | das Wochenende
η Δευτέρα | i deftéra | Montag
η Τρίτη | i tríti | Dienstag
η Τετάρτη | i tetárti | Mittwoch
η Πέμπτη | i pémpti | Donnerstag
η Παρασκευή | i paraskeví | Freitag
το Σάββατο | to sávvato | Samstag
η Κυριακή | i kiriakí | Sonntag
ο Ιανουάριος | o ianuários | Januar
ο Φεβρουάριος | o fevruários | Februar
ο Μάρτιος | o mártios | März
ο Απρίλιος | o aprílios | April
ο Μάιος | o máios | Mai
ο Ιούνιος | o iúnios | Juni
ο Ιούλιος | o iúlios | Juli
ο Αύγουστος | o ávgustos | August
ο Σεπτέμβριος | o septémvrios | September
ο Οκτώβριος | o októvrios | Oktober
ο Νοέμβριος | o noémvrios | November
ο Δεκέμβριος | o dekémvrios | Dezember
η άνοιξη | i ánixi | der Frühling
το καλοκαίρι | to kalokéri | der Sommer
το φθινόπωρο | to fthinóporo | der Herbst
ο χειμώνας | o chimónas | der Winter
Τι ώρα είναι; | ti óra íne? | Wie spät ist es?
Είναι δύο η ώρα | íne dío i óra | Es ist zwei Uhr
και μισή | ke misí | halb (zwei und eine halbe)
και τέταρτο | ke tétarto | Viertel nach
παρά τέταρτο | pará tétarto | Viertel vor
στις οκτώ | stis októ | um acht Uhr
Τι μέρα είναι σήμερα; | ti méra íne símera? | Welcher Tag ist heute?
πάντα | pánda | immer
ποτέ | poté | nie
συχνά | sichná | oft
μερικές φορές | merikés forés | manchmal
κάθε μέρα | káthe méra | jeden Tag
αργότερα | argótera | später
νωρίς | norís | früh
αργά | argá | spät
μετά | metá | danach
πριν | prin | vorher / bevor
ήδη | ídi | schon
ακόμα | akóma | noch
αμέσως | amésos | sofort
σε λίγο | se lígo | gleich / bald
η αρχή | i archí | der Anfang
το τέλος | to télos | das Ende
η γιορτή | i jiortí | das Fest / der Namenstag
το Πάσχα | to páscha | Ostern
τα Χριστούγεννα | ta christújenna | Weihnachten
τα γενέθλια | ta jenéthlia | der Geburtstag

@essen
η μπίρα | i bíra | das Bier
ο χυμός | o chimós | der Saft
ο χυμός πορτοκάλι | o chimós portokáli | der Orangensaft
το τσάι | to tsái | der Tee
το ούζο | to úzo | der Ouzo
το τσίπουρο | to tsípuro | der Tsipouro (Tresterschnaps)
το κόκκινο κρασί | to kókkino krasí | der Rotwein
το λευκό κρασί | to lefkó krasí | der Weißwein
το χύμα κρασί | to chíma krasí | der offene Wein
το εμφιαλωμένο νερό | to emfialoméno neró | das Flaschenwasser
το ανθρακούχο νερό | to anthrakúcho neró | das Sprudelwasser
ο φραπές | o frapés | der Frappé
ο ελληνικός καφές | o ellinikós kafés | der griechische Kaffee
ο φρέντο εσπρέσο | o fréndo espréso | der Freddo Espresso
σκέτος | skétos | ohne Zucker (Kaffee)
μέτριος | métrios | mittelsüß (Kaffee)
με γάλα | me gála | mit Milch
ο πάγος | o págos | das Eis (Eiswürfel)
το παγωτό | to pagotó | das Speiseeis
το ποτό | to potó | das Getränk
το αναψυκτικό | to anapsiktikó | das Erfrischungsgetränk
η λεμονάδα | i lemonáda | die Limonade
η ζάχαρη | i záchari | der Zucker
το αλάτι | to aláti | das Salz
το πιπέρι | to pipéri | der Pfeffer
το λάδι | to ládi | das Öl
το ελαιόλαδο | to eleólado | das Olivenöl
το ξίδι | to xídi | der Essig
το βούτυρο | to vútiro | die Butter
το αυγό | to avgó | das Ei
το ρύζι | to rízi | der Reis
τα μακαρόνια | ta makarónia | die Nudeln
η πατάτα | i patáta | die Kartoffel
οι πατάτες τηγανητές | i patátes tiganités | die Pommes frites
η σούπα | i súpa | die Suppe
η σάλτσα | i sáltsa | die Soße
το σάντουιτς | to sánduits | das Sandwich
το κουλούρι | to kulúri | der Sesamring
η τυρόπιτα | i tirópita | die Käsetasche
η σπανακόπιτα | i spanakópita | die Spinattasche
το κοτόπουλο | to kotópulo | das Hähnchen
το χοιρινό | to chirinó | das Schweinefleisch
το μοσχάρι | to moschári | das Rindfleisch
το αρνί | to arní | das Lammfleisch
το κατσίκι | to katsíki | das Ziegenfleisch
ο κιμάς | o kimás | das Hackfleisch
το λουκάνικο | to lukániko | die Wurst
το σουβλάκι | to suvláki | der Fleischspieß
ο γύρος | o jíros | das Gyros
τα μπιφτέκια | ta biftékia | die Frikadellen (Bifteki)
οι κεφτέδες | i keftédes | die Fleischbällchen
ο μουσακάς | o musakás | die Moussaka
το παστίτσιο | to pastítsio | der Nudelauflauf (Pastitsio)
τα γεμιστά | ta jemistá | gefülltes Gemüse
τα ντολμαδάκια | ta dolmadákia | gefüllte Weinblätter
τα καλαμαράκια | ta kalamarákia | die Tintenfischringe
το χταπόδι | to chtapódi | der Oktopus
οι γαρίδες | i garídes | die Garnelen
η τσιπούρα | i tsipúra | die Dorade
το λαβράκι | to lavráki | der Wolfsbarsch
τα θαλασσινά | ta thalassiná | die Meeresfrüchte
το τζατζίκι | to dzadzíki | das Tsatsiki
η ταραμοσαλάτα | i taramosaláta | der Fischrogensalat
η μελιτζανοσαλάτα | i melidzanosaláta | der Auberginensalat
η χωριάτικη σαλάτα | i choriátiki saláta | der Bauernsalat
η φέτα | i féta | der Feta
η σαλάτα | i saláta | der Salat
τα ορεκτικά | ta orektiká | die Vorspeisen
τα μεζεδάκια | ta mezedákia | die Häppchen (Meze)
το κυρίως πιάτο | to kiríos piáto | das Hauptgericht
το επιδόρπιο | to epidórpio | der Nachtisch
ο μπακλαβάς | o baklavás | die Baklava
οι λουκουμάδες | i lukumádes | die Honigbällchen
το αγγούρι | to angúri | die Gurke
το κρεμμύδι | to kremmídi | die Zwiebel
το σκόρδο | to skórdo | der Knoblauch
η πιπεριά | i piperiá | die Paprika
η μελιτζάνα | i melidzána | die Aubergine
το κολοκυθάκι | to kolokitháki | die Zucchini
το καρότο | to karóto | die Karotte
τα φασόλια | ta fasólia | die Bohnen
τα λαχανικά | ta lachaniká | das Gemüse
το μήλο | to mílo | der Apfel
το πορτοκάλι | to portokáli | die Orange
το λεμόνι | to lemóni | die Zitrone
το σταφύλι | to stafíli | die Weintraube
το καρπούζι | to karpúzi | die Wassermelone
το πεπόνι | to pepóni | die Honigmelone
το ροδάκινο | to rodákino | der Pfirsich
το βερίκοκο | to veríkoko | die Aprikose
το σύκο | to síko | die Feige
η μπανάνα | i banána | die Banane
η φράουλα | i fráula | die Erdbeere
το γιαούρτι | to jiaúrti | der Joghurt
το μέλι | to méli | der Honig
το ψωμάκι | to psomáki | das Brötchen
η μαρμελάδα | i marmeláda | die Marmelade
το γλυκό | to glikó | die Süßspeise
η σοκολάτα | i sokoláta | die Schokolade
το κέικ | to kéik | der Kuchen
το πρωινό | to proinó | das Frühstück
το μεσημεριανό | to mesimerianó | das Mittagessen
το βραδινό | to vradinó | das Abendessen
το φαγητό | to fajitó | das Essen
το τραπέζι | to trapézi | der Tisch
το ποτήρι | to potíri | das Glas
το μπουκάλι | to bukáli | die Flasche
το φλιτζάνι | to flidzáni | die Tasse
το πιάτο | to piáto | der Teller
το πιρούνι | to pirúni | die Gabel
το μαχαίρι | to machéri | das Messer
το κουτάλι | to kutáli | der Löffel
η χαρτοπετσέτα | i chartopetséta | die Serviette
το εστιατόριο | to estiatório | das Restaurant
η ταβέρνα | i tavérna | die Taverne
η ψαροταβέρνα | i psarotavérna | die Fischtaverne
το καφενείο | to kafenío | das Kafenio (traditionelles Café)
η καφετέρια | i kafetéria | das Café
το ζαχαροπλαστείο | to zacharoplastío | die Konditorei
ο σερβιτόρος | o servitóros | der Kellner
η σερβιτόρα | i servitóra | die Kellnerin
ο κατάλογος | o katálogos | die Speisekarte
το φιλοδώρημα | to filodórima | das Trinkgeld
η μερίδα | i merída | die Portion
Ένα τραπέζι για δύο, παρακαλώ | éna trapézi ja dío, parakaló | Einen Tisch für zwei, bitte
Τον κατάλογο, παρακαλώ | ton katálogo, parakaló | Die Speisekarte, bitte
Τι μας προτείνετε; | ti mas protínete? | Was empfehlen Sie uns?
Θα πάρω… | tha páro… | Ich nehme …
Θα ήθελα… | tha íthela… | Ich hätte gern …
Θα ήθελα ένα νερό | tha íthela éna neró | Ich hätte gern ein Wasser
Χωρίς κρέας | chorís kréas | Ohne Fleisch
Είμαι χορτοφάγος | íme chortofágos | Ich bin Vegetarier
Έχω αλλεργία σε… | écho allerjía se… | Ich bin allergisch gegen …
Ήταν πολύ νόστιμο | ítan polí nóstimo | Es war sehr lecker
Τον λογαριασμό, παρακαλώ | ton logariasmó, parakaló | Die Rechnung, bitte
Μαζί ή χωριστά; | mazí i choristá? | Zusammen oder getrennt?
Κρατήστε τα ρέστα | kratíste ta résta | Stimmt so
πεινάω | pináo | ich habe Hunger
διψάω | dipsáo | ich habe Durst
ψητός | psitós | gegrillt
τηγανητός | tiganitós | frittiert
βραστός | vrastós | gekocht
φρέσκος | fréskos | frisch
πικάντικος | pikándikos | scharf (gewürzt)

@fam
ο άντρας | o ándras | der Mann
η γυναίκα | i jinéka | die Frau
ο σύζυγος | o sízigos | der Ehemann
η σύζυγος | i sízigos | die Ehefrau
ο γιος | o jios | der Sohn
η κόρη | i kóri | die Tochter
οι γονείς | i gonís | die Eltern
τα αδέρφια | ta adérfia | die Geschwister
ο θείος | o thíos | der Onkel
η θεία | i thía | die Tante
ο ξάδερφος | o xáderfos | der Cousin
η ξαδέρφη | i xadérfi | die Cousine
ο εγγονός | o engonós | der Enkel
η εγγονή | i engoní | die Enkelin
το μωρό | to moró | das Baby
το αγόρι | to agóri | der Junge
το κορίτσι | to korítsi | das Mädchen
τα παιδιά | ta pediá | die Kinder
η φίλη | i fíli | die Freundin
ο σύντροφος | o síndrofos | der Partner
η σύντροφος | i síndrofos | die Partnerin
ο γείτονας | o jítonas | der Nachbar
ο κύριος | o kírios | der Herr
η κυρία | i kiría | die Dame / Frau (Anrede)
ο άνθρωπος | o ánthropos | der Mensch
οι άνθρωποι | i ánthropi | die Leute
ο πεθερός | o petherós | der Schwiegervater
η πεθερά | i petherá | die Schwiegermutter
ο νονός | o nonós | der Pate
η νονά | i noná | die Patin
παντρεμένος | pandreménos | verheiratet
ελεύθερος | eléftheros | ledig / frei
χωρισμένος | chorisménos | getrennt / geschieden
μεγαλύτερος | megalíteros | älter / größer
μικρότερος | mikróteros | jünger / kleiner

@herkunft
η Γερμανία | i jermanía | Deutschland
η Αυστρία | i afstría | Österreich
η Ελβετία | i elvetía | die Schweiz
η Ελλάδα | i elláda | Griechenland
η Κύπρος | i kípros | Zypern
η Ιταλία | i italía | Italien
η Αγγλία | i anglía | England
η Γαλλία | i gallía | Frankreich
η Ευρώπη | i evrópi | Europa
η Αμερική | i amerikí | Amerika
η Αθήνα | i athína | Athen
η Θεσσαλονίκη | i thessaloníki | Thessaloniki
η Κρήτη | i kríti | Kreta
η Ρόδος | i ródos | Rhodos
η Σαντορίνη | i sandoríni | Santorini
η Κέρκυρα | i kérkira | Korfu
ο Γερμανός | o jermanós | der Deutsche
η Γερμανίδα | i jermanída | die Deutsche
ο Έλληνας | o éllinas | der Grieche
η Ελληνίδα | i ellinída | die Griechin
τα ελληνικά | ta elliniká | Griechisch (Sprache)
τα γερμανικά | ta jermaniká | Deutsch (Sprache)
τα αγγλικά | ta angliká | Englisch (Sprache)
η χώρα | i chóra | das Land
η γλώσσα | i glóssa | die Sprache
η δουλειά | i duliá | die Arbeit
το επάγγελμα | to epángelma | der Beruf
το γραφείο | to grafío | das Büro
η εταιρεία | i etería | die Firma
ο συνάδελφος | o sinádelfos | der Kollege
ο δάσκαλος | o dáskalos | der Lehrer
η δασκάλα | i daskála | die Lehrerin
ο μαθητής | o mathitís | der Schüler
ο φοιτητής | o fititís | der Student
η φοιτήτρια | i fititría | die Studentin
το σχολείο | to scholío | die Schule
το πανεπιστήμιο | to panepistímio | die Universität
ο μηχανικός | o michanikós | der Ingenieur
ο υπάλληλος | o ipállilos | der Angestellte
ο πωλητής | o politís | der Verkäufer
ο μάγειρας | o májiras | der Koch
ο οδηγός | o odigós | der Fahrer
ο αστυνομικός | o astinomikós | der Polizist
ο νοσοκόμος | o nosokómos | der Krankenpfleger
ο ψαράς | o psarás | der Fischer
ο αγρότης | o agrótis | der Landwirt
ο συνταξιούχος | o sindaxiúchos | der Rentner
Δουλεύω σε γραφείο | dulévo se grafío | Ich arbeite in einem Büro
Είμαι συνταξιούχος | íme sindaxiúchos | Ich bin Rentner

@alltag
το κλειδί | to klidí | der Schlüssel
το τηλέφωνο | to tiléfono | das Telefon
το κινητό | to kinitó | das Handy
ο φορτιστής | o fortistís | das Ladegerät
το ίντερνετ | to índernet | das Internet
ο κωδικός | o kodikós | das Passwort / der Code
τα λεφτά | ta leftá | das Geld
το πορτοφόλι | to portofóli | der Geldbeutel
η τσάντα | i tsánda | die Tasche
το βιβλίο | to vivlío | das Buch
η εφημερίδα | i efimerída | die Zeitung
τα γυαλιά | ta jialiá | die Brille
το ρολόι | to rolói | die Uhr
η φωτογραφία | i fotografía | das Foto
η κάμερα | i kámera | die Kamera
η μπαταρία | i bataría | die Batterie
το χαρτί | to chartí | das Papier
το στυλό | to stiló | der Kugelschreiber
η ομπρέλα | i ombréla | der Regenschirm
το δώρο | to dóro | das Geschenk
το γράμμα | to grámma | der Brief
η καρτ ποστάλ | i kart postál | die Postkarte
το γραμματόσημο | to grammatósimo | die Briefmarke
το τσιγάρο | to tsigáro | die Zigarette
ο αναπτήρας | o anaptíras | das Feuerzeug
το όνομα | to ónoma | der Name
το επώνυμο | to epónimo | der Nachname
η διεύθυνση | i diéfthinsi | die Adresse
το πράγμα | to prágma | die Sache
το πρόβλημα | to próvlima | das Problem
η ιδέα | i idéa | die Idee
η ζωή | i zoí | das Leben
η αγάπη | i agápi | die Liebe
η χαρά | i chará | die Freude
η τύχη | i tíchi | das Glück
η μουσική | i musikí | die Musik
το τραγούδι | to tragúdi | das Lied
η ταινία | i tenía | der Film

@stadt
το κέντρο | to kéndro | das Zentrum
η πλατεία | i platía | der Platz
η αγορά | i agorá | der Markt
η λαϊκή | i laikí | der Wochenmarkt
το περίπτερο | to períptero | der Kiosk
η τράπεζα | i trápeza | die Bank
το ΑΤΜ | to ej-ti-em | der Geldautomat
το ταχυδρομείο | to tachidromío | die Post
το μουσείο | to musío | das Museum
η εκκλησία | i ekklisía | die Kirche
το μοναστήρι | to monastíri | das Kloster
το κάστρο | to kástro | die Burg
ο αρχαιολογικός χώρος | o archeologikós chóros | die Ausgrabungsstätte
ο ναός | o naós | der Tempel
η παλιά πόλη | i paliá póli | die Altstadt
το πάρκο | to párko | der Park
το θέατρο | to théatro | das Theater
ο κινηματογράφος | o kinimatográfos | das Kino
το μπαρ | to bar | die Bar
το κλαμπ | to klab | der Club
η αστυνομία | i astinomía | die Polizei
η γέφυρα | i jéfira | die Brücke
η γωνία | i gonía | die Ecke
το πεζοδρόμιο | to pezodrómio | der Bürgersteig
το φανάρι | to fanári | die Ampel
η διάβαση | i diávasi | der Zebrastreifen
η οδός | i odós | die Straße (in Adressen)
το στενό | to stenó | die Gasse
η τουαλέτα | i tualéta | die Toilette
εδώ | edó | hier
εκεί | ekí | dort
αριστερά | aristerá | links
δεξιά | dexiá | rechts
ευθεία | efthía | geradeaus
κοντά | kondá | nah
μακριά | makriá | weit (entfernt)
απέναντι | apénandi | gegenüber
δίπλα | dípla | neben
πίσω | píso | hinten / zurück
μπροστά | brostá | vorne
στη γωνία | sti gonía | an der Ecke
Πού είναι η τουαλέτα; | pu íne i tualéta? | Wo ist die Toilette?
Πώς πάω στο κέντρο; | pos páo sto kéndro? | Wie komme ich ins Zentrum?
Είναι μακριά; | íne makriá? | Ist es weit?
Είναι κοντά | íne kondá | Es ist in der Nähe
Με τα πόδια | me ta pódia | Zu Fuß
Έχω χαθεί | écho chathí | Ich habe mich verlaufen
Στρίψτε αριστερά | strípste aristerá | Biegen Sie links ab
Συνεχίστε ευθεία | sinechíste efthía | Gehen Sie geradeaus weiter

@reise
οι διακοπές | i diakopés | der Urlaub
το ταξίδι | to taxídi | die Reise
ο τουρίστας | o turístas | der Tourist
ο ξεναγός | o xenagós | der Reiseführer (Person)
το αεροδρόμιο | to aerodrómio | der Flughafen
το αεροπλάνο | to aeropláno | das Flugzeug
η πτήση | i ptísi | der Flug
η καθυστέρηση | i kathistérisi | die Verspätung
η αναχώρηση | i anachórisi | die Abfahrt
η άφιξη | i áfixi | die Ankunft
η πύλη | i píli | das Gate
οι αποσκευές | i aposkevés | das Gepäck
η βαλίτσα | i valítsa | der Koffer
το σακίδιο | to sakídio | der Rucksack
το διαβατήριο | to diavatírio | der Reisepass
η ταυτότητα | i taftótita | der Personalausweis
το εισιτήριο | to isitírio | die Fahrkarte / das Ticket
με επιστροφή | me epistrofí | hin und zurück
απλή μετάβαση | aplí metávasi | einfache Fahrt
το πλοίο | to plío | das Schiff
το φέρι μποτ | to féri bot | die Fähre
το λιμάνι | to limáni | der Hafen
το νησί | to nisí | die Insel
η βάρκα | i várka | das Boot
το λεωφορείο | to leoforío | der Bus
η στάση | i stási | die Haltestelle
το ΚΤΕΛ | to ktel | der Überlandbus
το ταξί | to taxí | das Taxi
το αυτοκίνητο | to aftokínito | das Auto
το ενοικιαζόμενο αυτοκίνητο | to enikiazómeno aftokínito | der Mietwagen
η μηχανή | i michaní | das Motorrad
το μηχανάκι | to michanáki | der Motorroller
το ποδήλατο | to podílato | das Fahrrad
το τρένο | to tréno | der Zug
ο σταθμός | o stathmós | der Bahnhof / die Station
το μετρό | to metró | die U-Bahn
η βενζίνη | i venzíni | das Benzin
το βενζινάδικο | to venzinádiko | die Tankstelle
το πάρκινγκ | to párking | der Parkplatz
η άδεια οδήγησης | i ádia odíjisis | der Führerschein
ο χάρτης | o chártis | die Landkarte
η είσοδος | i ísodos | der Eingang
η έξοδος | i éxodos | der Ausgang
ανοιχτό | anichtó | geöffnet
κλειστό | klistó | geschlossen
το πρόγραμμα | to prógramma | der Fahrplan / das Programm
η εκδρομή | i ekdromí | der Ausflug
Ένα εισιτήριο για τη Νάξο | éna isitírio ja ti náxo | Eine Fahrkarte nach Naxos
Πόσο κοστίζει το εισιτήριο; | póso kostízi to isitírio? | Was kostet die Fahrkarte?
Τι ώρα φεύγει το πλοίο; | ti óra févji to plío? | Wann fährt das Schiff ab?
Τι ώρα φτάνει; | ti óra ftáni? | Wann kommt es an?
Από πού φεύγει το λεωφορείο; | apó pu févji to leoforío? | Wo fährt der Bus ab?
Πόση ώρα κάνει; | pósi óra káni? | Wie lange dauert es?
Στο αεροδρόμιο, παρακαλώ | sto aerodrómio, parakaló | Zum Flughafen, bitte
Σταματήστε εδώ, παρακαλώ | stamatíste edó, parakaló | Halten Sie bitte hier
Θέλω να νοικιάσω ένα αυτοκίνητο | thélo na nikiáso éna aftokínito | Ich möchte ein Auto mieten
Πού είναι η στάση; | pu íne i stási? | Wo ist die Haltestelle?

@hotel
το ξενοδοχείο | to xenodochío | das Hotel
τα ενοικιαζόμενα δωμάτια | ta enikiazómena domátia | die Ferienzimmer
το διαμέρισμα | to diamérisma | die Wohnung / das Apartment
το κάμπινγκ | to kámping | der Campingplatz
η ρεσεψιόν | i resepsión | die Rezeption
η κράτηση | i krátisi | die Reservierung
το δωμάτιο | to domátio | das Zimmer
το μονόκλινο | to monóklino | das Einzelzimmer
το δίκλινο | to díklino | das Doppelzimmer
το κρεβάτι | to kreváti | das Bett
το διπλό κρεβάτι | to dipló kreváti | das Doppelbett
το μπάνιο | to bánio | das Bad
το ντους | to dus | die Dusche
η πετσέτα | i petséta | das Handtuch
το σαπούνι | to sapúni | die Seife
το σεντόνι | to sendóni | das Bettlaken
το μαξιλάρι | to maxilári | das Kopfkissen
η κουβέρτα | i kuvérta | die Decke
το κλιματιστικό | to klimatistikó | die Klimaanlage
ο ανεμιστήρας | o anemistíras | der Ventilator
το ζεστό νερό | to zestó neró | das warme Wasser
η κουζίνα | i kuzína | die Küche
το ψυγείο | to psijío | der Kühlschrank
το μπαλκόνι | to balkóni | der Balkon
η θέα | i théa | die Aussicht
η πισίνα | i pisína | der Pool
το ασανσέρ | to asansér | der Aufzug
ο όροφος | o órofos | das Stockwerk
η σκάλα | i skála | die Treppe
η πόρτα | i pórta | die Tür
το παράθυρο | to paráthiro | das Fenster
το φως | to fos | das Licht
η τηλεόραση | i tileórasi | der Fernseher
η καρέκλα | i karékla | der Stuhl
η ντουλάπα | i dulápa | der Kleiderschrank
ο κήπος | o kípos | der Garten
το Wi-Fi | to wai-fai | das WLAN
Έχω κάνει κράτηση | écho káni krátisi | Ich habe reserviert
Έχετε ελεύθερο δωμάτιο; | échete eléfthero domátio? | Haben Sie ein Zimmer frei?
Για τρεις νύχτες | ja tris níchtes | Für drei Nächte
Πόσο κάνει η βραδιά; | póso káni i vradiá? | Was kostet die Nacht?
Με πρωινό; | me proinó? | Mit Frühstück?
Τι ώρα είναι το πρωινό; | ti óra íne to proinó? | Wann gibt es Frühstück?
Ποιος είναι ο κωδικός του Wi-Fi; | pios íne o kodikós tu wai-fai? | Wie lautet das WLAN-Passwort?
Το κλιματιστικό δεν λειτουργεί | to klimatistikó den liturjí | Die Klimaanlage funktioniert nicht
Δεν έχει ζεστό νερό | den échi zestó neró | Es gibt kein warmes Wasser
Μπορώ να αφήσω τις βαλίτσες; | boró na afíso tis valítses? | Kann ich die Koffer hierlassen?
Το κλειδί, παρακαλώ | to klidí, parakaló | Den Schlüssel, bitte

@strand
η παραλία | i paralía | der Strand
η άμμος | i ámmos | der Sand
τα βότσαλα | ta vótsala | die Kieselsteine
το κύμα | to kíma | die Welle
η ξαπλώστρα | i xaplóstra | die Strandliege
η ομπρέλα θαλάσσης | i ombréla thalássis | der Sonnenschirm
το αντηλιακό | to andiliakó | die Sonnencreme
τα γυαλιά ηλίου | ta jialiá ilíu | die Sonnenbrille
το μαγιό | to majió | die Badehose / der Badeanzug
η πετσέτα θαλάσσης | i petséta thalássis | das Strandtuch
το κολύμπι | to kolímbi | das Schwimmen
ο ναυαγοσώστης | o navagosóstis | der Rettungsschwimmer
η μάσκα | i máska | die Taucherbrille
ο κόλπος | o kólpos | die Bucht
το ηλιοβασίλεμα | to iliovasílema | der Sonnenuntergang
η ανατολή | i anatolí | der Sonnenaufgang
το βουνό | to vunó | der Berg
ο λόφος | o lófos | der Hügel
το δάσος | to dásos | der Wald
το δέντρο | to déndro | der Baum
ο ελαιώνας | o eleónas | der Olivenhain
το λουλούδι | to lulúdi | die Blume
το ποτάμι | to potámi | der Fluss
η λίμνη | i límni | der See
η σπηλιά | i spiliá | die Höhle
το χωριό | to chorió | das Dorf
το μονοπάτι | to monopáti | der Wanderweg
η φύση | i físi | die Natur
ο ουρανός | o uranós | der Himmel
το φεγγάρι | to fengári | der Mond
το αστέρι | to astéri | der Stern
ο σκύλος | o skílos | der Hund
η γάτα | i gáta | die Katze
το πουλί | to pulí | der Vogel
η κατσίκα | i katsíka | die Ziege
το πρόβατο | to próvato | das Schaf
η μέλισσα | i mélissa | die Biene
το κουνούπι | to kunúpi | die Mücke
ο καιρός | o kerós | das Wetter
Τι καιρό κάνει; | ti keró káni? | Wie ist das Wetter?
Κάνει ζέστη | káni zésti | Es ist heiß
Κάνει κρύο | káni krío | Es ist kalt
Έχει ήλιο | échi ílio | Die Sonne scheint
Βρέχει | vréchi | Es regnet
Χιονίζει | chionízi | Es schneit
Φυσάει | fisái | Es ist windig
ο αέρας | o aéras | der Wind / die Luft
το μελτέμι | to meltémi | der Meltemi (Sommerwind)
το σύννεφο | to sínnefo | die Wolke
η βροχή | i vrochí | der Regen
το χιόνι | to chióni | der Schnee
η καταιγίδα | i katejída | das Gewitter
η θερμοκρασία | i thermokrasía | die Temperatur
η ζέστη | i zésti | die Hitze
η υγρασία | i igrasía | die Luftfeuchtigkeit
Πάμε για μπάνιο | páme ja bánio | Gehen wir baden
Είναι βαθιά; | íne vathiá? | Ist es tief?
Το νερό είναι κρύο | to neró íne krío | Das Wasser ist kalt
Πόσο κάνει η ξαπλώστρα; | póso káni i xaplóstra? | Was kostet die Liege?

@einkauf
το μαγαζί | to magazí | der Laden
το σούπερ μάρκετ | to súper márket | der Supermarkt
ο φούρνος | o fúrnos | die Bäckerei
το κρεοπωλείο | to kreopolío | die Metzgerei
το μανάβικο | to manáviko | der Obst- und Gemüseladen
το κατάστημα | to katástima | das Geschäft
το σουβενίρ | to suvenír | das Souvenir
η τιμή | i timí | der Preis
η έκπτωση | i ékptosi | der Rabatt
οι εκπτώσεις | i ekptósis | der Ausverkauf
η απόδειξη | i apódixi | der Kassenbon
η κάρτα | i kárta | die (Bank-)Karte
τα μετρητά | ta metritá | das Bargeld
τα ψιλά | ta psilá | das Kleingeld
τα ρέστα | ta résta | das Wechselgeld
το ευρώ | to evró | der Euro
το κιλό | to kiló | das Kilo
το μισό κιλό | to misó kiló | das halbe Kilo
το γραμμάριο | to grammário | das Gramm
το κομμάτι | to kommáti | das Stück
το πακέτο | to pakéto | die Packung
η σακούλα | i sakúla | die Tüte
το ταμείο | to tamío | die Kasse
τα ρούχα | ta rúcha | die Kleidung
το πουκάμισο | to pukámiso | das Hemd
το μπλουζάκι | to bluzáki | das T-Shirt
το παντελόνι | to pandelóni | die Hose
το σορτς | to sorts | die kurze Hose
η φούστα | i fústa | der Rock
το φόρεμα | to fórema | das Kleid
το μπουφάν | to bufán | die Jacke
το πουλόβερ | to pulóver | der Pullover
τα παπούτσια | ta papútsia | die Schuhe
τα σανδάλια | ta sandália | die Sandalen
οι σαγιονάρες | i sajionáres | die Flip-Flops
το καπέλο | to kapélo | der Hut
οι κάλτσες | i káltses | die Socken
το μέγεθος | to méjethos | die Größe
το νούμερο | to número | die (Schuh-)Größe / Nummer
το δοκιμαστήριο | to dokimastírio | die Umkleidekabine
Πόσο κοστίζει; | póso kostízi? | Wie viel kostet es?
Είναι πολύ ακριβό | íne polí akrivó | Das ist zu teuer
Έχετε κάτι φτηνότερο; | échete káti ftinótero? | Haben Sie etwas Günstigeres?
Μπορώ να το δοκιμάσω; | boró na to dokimáso? | Kann ich es anprobieren?
Έχετε σε μεγαλύτερο νούμερο; | échete se megalítero número? | Haben Sie es eine Nummer größer?
Θα το πάρω | tha to páro | Ich nehme es
Απλώς κοιτάζω | aplós kitázo | Ich schaue nur
Μπορώ να πληρώσω με κάρτα; | boró na pliróso me kárta? | Kann ich mit Karte zahlen?
Ένα κιλό ντομάτες, παρακαλώ | éna kiló domátes, parakaló | Ein Kilo Tomaten, bitte
Τίποτα άλλο | típota állo | Sonst nichts
Πού είναι το ταμείο; | pu íne to tamío? | Wo ist die Kasse?

@koerper
το σώμα | to sóma | der Körper
το κεφάλι | to kefáli | der Kopf
το μάτι | to máti | das Auge
το αυτί | to aftí | das Ohr
η μύτη | i míti | die Nase
το στόμα | to stóma | der Mund
το δόντι | to dóndi | der Zahn
τα μαλλιά | ta malliá | die Haare
το πρόσωπο | to prósopo | das Gesicht
ο λαιμός | o lemós | der Hals
ο ώμος | o ómos | die Schulter
το χέρι | to chéri | die Hand / der Arm
το δάχτυλο | to dáchtilo | der Finger
το πόδι | to pódi | der Fuß / das Bein
το γόνατο | to gónato | das Knie
η πλάτη | i pláti | der Rücken
η κοιλιά | i kiliá | der Bauch
η καρδιά | i kardiá | das Herz
το δέρμα | to dérma | die Haut
ο γιατρός | o jiatrós | der Arzt
ο οδοντίατρος | o odondíatros | der Zahnarzt
το φαρμακείο | to farmakío | die Apotheke
το φάρμακο | to fármako | das Medikament
το χάπι | to chápi | die Tablette
το νοσοκομείο | to nosokomío | das Krankenhaus
το ασθενοφόρο | to asthenofóro | der Krankenwagen
το ιατρείο | to iatrío | die Arztpraxis
η ασφάλεια | i asfália | die Versicherung
ο πόνος | o pónos | der Schmerz
ο πυρετός | o piretós | das Fieber
ο πονοκέφαλος | o ponokéfalos | die Kopfschmerzen
το κρύωμα | to kríoma | die Erkältung
ο βήχας | o víchas | der Husten
το ηλιακό έγκαυμα | to iliakó éngavma | der Sonnenbrand
το τσίμπημα | to tsímbima | der Stich
η αλλεργία | i allerjía | die Allergie
η διάρροια | i diárria | der Durchfall
άρρωστος | árrostos | krank
υγιής | ijiís | gesund
κουρασμένος | kurasménos | müde
Πονάει εδώ | ponái edó | Es tut hier weh
Με πονάει το κεφάλι | me ponái to kefáli | Mir tut der Kopf weh
Με πονάει η κοιλιά | me ponái i kiliá | Mir tut der Bauch weh
Δεν νιώθω καλά | den niótho kalá | Mir geht es nicht gut
Χρειάζομαι γιατρό | chriázome jiatró | Ich brauche einen Arzt
Καλέστε ασθενοφόρο! | kaléste asthenofóro! | Rufen Sie einen Krankenwagen!
Βοήθεια! | voíthia! | Hilfe!
Προσοχή! | prosochí! | Achtung!
Φωτιά! | fotiá! | Feuer!
Καλέστε την αστυνομία! | kaléste tin astinomía! | Rufen Sie die Polizei!
Έχασα το πορτοφόλι μου | échasa to portofóli mu | Ich habe meinen Geldbeutel verloren
Μου έκλεψαν την τσάντα | mu éklepsan tin tsánda | Man hat mir die Tasche gestohlen
Είναι επείγον | íne epígon | Es ist dringend

@adj
καλός | kalós | gut (Adjektiv)
κακός | kakós | schlecht
μεγάλος | megálos | groß
μικρός | mikrós | klein
καινούργιος | kenúrjios | neu
παλιός | paliós | alt
νέος | néos | jung
ηλικιωμένος | ilikioménos | betagt
ωραίος | oréos | schön
άσχημος | áschimos | hässlich
όμορφος | ómorfos | hübsch
ζεστός | zestós | warm
κρύος | kríos | kalt
δροσερός | droserós | kühl
εύκολος | éfkolos | leicht / einfach
δύσκολος | dískolos | schwierig
γρήγορος | grígoros | schnell
αργός | argós | langsam
ψηλός | psilós | hoch / groß gewachsen
κοντός | kondós | kurz / klein gewachsen
μακρύς | makrís | lang
φαρδύς | fardís | weit (Kleidung)
στενός | stenós | eng
βαρύς | varís | schwer
ελαφρύς | elafrís | leicht (Gewicht)
ακριβός | akrivós | teuer
φτηνός | ftinós | billig
γεμάτος | jemátos | voll
άδειος | ádios | leer
καθαρός | katharós | sauber
βρόμικος | vrómikos | schmutzig
ήσυχος | ísichos | ruhig
θορυβώδης | thorivódis | laut
σωστός | sostós | richtig
λάθος | láthos | falsch / der Fehler
χαρούμενος | charúmenos | fröhlich
λυπημένος | lipiménos | traurig
ευτυχισμένος | eftichisménos | glücklich
θυμωμένος | thimoménos | wütend
ενθουσιασμένος | enthusiasménos | begeistert
ευγενικός | evjenikós | höflich / freundlich
φιλικός | filikós | freundschaftlich
έξυπνος | éxipnos | klug
αστείος | astíos | lustig
βαρετός | varetós | langweilig
ενδιαφέρων | endiaféron | interessant
υπέροχος | ipérochos | wunderbar
τέλειος | télios | perfekt (Adjektiv)
γλυκός | glikós | süß
αλμυρός | almirós | salzig
ξινός | xinós | sauer
πικρός | pikrós | bitter
απασχολημένος | apascholiménos | beschäftigt
έτοιμος | étimos | fertig / bereit
το χρώμα | to chróma | die Farbe
άσπρος | áspros | weiß
μαύρος | mávros | schwarz
κόκκινος | kókkinos | rot
μπλε | ble | blau
πράσινος | prásinos | grün
κίτρινος | kítrinos | gelb
πορτοκαλί | portokalí | orange (Farbe)
ροζ | roz | rosa
γκρι | gri | grau
καφέ | kafé | braun
μωβ | mov | lila
γαλάζιος | galázios | hellblau
σκούρος | skúros | dunkel
ανοιχτόχρωμος | anichtóchromos | hell (Farbe)

@klein
Τι; | ti? | Was?
Ποιος; | pios? | Wer?
Πότε; | póte? | Wann?
Πώς; | pos? | Wie?
Γιατί; | jiatí? | Warum?
Πόσο; | póso? | Wie viel?
Ποιο; | pio? | Welches?
και | ke | und
ή | i | oder
αλλά | allá | aber
επειδή | epidí | weil
αν | an | wenn / falls
ότι | óti | dass
με | me | mit
χωρίς | chorís | ohne
για | ja | für
σε | se | in / nach / zu
από | apó | von / aus
μέχρι | méchri | bis
μέσα | mésa | drinnen
έξω | éxo | draußen
πάνω | páno | oben
κάτω | káto | unten
ίσως | ísos | vielleicht
φυσικά | fisiká | selbstverständlich
μόνο | móno | nur
κι εγώ | ki egó | ich auch
ούτε εγώ | úte egó | ich auch nicht
πολύ | polí | sehr / viel
λίγο | lígo | ein bisschen
πιο | pio | mehr (Steigerung)
πάρα πολύ | pára polí | sehr viel / zu viel
όλα | óla | alles
κάτι | káti | etwas
κανείς | kanís | niemand
όλοι | óli | alle
κάθε | káthe | jeder
άλλος | állos | anderer
αυτό | aftó | das / dies
εκείνο | ekíno | jenes
εγώ | egó | ich
εσύ | esí | du
αυτός | aftós | er
αυτή | aftí | sie (Singular)
εμείς | emís | wir
εσείς | esís | ihr / Sie
αυτοί | aftí | sie (Plural)
μου | mu | mir / mein
σου | su | dir / dein
μαζί | mazí | zusammen
μόνος | mónos | allein
σχεδόν | schedón | fast
μάλλον | mállon | wahrscheinlich
ακριβώς | akrivós | genau
έτσι | étsi | so
όπως | ópos | wie (Vergleich)
όμως | ómos | jedoch
λοιπόν | lipón | also

@verb
κάνω | káno | ich mache
βλέπω | vlépo | ich sehe
ακούω | akúo | ich höre
ξέρω | xéro | ich weiß / kenne
μπορώ | boró | ich kann
πρέπει | prépi | man muss
δίνω | díno | ich gebe
παίρνω | pérno | ich nehme
έρχομαι | érchome | ich komme
φεύγω | févgo | ich fahre ab / gehe weg
φτάνω | ftáno | ich komme an
γυρίζω | jirízo | ich kehre zurück
γράφω | gráfo | ich schreibe
διαβάζω | diavázo | ich lese
δουλεύω | dulévo | ich arbeite
κοιμάμαι | kimáme | ich schlafe
ξυπνάω | xipnáo | ich wache auf
αγοράζω | agorázo | ich kaufe
πουλάω | puláo | ich verkaufe
πληρώνω | pliróno | ich bezahle
κοστίζει | kostízi | es kostet
ανοίγω | anígo | ich öffne
κλείνω | klíno | ich schließe
ψάχνω | psáchno | ich suche
βρίσκω | vrísko | ich finde
χάνω | cháno | ich verliere
ρωτάω | rotáo | ich frage
απαντάω | apandáo | ich antworte
περιμένω | periméno | ich warte
ταξιδεύω | taxidévo | ich reise
κολυμπάω | kolimbáo | ich schwimme
μαγειρεύω | majirévo | ich koche
παίζω | pézo | ich spiele
τραγουδάω | tragudáo | ich singe
χορεύω | chorévo | ich tanze
νομίζω | nomízo | ich glaube / meine
πιστεύω | pistévo | ich glaube (an)
θυμάμαι | thimáme | ich erinnere mich
ξεχνάω | xechnáo | ich vergesse
βοηθάω | voitháo | ich helfe
οδηγώ | odigó | ich fahre (Auto)
περπατάω | perpatáo | ich gehe zu Fuß
τρέχω | trécho | ich renne
κάθομαι | káthome | ich sitze
σηκώνομαι | sikónome | ich stehe auf
ξεκουράζομαι | xekurázome | ich ruhe mich aus
ελπίζω | elpízo | ich hoffe
λέω | léo | ich sage
εξηγώ | exigó | ich erkläre
δείχνω | díchno | ich zeige
φέρνω | férno | ich bringe
στέλνω | stélno | ich schicke
τηλεφωνώ | tilefonó | ich rufe an
κρατάω | kratáo | ich halte / reserviere
νοικιάζω | nikiázo | ich miete
αλλάζω | allázo | ich ändere / tausche
αρχίζω | archízo | ich beginne
τελειώνω | telióno | ich beende
ζω | zo | ich lebe
γνωρίζω | gnorízo | ich lerne kennen
φιλάω | filáo | ich küsse
γελάω | jeláo | ich lache
κλαίω | kléo | ich weine
χαίρομαι | chérome | ich freue mich
φοβάμαι | fováme | ich habe Angst
μπαίνω | béno | ich gehe hinein
βγαίνω | vjéno | ich gehe hinaus
ανεβαίνω | anevéno | ich steige hinauf
κατεβαίνω | katevéno | ich steige hinab
σταματάω | stamatáo | ich halte an
συνεχίζω | sinechízo | ich mache weiter
πλένω | pléno | ich wasche
ντύνομαι | dínome | ich ziehe mich an
κάνω μπάνιο | káno bánio | ich bade
κάνω ηλιοθεραπεία | káno iliotherapía | ich sonne mich
επισκέπτομαι | episképtome | ich besuche
φωτογραφίζω | fotografízo | ich fotografiere
δοκιμάζω | dokimázo | ich probiere
προτιμώ | protimó | ich bevorzuge
παραγγέλνω | parangélno | ich bestelle
ακυρώνω | akiróno | ich storniere
ξοδεύω | xodévo | ich gebe (Geld) aus
"""
