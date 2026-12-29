// 81 il ve büyükşehir ilçe listeleri
// Python tarafındaki province_prices.py ve districts.py ile birebir eşleşir

const List<String> allProvinces = [
  "Adana", "Adıyaman", "Afyonkarahisar", "Ağrı", "Aksaray", "Amasya",
  "Ankara", "Antalya", "Ardahan", "Artvin", "Aydın", "Balıkesir",
  "Bartın", "Batman", "Bayburt", "Bilecik", "Bingöl", "Bitlis",
  "Bolu", "Burdur", "Bursa", "Çanakkale", "Çankırı", "Çorum",
  "Denizli", "Diyarbakır", "Düzce", "Edirne", "Elazığ", "Erzincan",
  "Erzurum", "Eskişehir", "Gaziantep", "Giresun", "Gümüşhane",
  "Hakkari", "Hatay", "Iğdır", "Isparta", "İstanbul", "İzmir",
  "Kahramanmaraş", "Karabük", "Karaman", "Kars", "Kastamonu",
  "Kayseri", "Kilis", "Kırıkkale", "Kırklareli", "Kırşehir",
  "Kocaeli", "Konya", "Kütahya", "Malatya", "Manisa", "Mardin",
  "Mersin", "Muğla", "Muş", "Nevşehir", "Niğde", "Ordu", "Osmaniye",
  "Rize", "Sakarya", "Samsun", "Siirt", "Sinop", "Sivas",
  "Şanlıurfa", "Şırnak", "Tekirdağ", "Tokat", "Trabzon", "Tunceli",
  "Uşak", "Van", "Yalova", "Yozgat", "Zonguldak"
];

const Set<String> metropolitanProvinces = {
  "İstanbul", "Ankara", "İzmir", "Bursa", "Antalya", "Adana",
  "Konya", "Şanlıurfa", "Gaziantep", "Kocaeli", "Mersin",
  "Diyarbakır", "Hatay", "Manisa", "Kayseri", "Samsun",
  "Balıkesir", "Kahramanmaraş", "Van", "Aydın", "Denizli",
  "Muğla", "Sakarya", "Tekirdağ", "Ordu", "Malatya", "Erzurum",
  "Trabzon", "Mardin", "Eskişehir"
};

