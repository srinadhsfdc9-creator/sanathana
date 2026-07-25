const fs = require('fs');
const path = require('path');

const basePath = 'c:/Users/user/OneDrive/Desktop/Santhana/sanatana_darshan/lib/data/repositories';

const mahabharataContent = `import '../models/scripture_model.dart';

final List<ScriptureChapter> mahabharataLessons = [
  ScriptureChapter(
    id: 'maha_ep_karna',
    number: 1,
    title: {'en': 'Krishna & Karna: Dharma vs Fate', 'te': 'కృష్ణుడు & కర్ణుడు'},
    storyContext: {'en': 'Kurukshetra war start ayye mundu, Karna chala baadha tho Krishna daggara tana life gurinchi question chestadu: "**Krishna, nenu puttutone na thalli nannu vadilesindi. Na caste valla Drona naku vidya nerpinchaledu. Na tappu lekundane Parashuramudu nannu shaminchadu, Draupadi sabhalo nannu avamaninchindi. Na life antha intha unfair ga enduku undi Krishna? Nenu enduku Dharma follow avvali?**"'},
    formalQuote: {'en': 'uddharēd ātmanātmānaṃ nātmānam avasādayēt ।\\nātmaiva hyātmanō bandhur ātmaiva ripur ātmanaḥ ॥'},
    detailedSummary: {'en': 'Appudu Krishna navvi ila antadu: "**Karna, na life chudu. Nenu puttinde jail lo. Puttagane na parents ki dooram ayyanu. Nenu nadaka neravakumunde nannu champadaniki chala mandi rakshasulu vacharu. Life evariki fair ga undadu Karna. Kani aa kastalu vachinappudu nuvvu ela react avuthavu annade nee character ni decide chestundi.**"\\n\\n**Life Lesson:** Life lo situations mana control lo undavu, kani manalni maname uddarinchukovali, manalni maname kinda padesukokudadu. Nuvvu Dharmam tho unte, adi ninnu eppatikaina protect chestundi.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'maha_ep_yaksha',
    number: 2,
    title: {'en': 'Yudhisthira & Yaksha: The Greatest Wonder', 'te': 'యక్ష ప్రశ్నలు'},
    storyContext: {'en': 'Vanavasam time lo Pandavulu daaham tho okkoka sarassu daggraki velli water taagabotharu. Kani akkada unna Yakshudu "**Na prashnalaku badhulu cheppakunda taagithe chanipotaru**" ani antadu. Evaru vinaru, andaru chanipotaru. Chivariki Dharmaraju vachi aa Yakshudi prashnalaku opikaga samadhanam cheptadu. Yakshudu adugutadu: "**Ee prapancham lo athi pedda ashcharyam (wonder) enti?**"'},
    formalQuote: {'en': 'ahanyahani bhūtāni gacchantīha yamālayam ।\\nśēṣāḥ sthāvaramicchanti kimāścaryamataḥ param ॥'},
    detailedSummary: {'en': 'Dharmaraju ila antadu: "**Roju mana chuttu chala mandi chanipovatam manam chustune untam. Ayina sare, brathiki unnavallu manam matram eppatiki brathike untam anukuntaru. Deenikanna pedda ashcharyam inkoti ledu.**"\\n\\n**Life Lesson:** Death is inevitable. Kani manam eppudu eternal ga unte chustam ani greed tho bratukutam. Ee real truth ni accept chesi, unna time ni manchiga, dharma margam lo bratukuthu spend cheyyali.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'maha_ep_draupadi',
    number: 3,
    title: {'en': 'Draupadi & Krishna: Complete Surrender', 'te': 'ద్రౌపది వస్త్రాపహరణం'},
    storyContext: {'en': 'Dyutha sabhalo Draupadi ni Dushyasanudu avamanistu untadu. Thana bharthalu chustu untaru, kani evaru help cheyyaleru. Bhishma, Drona lanti peddalu kooda thala dinchukuni untaru. Draupadi tana own strength ni, tharvata tana bharthalni, tharvata sabhalo peddalni nammukundi. Kani last ki evaru raledu. Appudu aame tana rendu chethulu paiki etthi: "**Hey Govinda, Dwarakavasin, nannu rakshinchu!**" ani completely Krishna ki surrender aipothundi.'},
    formalQuote: {'en': 'hē kr̥ṣṇa hē yādavā śakha hē rāma hē gōvinda ।\\nrakṣa māṃ śaraṇāgatāṃ rakṣa māṃ śaraṇāgatām ॥'},
    detailedSummary: {'en': 'Aame eppudaite tana ego ni vadhilesi, tana force tho try cheyyadam aapesi, poorthiga bhagavanthudi meeda bharam vesindo, appudu ventane Sri Krishna devudu vachi aameni protect chestadu. Vastraalu antham lekunda isthadu.\\n\\n**Life Lesson:** Manam prathi problem ni mana power tho, leda mana contacts tho solve cheyyali anukuntam. Kani konni situations lo ego ni vadilesi, God ki complete ga surrender ayithe, aayane manalni miraculous ga kaapadutadu.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'maha_ep_bhishma',
    number: 4,
    title: {'en': 'Bhishma & Yudhisthira: A Leader\\'s Duty', 'te': 'శాంతి పర్వం'},
    storyContext: {'en': 'Kurukshetra war aipoina tarvata Dharmaraju chala baadha paduthuntadu. "**Intha mandi ni champi vachina ee rajyam naku vaddu**" ani sanyasam teesukovali anukuntadu. Appudu Sri Krishnudu Dharmarajuni ampa shayya (bed of arrows) meeda unna Bhishma Pitamahudi daggarki teeskeltadu. Bhishmudu chanipoye mundu Dharmaraju ki Raja Dharmam gurinchi cheptadu.'},
    formalQuote: {'en': 'rājñō hi vrataṃ yallōkarañjanam ।\\nprajāsu ca yathā pitā tathā vartēt ॥'},
    detailedSummary: {'en': 'Bhishmudu antadu: "**Raju ki thalli thandri leru, koduku biddalu leru. Prajale tana family. Tana personal feelings, emotions, baadhalu kante Prajala happiness ey tana first priority undali. Dharmam kosam entha sacrifice ayina cheyyali.**"\\n\\n**Life Lesson:** Leadership ante power kaadu, adi oka pedda responsibility. Nuvvu leader vi ayithe, nee selfish needs kante, nee chuttu unna valla welfare ke nuvvu importance ivvali. Ade nijamaina Dharma.'},
    verses: [],
  )
];
`;

