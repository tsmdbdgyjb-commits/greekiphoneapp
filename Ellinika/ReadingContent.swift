import Foundation

// Lesetexte mit Verständnisfragen. Bei jeder Frage ist die erste Antwort die richtige, die App mischt die Reihenfolge.
struct RQuestion: Hashable { let question: String; let options: [String] }
struct ReadingText: Identifiable, Hashable {
    let id: String
    let level: String
    let title: String
    let subtitle: String
    let gr: String
    let de: String
    let questions: [RQuestion]
    var generated = false
}

private func q(_ question: String, _ options: String...) -> RQuestion { RQuestion(question: question, options: options) }

let readingTexts: [ReadingText] = [
    ReadingText(id: "kafeneio", level: "A1", title: "Στο καφενείο", subtitle: "Im Café",
        gr: "Είναι Σάββατο πρωί. Η Άννα είναι στο καφενείο με τη φίλη της, τη Μαρία. Η Άννα πίνει έναν φραπέ με γάλα. Η Μαρία δεν πίνει καφέ. Πίνει ένα τσάι και τρώει μια τυρόπιτα. Ο καιρός είναι ωραίος και κάνει ζέστη. Μετά τον καφέ, οι δύο φίλες πάνε στην παραλία.",
        de: "Es ist Samstagmorgen. Anna ist mit ihrer Freundin Maria im Kafenio. Anna trinkt einen Frappé mit Milch. Maria trinkt keinen Kaffee. Sie trinkt einen Tee und isst eine Käsetasche. Das Wetter ist schön und es ist heiß. Nach dem Kaffee gehen die beiden Freundinnen an den Strand.",
        questions: [
            q("Wann sind Anna und Maria im Café?", "Am Samstagmorgen", "Am Sonntagabend", "Am Freitagmittag"),
            q("Was trinkt Maria?", "Einen Tee", "Einen Frappé", "Ein Wasser"),
            q("Was isst Maria?", "Eine Käsetasche", "Einen Salat", "Ein Eis"),
            q("Wie ist das Wetter?", "Schön und heiß", "Kalt und windig", "Es regnet"),
            q("Wohin gehen die Freundinnen danach?", "An den Strand", "Nach Hause", "Ins Museum"),
        ]),
    ReadingText(id: "nikos", level: "A1", title: "Με λένε Νίκο", subtitle: "Ich heiße Nikos",
        gr: "Γεια σας! Με λένε Νίκο και είμαι από την Κρήτη. Μένω στα Χανιά με τη γυναίκα μου και τα δύο παιδιά μας. Είμαι σαράντα χρονών. Δουλεύω σε ένα ξενοδοχείο κοντά στη θάλασσα. Το καλοκαίρι έχω πολλή δουλειά, γιατί έρχονται πολλοί τουρίστες. Τον χειμώνα έχω πιο πολύ χρόνο για την οικογένειά μου.",
        de: "Hallo! Ich heiße Nikos und komme aus Kreta. Ich wohne in Chania mit meiner Frau und unseren zwei Kindern. Ich bin vierzig Jahre alt. Ich arbeite in einem Hotel in der Nähe des Meeres. Im Sommer habe ich viel Arbeit, weil viele Touristen kommen. Im Winter habe ich mehr Zeit für meine Familie.",
        questions: [
            q("Woher kommt Nikos?", "Aus Kreta", "Aus Athen", "Aus Rhodos"),
            q("Wie viele Kinder hat er?", "Zwei", "Eins", "Drei"),
            q("Wie alt ist Nikos?", "Vierzig", "Dreißig", "Fünfzig"),
            q("Wo arbeitet er?", "In einem Hotel am Meer", "In einer Taverne", "In einer Schule"),
            q("Warum hat er im Sommer viel Arbeit?", "Weil viele Touristen kommen", "Weil seine Kinder Ferien haben", "Weil er ein Haus baut"),
        ]),
    ReadingText(id: "laiki", level: "A1", title: "Στη λαϊκή", subtitle: "Auf dem Wochenmarkt",
        gr: "Κάθε Τετάρτη έχει λαϊκή στη γειτονιά μας. Η γιαγιά μου πάει πάντα νωρίς το πρωί. Αγοράζει ντομάτες, αγγούρια, πατάτες και φρούτα. Σήμερα τα καρπούζια είναι πολύ φτηνά, ένα ευρώ το κιλό. Η γιαγιά αγοράζει ένα μεγάλο καρπούζι. Είναι βαρύ και εγώ το κουβαλάω στο σπίτι.",
        de: "Jeden Mittwoch gibt es in unserem Viertel einen Wochenmarkt. Meine Oma geht immer früh am Morgen. Sie kauft Tomaten, Gurken, Kartoffeln und Obst. Heute sind die Wassermelonen sehr billig, ein Euro das Kilo. Oma kauft eine große Wassermelone. Sie ist schwer und ich trage sie nach Hause.",
        questions: [
            q("An welchem Tag ist der Markt?", "Am Mittwoch", "Am Montag", "Am Samstag"),
            q("Wann geht die Oma zum Markt?", "Früh am Morgen", "Am Mittag", "Am Abend"),
            q("Was ist heute besonders billig?", "Die Wassermelonen", "Die Tomaten", "Die Kartoffeln"),
            q("Wie viel kostet ein Kilo?", "Einen Euro", "Zwei Euro", "Fünfzig Cent"),
            q("Wer trägt die Melone nach Hause?", "Die Person, die erzählt", "Die Oma", "Der Verkäufer"),
        ]),
    ReadingText(id: "mera", level: "A1", title: "Η μέρα μου", subtitle: "Mein Tag",
        gr: "Ξυπνάω κάθε μέρα στις επτά. Πρώτα πίνω καφέ και μετά κάνω ένα ντους. Στις οκτώ πάω στη δουλειά με το λεωφορείο. Δουλεύω σε ένα γραφείο στο κέντρο της Αθήνας. Το μεσημέρι τρώω μια σαλάτα με τους συναδέλφους μου. Το βράδυ μαγειρεύω, διαβάζω ένα βιβλίο και κοιμάμαι στις έντεκα.",
        de: "Ich wache jeden Tag um sieben auf. Zuerst trinke ich Kaffee und dann dusche ich. Um acht fahre ich mit dem Bus zur Arbeit. Ich arbeite in einem Büro im Zentrum von Athen. Mittags esse ich mit meinen Kollegen einen Salat. Abends koche ich, lese ein Buch und schlafe um elf.",
        questions: [
            q("Wann wacht die Person auf?", "Um sieben", "Um sechs", "Um acht"),
            q("Wie fährt sie zur Arbeit?", "Mit dem Bus", "Mit dem Auto", "Mit dem Fahrrad"),
            q("Wo arbeitet sie?", "In einem Büro in Athen", "In einem Geschäft in Thessaloniki", "Zu Hause"),
            q("Was isst sie mittags?", "Einen Salat", "Ein Souvlaki", "Nichts"),
            q("Was macht sie am Abend NICHT?", "Fernsehen", "Kochen", "Ein Buch lesen"),
        ]),
    ReadingText(id: "naxos", level: "A2", title: "Ταξίδι στη Νάξο", subtitle: "Eine Reise nach Naxos",
        gr: "Πέρσι το καλοκαίρι πήγα με τον άντρα μου στη Νάξο. Πήραμε το πλοίο από τον Πειραιά νωρίς το πρωί και φτάσαμε μετά από πέντε ώρες. Μείναμε σε ένα μικρό ξενοδοχείο στο χωριό Αγία Άννα, μόνο πενήντα μέτρα από την παραλία. Κάθε μέρα κολυμπούσαμε και τρώγαμε φρέσκο ψάρι στην ταβέρνα. Μια μέρα νοικιάσαμε αυτοκίνητο και επισκεφτήκαμε τα ορεινά χωριά. Ήταν οι καλύτερες διακοπές μας!",
        de: "Letzten Sommer bin ich mit meinem Mann nach Naxos gefahren. Wir nahmen früh am Morgen das Schiff von Piräus und kamen nach fünf Stunden an. Wir wohnten in einem kleinen Hotel im Dorf Agia Anna, nur fünfzig Meter vom Strand entfernt. Jeden Tag sind wir geschwommen und haben in der Taverne frischen Fisch gegessen. Eines Tages haben wir ein Auto gemietet und die Bergdörfer besucht. Es war unser schönster Urlaub!",
        questions: [
            q("Wann war die Reise?", "Letzten Sommer", "Diesen Winter", "Vor fünf Jahren"),
            q("Wie lange dauerte die Fahrt mit dem Schiff?", "Fünf Stunden", "Zwei Stunden", "Einen ganzen Tag"),
            q("Wo lag das Hotel?", "Nah am Strand", "In der Stadt Naxos", "In den Bergen"),
            q("Was haben sie in der Taverne gegessen?", "Frischen Fisch", "Gyros", "Moussaka"),
            q("Wofür haben sie ein Auto gemietet?", "Um die Bergdörfer zu besuchen", "Um zum Flughafen zu fahren", "Um einzukaufen"),
        ]),
    ReadingText(id: "farmakeio", level: "A2", title: "Στο φαρμακείο", subtitle: "In der Apotheke",
        gr: "— Καλησπέρα. Θα ήθελα κάτι για τον πονόλαιμο.\n— Έχετε και πυρετό;\n— Όχι, πυρετό δεν έχω, αλλά βήχω λίγο από χθες.\n— Τότε σας προτείνω αυτές τις καραμέλες για τον λαιμό και ένα σιρόπι για τον βήχα. Το σιρόπι το παίρνετε τρεις φορές την ημέρα, μετά το φαγητό.\n— Ευχαριστώ. Πόσο κάνουν;\n— Δώδεκα ευρώ όλα μαζί. Αν δεν είστε καλύτερα σε τρεις μέρες, πηγαίνετε σε γιατρό.\n— Εντάξει, ευχαριστώ πολύ!",
        de: "— Guten Abend. Ich hätte gern etwas gegen Halsschmerzen.\n— Haben Sie auch Fieber?\n— Nein, Fieber habe ich nicht, aber ich huste seit gestern ein bisschen.\n— Dann empfehle ich Ihnen diese Halsbonbons und einen Hustensaft. Den Saft nehmen Sie dreimal am Tag nach dem Essen.\n— Danke. Was kostet das?\n— Zwölf Euro zusammen. Wenn es Ihnen in drei Tagen nicht besser geht, gehen Sie zum Arzt.\n— In Ordnung, vielen Dank!",
        questions: [
            q("Welche Beschwerden hat die Person?", "Halsschmerzen und etwas Husten", "Fieber und Kopfschmerzen", "Bauchschmerzen"),
            q("Seit wann hustet sie?", "Seit gestern", "Seit einer Woche", "Seit heute Morgen"),
            q("Wie oft soll sie den Saft nehmen?", "Dreimal am Tag nach dem Essen", "Einmal am Abend", "Zweimal vor dem Essen"),
            q("Was kostet alles zusammen?", "Zwölf Euro", "Zwanzig Euro", "Zehn Euro"),
            q("Was soll sie tun, wenn es nach drei Tagen nicht besser ist?", "Zum Arzt gehen", "Wieder in die Apotheke kommen", "Mehr Saft nehmen"),
        ]),
    ReadingText(id: "party", level: "A2", title: "Ένα μήνυμα από τον Γιώργο", subtitle: "Eine Nachricht von Giorgos",
        gr: "Γεια σου Πέτρο! Τι κάνεις; Αυτή την Παρασκευή έχω γενέθλια και κάνω ένα πάρτι στο σπίτι μου. Θα έρθουν φίλοι από τη δουλειά και η αδερφή μου από τη Θεσσαλονίκη. Ξεκινάμε στις εννιά το βράδυ. Αν θέλεις, φέρε και την κοπέλα σου! Δεν χρειάζεται να φέρεις δώρο, μόνο καλή διάθεση. Πες μου μέχρι την Πέμπτη αν μπορείς να έρθεις. Τα λέμε, Γιώργος",
        de: "Hallo Petros! Wie geht's? Diesen Freitag habe ich Geburtstag und mache eine Party bei mir zu Hause. Es kommen Freunde von der Arbeit und meine Schwester aus Thessaloniki. Wir fangen um neun Uhr abends an. Wenn du willst, bring auch deine Freundin mit! Du musst kein Geschenk mitbringen, nur gute Laune. Sag mir bis Donnerstag, ob du kommen kannst. Bis dann, Giorgos",
        questions: [
            q("Warum macht Giorgos eine Party?", "Er hat Geburtstag", "Er hat eine neue Wohnung", "Er hat eine neue Arbeit"),
            q("Wo ist die Party?", "Bei Giorgos zu Hause", "In einer Bar", "Am Strand"),
            q("Wer kommt aus Thessaloniki?", "Seine Schwester", "Sein Bruder", "Seine Eltern"),
            q("Um wie viel Uhr beginnt die Party?", "Um neun Uhr abends", "Um acht Uhr abends", "Um zehn Uhr abends"),
            q("Bis wann soll Petros Bescheid geben?", "Bis Donnerstag", "Bis Freitag", "Bis Mittwoch"),
        ]),
    ReadingText(id: "xenodocheio", level: "A2", title: "Στο ξενοδοχείο", subtitle: "Im Hotel",
        gr: "Η οικογένεια Μύλερ φτάνει στο ξενοδοχείο αργά το απόγευμα. Στη ρεσεψιόν η υπάλληλος τους λέει ότι το δωμάτιό τους είναι στον τρίτο όροφο και έχει θέα στη θάλασσα. Το πρωινό σερβίρεται από τις επτά μέχρι τις δέκα. Η πισίνα είναι ανοιχτή όλη μέρα, αλλά το μπαρ κλείνει τα μεσάνυχτα. Ο κύριος Μύλερ ρωτάει για τον κωδικό του Wi-Fi. Η υπάλληλος του δίνει ένα χαρτάκι με τον κωδικό και τους εύχεται καλή διαμονή.",
        de: "Familie Müller kommt am späten Nachmittag im Hotel an. An der Rezeption sagt ihnen die Angestellte, dass ihr Zimmer im dritten Stock liegt und Meerblick hat. Das Frühstück wird von sieben bis zehn Uhr serviert. Der Pool ist den ganzen Tag geöffnet, aber die Bar schließt um Mitternacht. Herr Müller fragt nach dem WLAN-Passwort. Die Angestellte gibt ihm einen Zettel mit dem Passwort und wünscht ihnen einen schönen Aufenthalt.",
        questions: [
            q("Wann kommt Familie Müller an?", "Am späten Nachmittag", "Am frühen Morgen", "Um Mitternacht"),
            q("In welchem Stock liegt das Zimmer?", "Im dritten Stock", "Im ersten Stock", "Im Erdgeschoss"),
            q("Was hat das Zimmer?", "Meerblick", "Einen Balkon zum Garten", "Eine Küche"),
            q("Bis wann gibt es Frühstück?", "Bis zehn Uhr", "Bis neun Uhr", "Bis elf Uhr"),
            q("Was bekommt Herr Müller an der Rezeption?", "Einen Zettel mit dem WLAN-Passwort", "Eine Landkarte", "Einen zweiten Schlüssel"),
        ]),
    ReadingText(id: "pascha", level: "B1", title: "Το Πάσχα στην Ελλάδα", subtitle: "Ostern in Griechenland",
        gr: "Το Πάσχα είναι η πιο σημαντική γιορτή για τους Έλληνες, πιο σημαντική ακόμα και από τα Χριστούγεννα. Τη Μεγάλη Εβδομάδα πολλοί νηστεύουν και δεν τρώνε κρέας. Τη Μεγάλη Πέμπτη βάφουν τα αυγά κόκκινα. Το βράδυ του Μεγάλου Σαββάτου όλοι πηγαίνουν στην εκκλησία με λαμπάδες. Στις δώδεκα τα μεσάνυχτα ο παπάς λέει «Χριστός Ανέστη» και ο κόσμος απαντά «Αληθώς Ανέστη». Την Κυριακή του Πάσχα οι οικογένειες ψήνουν αρνί στη σούβλα, χορεύουν και γιορτάζουν μέχρι αργά.",
        de: "Ostern ist für die Griechen das wichtigste Fest, sogar wichtiger als Weihnachten. In der Karwoche fasten viele und essen kein Fleisch. Am Gründonnerstag färben sie die Eier rot. Am Abend des Karsamstags gehen alle mit Kerzen in die Kirche. Um Mitternacht sagt der Priester «Christus ist auferstanden» und die Leute antworten «Er ist wahrhaftig auferstanden». Am Ostersonntag grillen die Familien Lamm am Spieß, tanzen und feiern bis spät.",
        questions: [
            q("Welches Fest ist für die Griechen am wichtigsten?", "Ostern", "Weihnachten", "Neujahr"),
            q("Was machen viele in der Karwoche?", "Sie fasten und essen kein Fleisch", "Sie fahren ans Meer", "Sie backen Kuchen"),
            q("Wann werden die Eier rot gefärbt?", "Am Gründonnerstag", "Am Karfreitag", "Am Ostersonntag"),
            q("Was passiert um Mitternacht in der Kirche?", "Der Priester sagt «Christus ist auferstanden»", "Man isst Lamm", "Man färbt Eier"),
            q("Was essen die Familien am Ostersonntag?", "Lamm vom Spieß", "Fisch", "Gefüllte Weinblätter"),
        ]),
    ReadingText(id: "elia", level: "B1", title: "Η ελιά", subtitle: "Der Olivenbaum",
        gr: "Η ελιά είναι ένα από τα πιο παλιά δέντρα της Ελλάδας. Σύμφωνα με τη μυθολογία, η θεά Αθηνά χάρισε την πρώτη ελιά στους Αθηναίους, και γι' αυτό η πόλη πήρε το όνομά της. Σήμερα στην Ελλάδα υπάρχουν πάνω από εκατό εκατομμύρια ελαιόδεντρα. Η συγκομιδή γίνεται συνήθως από τον Νοέμβριο μέχρι τον Ιανουάριο. Οι Έλληνες χρησιμοποιούν το ελαιόλαδο σχεδόν σε κάθε φαγητό: στις σαλάτες, στα λαδερά, ακόμα και στα γλυκά. Γι' αυτό λένε ότι το ελαιόλαδο είναι το «υγρό χρυσάφι» της χώρας.",
        de: "Der Olivenbaum ist einer der ältesten Bäume Griechenlands. Der Mythologie nach schenkte die Göttin Athene den Athenern den ersten Olivenbaum, und deshalb bekam die Stadt ihren Namen. Heute gibt es in Griechenland über hundert Millionen Olivenbäume. Die Ernte findet meist von November bis Januar statt. Die Griechen verwenden Olivenöl in fast jedem Essen: in Salaten, in Gemüsegerichten mit Öl und sogar in Süßspeisen. Deshalb sagt man, das Olivenöl sei das «flüssige Gold» des Landes.",
        questions: [
            q("Wer schenkte den Athenern laut Mythos den ersten Olivenbaum?", "Die Göttin Athene", "Zeus", "Poseidon"),
            q("Wie viele Olivenbäume gibt es heute in Griechenland?", "Über hundert Millionen", "Etwa eine Million", "Etwa zehntausend"),
            q("Wann ist meistens die Olivenernte?", "Von November bis Januar", "Im Sommer", "Im Frühling"),
            q("Wofür verwenden die Griechen Olivenöl?", "Für fast jedes Essen, sogar für Süßes", "Nur für Salate", "Vor allem für Kosmetik"),
            q("Wie nennt man das Olivenöl?", "Das «flüssige Gold»", "Das «grüne Wasser»", "Das «Öl der Götter»"),
        ]),
]