const Map<String, List<String>> districtsByProvince = {
  "İstanbul": [
    "Beşiktaş", "Kadıköy", "Şişli", "Sarıyer", "Bakırköy", "Ataşehir",
    "Üsküdar", "Beyoğlu", "Maltepe", "Kartal", "Bahçelievler",
    "Zeytinburnu", "Beylikdüzü", "Fatih", "Küçükçekmece", "Pendik",
    "Ümraniye", "Bağcılar", "Avcılar", "Esenyurt", "Başakşehir",
    "Sancaktepe", "Sultanbeyli", "Sultangazi", "Gaziosmanpaşa",
    "Esenler", "Bayrampaşa", "Güngören", "Eyüpsultan", "Arnavutköy",
    "Çatalca", "Silivri", "Büyükçekmece", "Tuzla", "Şile", "Adalar",
    "Beykoz", "Çekmeköy"
  ],
  "Ankara": [
    "Çankaya", "Yenimahalle", "Keçiören", "Mamak", "Etimesgut",
    "Sincan", "Altındağ", "Gölbaşı", "Pursaklar", "Polatlı",
    "Kahramankazan", "Elmadağ", "Çubuk", "Beypazarı", "Ayaş",
    "Nallıhan", "Haymana", "Bala", "Şereflikoçhisar", "Kızılcahamam",
    "Güdül", "Evren", "Akyurt", "Kalecik", "Çamlıdere"
  ],
  "İzmir": [
    "Konak", "Karşıyaka", "Bornova", "Buca", "Çiğli", "Bayraklı",
    "Balçova", "Narlıdere", "Gaziemir", "Karabağlar", "Menemen",
    "Torbalı", "Bergama", "Ödemiş", "Tire", "Selçuk", "Urla",
    "Çeşme", "Foça", "Menderes", "Kemalpaşa", "Aliağa", "Dikili",
    "Kınık", "Beydağ", "Kiraz", "Bayındır", "Karaburun", "Seferihisar",
    "Güzelbahçe"
  ],
  "Bursa": [
    "Nilüfer", "Osmangazi", "Yıldırım", "Mudanya", "Gemlik",
    "İnegöl", "Gürsu", "Kestel", "Karacabey", "Mustafakemalpaşa",
    "Orhangazi", "İznik", "Yenişehir", "Büyükorhan", "Harmancık",
    "Keles", "Orhaneli"
  ],
  "Antalya": [
    "Muratpaşa", "Konyaaltı", "Kepez", "Döşemealtı", "Aksu",
    "Alanya", "Manavgat", "Serik", "Kemer", "Kaş", "Kumluca",
    "Finike", "Gazipaşa", "Demre", "Elmalı", "Korkuteli", "Akseki",
    "Gündoğmuş", "İbradı"
  ],
  "Adana": [
    "Seyhan", "Çukurova", "Yüreğir", "Sarıçam", "Ceyhan", "Kozan",
    "İmamoğlu", "Karaisalı", "Karataş", "Aladağ", "Feke", "Pozantı",
    "Saimbeyli", "Tufanbeyli", "Yumurtalık"
  ],
  "Konya": [
    "Selçuklu", "Meram", "Karatay", "Ereğli", "Akşehir", "Beyşehir",
    "Seydişehir", "Ilgın", "Cihanbeyli", "Çumra", "Kulu",
    "Karapınar", "Bozkır", "Doğanhisar", "Hadim", "Hüyük",
    "Kadınhanı", "Sarayönü", "Taşkent", "Yunak", "Altınekin",
    "Derbent", "Emirgazi", "Güneysınır", "Halkapınar", "Tuzlukçu",
    "Ahırlı", "Çeltik"
  ],
  "Şanlıurfa": [
    "Eyyübiye", "Haliliye", "Karaköprü", "Siverek", "Viranşehir",
    "Akçakale", "Suruç", "Birecik", "Bozova", "Halfeti", "Hilvan",
    "Ceylanpınar", "Harran"
  ],
  "Gaziantep": [
    "Şahinbey", "Şehitkamil", "Oğuzeli", "Nizip", "İslahiye",
    "Nurdağı", "Araban", "Karkamış", "Yavuzeli"
  ],
  "Kocaeli": [
    "İzmit", "Gebze", "Darıca", "Çayırova", "Körfez", "Derince",
    "Gölcük", "Kartepe", "Başiskele", "Karamürsel", "Kandıra",
    "Dilovası"
  ],
  "Mersin": [
    "Yenişehir", "Mezitli", "Toroslar", "Akdeniz", "Tarsus",
    "Erdemli", "Silifke", "Anamur", "Mut", "Gülnar", "Aydıncık",
    "Bozyazı", "Çamlıyayla"
  ],
  "Diyarbakır": [
    "Kayapınar", "Yenişehir", "Bağlar", "Sur", "Ergani", "Silvan",
    "Bismil", "Çınar", "Çermik", "Dicle", "Eğil", "Hani", "Hazro",
    "Kocaköy", "Kulp", "Lice", "Çüngüş"
  ],
  "Hatay": [
    "Antakya", "İskenderun", "Defne", "Samandağ", "Dörtyol",
    "Kırıkhan", "Reyhanlı", "Belen", "Altınözü", "Arsuz", "Erzin",
    "Hassa", "Kumlu", "Payas", "Yayladağı"
  ],
  "Manisa": [
    "Yunusemre", "Şehzadeler", "Akhisar", "Turgutlu", "Salihli",
    "Alaşehir", "Soma", "Kırkağaç", "Demirci", "Sarıgöl",
    "Saruhanlı", "Ahmetli", "Gölmarmara", "Gördes", "Köprübaşı",
    "Kula", "Selendi"
  ],
  "Kayseri": [
    "Melikgazi", "Kocasinan", "Talas", "Develi", "İncesu",
    "Hacılar", "Yahyalı", "Bünyan", "Pınarbaşı", "Sarıoğlan",
    "Sarız", "Tomarza", "Felahiye", "Özvatan", "Akkışla"
  ],
  "Samsun": [
    "İlkadım", "Atakum", "Canik", "Bafra", "Çarşamba", "Vezirköprü",
    "Terme", "Alaçam", "Asarcık", "Ayvacık", "Havza", "Kavak",
    "Ladik", "Ondokuzmayıs", "Salıpazarı", "Tekkeköy", "Yakakent"
  ],
  "Balıkesir": [
    "Karesi", "Altıeylül", "Ayvalık", "Bandırma", "Edremit",
    "Burhaniye", "Erdek", "Gönen", "Susurluk", "Dursunbey",
    "Bigadiç", "Sındırgı", "İvrindi", "Kepsut", "Manyas", "Marmara",
    "Savaştepe", "Gömeç", "Havran", "Balya"
  ],
  "Kahramanmaraş": [
    "Onikişubat", "Dulkadiroğlu", "Elbistan", "Afşin", "Göksun",
    "Türkoğlu", "Pazarcık", "Andırın", "Çağlayancerit", "Ekinözü",
    "Nurhak"
  ],
  "Van": [
    "İpekyolu", "Tuşba", "Edremit", "Erciş", "Özalp", "Muradiye",
    "Gürpınar", "Çatak", "Bahçesaray", "Başkale", "Çaldıran",
    "Gevaş", "Saray"
  ],
  "Aydın": [
    "Efeler", "Kuşadası", "Didim", "Söke", "Nazilli", "İncirliova",
    "Germencik", "Bozdoğan", "Çine", "Karacasu", "Koçarlı",
    "Kuyucak", "Sultanhisar", "Yenipazar", "Buharkent", "Karpuzlu"
  ],
  "Denizli": [
    "Pamukkale", "Merkezefendi", "Çivril", "Acıpayam", "Tavas",
    "Honaz", "Buldan", "Sarayköy", "Çal", "Çameli", "Çardak",
    "Bekilli", "Beyağaç", "Baklan", "Güney", "Kale", "Serinhisar"
  ],
  "Muğla": [
    "Menteşe", "Bodrum", "Fethiye", "Marmaris", "Milas", "Datça",
    "Ortaca", "Dalaman", "Köyceğiz", "Ula", "Yatağan", "Kavaklıdere",
    "Seydikemer"
  ],
  "Sakarya": [
    "Adapazarı", "Serdivan", "Erenler", "Arifiye", "Hendek",
    "Akyazı", "Karasu", "Geyve", "Pamukova", "Söğütlü", "Ferizli",
    "Kaynarca", "Kocaali", "Sapanca", "Taraklı"
  ],
  "Tekirdağ": [
    "Süleymanpaşa", "Çorlu", "Çerkezköy", "Kapaklı", "Malkara",
    "Hayrabolu", "Muratlı", "Saray", "Marmaraereğlisi", "Şarköy"
  ],
  "Ordu": [
    "Altınordu", "Ünye", "Fatsa", "Perşembe", "Gölköy", "Korgan",
    "Kumru", "Mesudiye", "Akkuş", "Aybastı", "Çamaş", "Çatalpınar",
    "Çaybaşı", "Gülyalı", "Gürgentepe", "İkizce", "Kabadüz",
    "Kabataş", "Çamlıca", "Ulubey"
  ],
  "Malatya": [
    "Battalgazi", "Yeşilyurt", "Doğanşehir", "Akçadağ", "Hekimhan",
    "Darende", "Pütürge", "Arapgir", "Arguvan", "Kale", "Kuluncak",
    "Yazıhan"
  ],
  "Erzurum": [
    "Yakutiye", "Palandöken", "Aziziye", "Pasinler", "Horasan",
    "Oltu", "Ilıca", "Aşkale", "Çat", "Hınıs", "İspir", "Karaçoban",
    "Karayazı", "Köprüköy", "Narman", "Olur", "Pazaryolu", "Şenkaya",
    "Tekman", "Tortum", "Uzundere"
  ],
  "Trabzon": [
    "Ortahisar", "Akçaabat", "Yomra", "Arsin", "Araklı", "Of",
    "Sürmene", "Vakfıkebir", "Maçka", "Beşikdüzü", "Çarşıbaşı",
    "Çaykara", "Dernekpazarı", "Düzköy", "Hayrat", "Köprübaşı",
    "Şalpazarı", "Tonya"
  ],
  "Mardin": [
    "Artuklu", "Kızıltepe", "Midyat", "Nusaybin", "Derik",
    "Mazıdağı", "Ömerli", "Savur", "Dargeçit", "Yeşilli"
  ],
  "Eskişehir": [
    "Tepebaşı", "Odunpazarı", "Sivrihisar", "Çifteler", "İnönü",
    "Mahmudiye", "Alpu", "Beylikova", "Günyüzü", "Han", "Mihalgazi",
    "Mihalıççık", "Sarıcakaya", "Seyitgazi", "Çukurhisar", "Gürsu"
  ],
};