const ramayanaContent = `import '../models/scripture_model.dart';

final List<ScriptureChapter> ramayanaLessons = [
  ScriptureChapter(
    id: 'ram_ep_saranagati',
    number: 1,
    title: {'en': 'Sri Rama: The Vow of Protection', 'te': 'శ్రీ రాముడి అభయం'},
    storyContext: {'en': 'Lanka war ki mundu Vibhishanudu (Ravanasuridi thammudu) Ramudi daggarki vastadu tana annani vadilesi. Sugrivudu, migatha kothi sena andaru antaru: "**Vadu shatruvu thammudu, vadini nammakudadu, champeddam!**" ani. Kani Ramudu matram navvutu Vibhishanudi side theeskuntadu. Ee context lo Ramudu oka goppa life vow (sashasanam) cheptadu.'},
    formalQuote: {'en': 'sakr̥dēva prapannāya tavāsmīti ca yācatē ।\\nabhayaṃ sarvabhūtēbhyō dadāmyētad vratam mama ॥'},
    detailedSummary: {'en': 'Ramudu ila annadu: "**Evaraina sare, okkasari na daggara vachi, kannillatho \'Rama, nenu nee vadini, nannu rakshinchu\' ani sharanu korithe chalu. Atuvanti vyaktiki samastha pranula nundi, samastha bhayala nundi nenu rakshana kalpistanu. Idi na aashayam, idi na vratam.**"\\n\\n**Life Lesson:** God is absolute forgiveness and unconditional love. Nuvvu entha pedda thappu chesina sare, pure heart tho surrender ayithe, Bhagavanthudu ninnu accept chestadu, ninnu protect chestadu.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'ram_ep_bharata',
    number: 2,
    title: {'en': 'Rama & Bharata: Duty Over Power', 'te': 'పాదుకా పట్టాభిషేకం'},
    storyContext: {'en': 'Kaikeyi valla Ramudu adavulaku vellipoyadu ani telisina ventane Bharatudu Ayodhya nundi adaviki parigettukuntu vastadu. "**Anna, idi nee rajyam, nuvvu vachi raja avvali, nenu avvanu**" ani edustadu. Kani Ramudu oppukodu, pitha vakya paripalana (father\\'s promise) follow avvali antadu. Appudu Bharatudu em chestadu?'},
    formalQuote: {'en': 'pādukē tvēratē dattva rājyē paripālaye ।\\ncaturdaśē varṣē tvāṃ na drakṣyāmi cēt praviśyāmi hutāśanam ॥'},
    detailedSummary: {'en': 'Bharatudu Ramudi padukalu (sandals) adigi teeskuni, tana netthi meeda pettukuni Ayodhya ki vastadu. Ayodhya lo kakunda, Nandigramam lo oka hut kattukuni, aa padukalanu simhasanam meeda petti, 14 years aa padukala peru meeda sanyasi laaga rule chestadu.\\n\\n**Life Lesson:** Power and greed kanna family values and Dharma goppavi. Bharatudu power vachina kooda daniki tempt avvaledu. Duty ni attachment lekunda ela cheyyalo Bharatudu chupinchadu.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'ram_ep_jatayu',
    number: 3,
    title: {'en': 'Jatayu: Dying for a Noble Cause', 'te': 'జటాయువు త్యాగం'},
    storyContext: {'en': 'Ravanasurudu Sita ammavarni kidnapp chesi pushpaka vimanam lo theeskeltunappudu, musali pakshi ayina Jatayu addam vastadu. Ravanasurudu lanti maha balavanthudi tho godavapadithe tana pranalu pothayi ani Jatayu ki telusu. Ayina sare, he fights back.'},
    formalQuote: {'en': 'na hi dharmaiḥ parityaktā rāghavēṇa mahātmanā ।\\nrāvaṇa kṣamate trātuṃ tvāmahaṃ yāvat prāṇā me śarīre ॥'},
    detailedSummary: {'en': 'Jatayu tana pranaalu poye daka fight chestadu. Aakhari lo Ravanasurudu Jatayu rekkalu narikestadu. Kani aa fight valla Ramudiki Sita ni etthukellaru anna direction telustundi. Ramudu vachi Jatayu ki tana chetulatho anthyakriyalu chestadu, oka thandri ki chesinattu.\\n\\n**Life Lesson:** Result thelisi kooda right thing kosam stand theeskovadam true heroism. Adharmaanni chusi bhayapadi silent ga undatam kanna, Dharma kosam pranalu ivvadam goppa. Evaru Dharmam kosam nilabadatharo, varini bhagavanthudu ashirvadistadu.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'ram_ep_hanuman',
    number: 4,
    title: {'en': 'Hanuman in Lanka: Faith & Action', 'te': 'సుందరకాండ: హనుమంతుని విశ్వాసం'},
    storyContext: {'en': 'Hanumanthudu 100 yojanaala samudranni dhati Lanka ki velthadu. Akkada Sita ammavarni vethukuthu antha thirugutadu. Ratri antha vethikina aame kanipinchadu. Oka second Hanumanthudiki depression vastundi. "**Nenu fail ayyanu, Sita chanipoyi untundi, nenu elago face chupinchalenu, ikkade pranalu vadilestanu**" anukuntadu. Kani the next second...'},
    formalQuote: {'en': 'anirvēdaḥ śriyō mūlam anirvēdaḥ paraṃ sukham ।\\nanirvēdō hi satataṃ sarvārthēṣu pravartakaḥ ॥'},
    detailedSummary: {'en': 'Hanumanthudu ventane lechi: "**Depression and giving up is the root of failure. Nenu Ramudi bantumini, nenu eppatiki give up cheyyanu. Nenu Ashoka Vanam lo vethukutanu**" ani vethikite aame kanipistundi.\\n\\n**Life Lesson:** Self-doubt and giving up is our biggest enemy. Ee prapancham lo entha goppa vallakaina down moments vastayi, kani "Anirvedam" (Never giving up attitude) is the key to success. Believe in God and keep taking action.'},
    verses: [],
  )
];
`;

const gitaContent = `import '../models/scripture_model.dart';

final List<ScriptureChapter> gitaLessons = [
  ScriptureChapter(
    id: 'gita_ep_soul',
    number: 1,
    title: {'en': 'The Eternal Soul (Sankhya Yoga)', 'te': 'ఆత్మ తత్వం'},
    storyContext: {'en': 'Kurukshetra war start ayye time ki, Arjunudu eduruga unna tana thatha Bhishmudi ni, Guru Dronacharya ni chusi bayapadi, dhanassu (bow) kindha padesi "**Nenu na sontha vallani champalenu Krishna, naku ee war vaddu, nenu vellipothanu**" ani edustadu. Appudu Krishna aadini chusi navvi, asalu Ee Body enti, Soul enti ani explain chestadu.'},
    formalQuote: {'en': 'nainaṃ chindanti śastrāṇi nainaṃ dahati pāvakaḥ ।\\nna cainaṃ klēdayantyāpō na śōṣayati mārutaḥ ॥'},
    detailedSummary: {'en': 'Krishna antadu: "**Arjuna, nuvvu evarini champestanu ani baadha padutunnavo, aa Atma (Soul) ni eppatiki evaru champaleru. Kathi daanni koyaledu, masi cheyyaledu. Neeru daanni thadapaledu. Gaali daanni aarabettaledu. Ee shariram oka chinipoyina chokka lantidi, Atma kotha chokka veskuntundi. Chaavu ante bhayapadaku.**"\\n\\n**Life Lesson:** Manam tiskune stress antha ee chinna life kosame. Kani we are eternal souls. Mana fears, mana ego antha chinna body based. Ee broad perspective thelisithe bhayam potundi.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'gita_ep_karma',
    number: 2,
    title: {'en': 'Nishkama Karma: Duty over Results', 'te': 'నిష్కామ కర్మ'},
    storyContext: {'en': 'Arjunudu inka doubt tho: "**Sare, nenu champite naake papam vastundi kada? Result bad ga unte enduku cheyyali?**" ani adugutadu. Appudu Krishnudu prapancham lone the most famous quote of Bhagavad Gita cheptadu, adi Karma Yoga gurinchi.'},
    formalQuote: {'en': 'karmaṇyēvādhikārastē mā phalēṣu kadācana ।\\nmā karmaphalahēturbhūrmā tē saṅgō\\'stvakarmaṇi ॥'},
    detailedSummary: {'en': 'Krishna ila annadu: "**Arjuna, neeku kevalam nee pani (Duty/Karma) cheyyadanike hakku undi. Aa pani valla vache Result (Phalam) meeda neeku eppatiki hakku ledu. Result gurinchi aalochinchi pani cheyyadam aapaku. Alagani pani cheyyakunda kooda undaku.**"\\n\\n**Life Lesson:** Manam eppudu success vastunda, failure vastunda ani tension padatam valle depression vastundi. Focus completely on giving your 100% in your process. Results are in God\\'s hands. Do your duty without attachment.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'gita_ep_mind',
    number: 3,
    title: {'en': 'Conquering the Mind (Dhyana Yoga)', 'te': 'మనస్సును జయించడం'},
    storyContext: {'en': 'Krishnudu mind ni control cheskovali ani cheppinappudu, Arjunudu "**Krishna, ee gaali ni aapatam entha kastamo, mana mind ni control cheyatam kooda anthe kastam kada? Adi eppudu ikkada akkada thirugutune untundi**" antadu.'},
    formalQuote: {'en': 'bandhurātmātmanastasya yēnātmaivātmanā jitaḥ ।\\nanātmanastu śatrutvē vartētātmaiva śatruvat ॥'},
    detailedSummary: {'en': 'Krishna agreed and said: "**Avunu Arjuna, mind ni control cheyatam chala kastam. Kani Abhyasam (Practice) and Vairagyam (Detachment) tho daanni gelavachu. Evarithe tama mind ni control chestharo, aa mind variki best friend avuthundi. Evarithe mind cheppinatlu vintaro, vallaki tama mind ey prapancham lo sabse pedda shatruvu (worst enemy) avuthundi.**"\\n\\n**Life Lesson:** Mana life lo pedda enemies evaro bayata leru, mana uncontroll mind ey mana biggest enemy. Daily meditation and focus tho mind ni mana friend ga marcheskovali.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'gita_ep_bhakti',
    number: 4,
    title: {'en': 'The Power of Pure Love (Bhakti Yoga)', 'te': 'భక్తి యోగం'},
    storyContext: {'en': 'God ni reach avvadaniki yagnalu, poojalu, chala hard penance cheyyala ani doubt vachinappudu, Sri Krishna Bhakti Yoga gurinchi, pure love of devotion gurinchi oka beautiful promise chestadu.'},
    formalQuote: {'en': 'patraṃ puṣpaṃ phalaṃ tōyaṃ yō mē bhaktyā prayacchati ।\\ntadahaṃ bhaktyupahr̥tamaśnāmi prayatātmanaḥ ॥'},
    detailedSummary: {'en': 'Krishna ila antadu: "**Naaku pedda pedda gold aabharanalo, lakshala kharchu pette yagnalo akkarledu. Evaraina sachi-bhakti (pure love) tho naku oka aaku (leaf), oka puvvu (flower), oka phalam (fruit), leda kaneesam konchem neellu (water) isthe chalu, nenu daanni chala prematho swikaristanu.**"\\n\\n**Life Lesson:** God doesn\\'t care about our bank balance or grand rituals. Aayaniki kavalsindi mana pure intention and heart. Prati chinna pani ni God ki love tho offer cheste ade pedda pooja.'},
    verses: [],
  ),
  ScriptureChapter(
    id: 'gita_ep_surrender',
    number: 5,
    title: {'en': 'The Final Secret: Complete Surrender', 'te': 'శరణాగతి రహస్యం'},
    storyContext: {'en': 'Bhagavad Gita antha cheppina tarvata, Karma, Jnana, Dhyana yogalu anni vinna tarvata, Arjunudiki inka slight confusion untundi. Appudu Krishnudu tana The Most Secret and Final Instruction isthadu (Charama Shlokam).'},
    formalQuote: {'en': 'sarvadharmānparityajya māmēkaṃ śaraṇaṃ vraja ।\\nahaṃ tvā sarvapāpēbhyō mōkṣayiṣyāmi mā śucaḥ ॥'},
    detailedSummary: {'en': 'Krishna totally says: "**Arjuna, anni rules, anni dharmalu pakkana pettu. Nuvvu kevalam nannu okkadinne nammuko, naku complete ga surrender aipo. Ninnu anni paapala nundi, kastala nundi nenu vidipistanu. Nuvvu eppatiki bhayapadaku (Ma Sucha).**"\\n\\n**Life Lesson:** Life lo anni problems maname solve cheskolemu. Manam mana effort pettina tarvata, results and tension ni God ki vadileyali. He is the ultimate protector. Complete trust in God is the final stage of spiritual life.'},
    verses: [],
  )
];
`;

fs.writeFileSync(path.join(basePath, 'mahabharata_lessons_data.dart'), mahabharataContent);
fs.writeFileSync(path.join(basePath, 'ramayana_lessons_data.dart'), ramayanaContent);
fs.writeFileSync(path.join(basePath, 'gita_lessons_data.dart'), gitaContent);

console.log('Successfully seeded more Tanglish scripture episodes!');
