import 'landmark.dart';

class LandmarksData {
  static final List<Landmark> landmarks = [
    // 1. REGISTAN
    Landmark(
      id: '1',
      nameUz: 'Registon Maydoni',
      nameEn: 'Registan Square',
      nameRu: 'Площадь Регистан',
      descriptionUz:
      'Samarqandning yuragi va butun O‘rta Osiyoning me’moriy durdonasi hisoblanadi. Bu yerda uchta ulkan va mahobatli medresa joylashgan: Mirzo Ulug‘bek medresasi (1417-1420), Sherdor medresasi (1619-1636) va Tillakor medresasi (1646-1660). Har bir bino o‘ziga xos koshinli naqshlar, moviy gumbazlar va baland minoralar bilan bezatilgan bo‘lib, o‘rta asrlar Sharq madaniyatining yuksak namunasini namoyon etadi. Registon asrlar davomida shahar markazi, savdo-sotiq va ilm-fan maskani bo‘lib xizmat qilgan. Bugungi kunda u UNESCOning Butunjahon merosi ro‘yxatiga kiritilgan va dunyo sayyohlarini o‘zining sehrli jilosi bilan hayratga solib kelmoqda.',
      descriptionEn:
      'The heart of Samarkand and an architectural masterpiece of all Central Asia. It features three grand and magnificent madrasahs: Ulugh Beg Madrasah (1417-1420), Sher-Dor Madrasah (1619-1636), and Tilya-Kori Madrasah (1646-1660). Each building is decorated with unique mosaic patterns, azure domes, and tall minarets, showcasing the high standard of medieval Oriental culture. For centuries, Registan served as the city center, a place for trade, and a hub of science and education. Today, it is listed as a UNESCO World Heritage site and continues to amaze tourists from all over the world with its magical brilliance and historical significance.',
      descriptionRu:
      'Сердце Самарканда и архитектурная жемчужина всей Средней Азии. Здесь расположены три величественных медресе: медресе Улугбека (1417-1420), медресе Шердор (1619-1636) и медресе Тилля-Кори (1646-1660). Каждое здание украшено уникальными мозаичными узорами, лазурными куполами и высокими минаретами, являя собой ярчайший пример средневекового восточного зодчества. На протяжении веков Регистан служил центром города, местом торговли, науки и образования. Сегодня он включен в список Всемирного наследия ЮНЕСКО и продолжает восхищать туристов со всего мира своим магическим блеском и грандиозностью.',
      latitude: 39.6548,
      longitude: 66.9757,
      image: 'https://www.youtube.com/watch?v=3UuozyxxZm4',
      category: 'Medresa',
      rating: 5.0,
    ),

    // 2. GURI AMIR
    Landmark(
      id: '2',
      nameUz: 'Amir Temur Maqbarasi (Go‘ri Amir)',
      nameEn: 'Gur-e-Amir Mausoleum',
      nameRu: 'Мавзолей Гур-Эмир',
      descriptionUz:
      'Buyuk sarkarda va Markaziy Osiyo hukmdori Amir Temur hamda uning avlodlari, jumladan Mirzo Ulug‘bek va Shohruh Mirzo dafn etilgan muqaddas maqbara. 1404-yilda qurilgan ushbu majmua dastlab Temurning nabirasi Muhammad Sulton uchun barpo etilgan edi. Maqbaraning tashqi ko‘rinishi o‘zining ulkan moviy gumbazi va geometrik naqshlari bilan ajralib tursa, ichki qismi tilla suvi yuritilgan nafis bezaklar va koshinlar bilan hayratga soladi. Bu yerda Temurning qabri ustiga qo‘yilgan to‘q yashil nefrit toshi dunyodagi eng noyob eksponatlardan biri hisoblanadi. Maqbara o‘zida temuriylar davri me’morchiligining eng nafis sirlarini mujassam etgan.',
      descriptionEn:
      'The sacred burial place of the great conqueror and ruler of Central Asia, Amir Timur, and his descendants, including Ulugh Beg and Shahrukh Mirza. Built in 1404, this complex was originally intended for Timur’s grandson, Muhammad Sultan. The exterior of the mausoleum is distinguished by its massive azure dome and geometric patterns, while the interior dazzles with delicate gold-leaf decorations and intricate tilework. The dark green jade stone placed over Timur’s grave is one of the rarest specimens in the world. The mausoleum embodies the most refined architectural secrets of the Timurid era, representing a pinnacle of Islamic art and structural engineering.',
      descriptionRu:
      'Усыпальница великого полководца и правителя Центральной Азии Амира Тимура и его потомков, включая Мирзо Улугбека и Шахруха Мирзо. Построенный в 1404 году, этот комплекс изначально предназначался для внука Тимура — Мухаммад-Султана. Внешний вид мавзолея выделяется огромным лазурным куполом и геометрическими узорами, а интерьер поражает изысканным золотым декором и мозаикой. Темно-зеленая нефритовая плита, установленная над могилой Тимура, является одним из самых редких экспонатов в мире. Мавзолей воплощает в себе самые утонченные секреты зодчества эпохи Темуридов, являясь шедевром исламского искусства.',
      latitude: 39.6483,
      longitude: 66.9691,
      image: 'https://www.youtube.com/watch?v=hFusOaF0ikg',
      category: 'Maqbara',
      rating: 4.9,
    ),

    // 3. BIBI-KHANYM
    Landmark(
      id: '3',
      nameUz: 'Bibi-Xonim Masjidi',
      nameEn: 'Bibi-Khanym Mosque',
      nameRu: 'Мечеть Биби-Ханум',
      descriptionUz:
      '1399-1404 yillarda Amir Temurning Hindiston yurishidan so‘ng uning buyrug‘i bilan qurilgan mahobatli bino. O‘sha davrning dunyodagi eng yirik va eng muhtasham masjidlaridan biri bo‘lib, u islom olamidagi qudrat ramzi hisoblangan. U o‘zining ulkan kirish darvozasi, moviy gumbazlari va hovlisidagi ulkan tosh lavhi (Qur’on qo‘yish uchun mo‘ljallangan) bilan mashhur. Qurilishda o‘sha davrning eng mohir ustalari va me’morlari ishtirok etishgan, hatto Hindistondan keltirilgan fillar og‘ir yuklarni tashishda ishlatilgan. Masjid asrlar davomida zilzilalar natijasida shikastlangan bo‘lsa-da, qayta tiklanib, o‘zining avvalgi ulug‘vorligini qaytarib olgan.',
      descriptionEn:
      'A majestic structure built between 1399 and 1404 by order of Amir Timur after his successful Indian campaign. At that time, it was one of the largest and most magnificent mosques in the world, serving as a symbol of power in the Islamic world. It is famous for its enormous entrance portal, azure domes, and the giant stone Quran stand located in the courtyard. The most skilled craftsmen and architects of the era participated in its construction, and elephants brought from India were even used to transport heavy materials. Although the mosque was damaged by earthquakes over the centuries, it has been meticulously restored to regain its former glory and architectural splendor.',
      descriptionRu:
      'Величественное здание, построенное в 1399-1404 годах по приказу Амира Тимура после его успешного похода в Индию. В то время это была одна из самых больших и грандиозных мечетей в мире, служившая символом могущества исламского мира. Она знаменита своим колоссальным входным порталом, лазурными куполами и гигантской каменной подставкой для Корана во внутреннем дворе. В строительстве принимали участие лучшие мастера и архитекторы той эпохи, а для перевозки тяжелых грузов использовались слоны, привезенные из Индии. Несмотря на повреждения от землетрясений, мечеть была отреставрирована, вернув свое былое величие и великолепие.',
      latitude: 39.6606,
      longitude: 66.9793,
      image: 'https://www.youtube.com/watch?v=l4-3POO3Z48',
      category: 'Masjid',
      rating: 4.8,
    ),

    Landmark(
      id: '4',
      nameUz: 'Shohi Zinda Majmuasi',
      nameEn: 'Shah-i-Zinda Ensemble',
      nameRu: 'Ансамбль Шахи-Зинда',
      descriptionUz:
      'XIV-XV asrlarga oid noyob maqbaralar majmuasi bo‘lib, u "Tirik shoh" degan ma’noni anglatadi. Bu yerda Muhammad payg‘ambarning amakivachchasi Qusam ibn Abbosning muqaddas qabri joylashgan. Majmua tor ko‘cha bo‘ylab joylashgan 20 dan ortiq binolardan iborat bo‘lib, ularning har biri o‘ziga xos koshinli va sirli naqshlari bilan ajralib turadi. Moviy, havorang va feruza rangli koshinlar uyg‘unligi tufayli bu yer "moviy muzey" deb ham ataladi. Shohi Zinda nafaqat tarixiy yodgorlik, balki asrlar davomida shakllangan ziyoratgoh va o‘rta asr me’moriy bezak san’atining eng yuqori nuqtasi hisoblanadi.',
      descriptionEn:
      'A unique complex of mausoleums from the 14th-15th centuries, whose name translates to "The Living King." It houses the sacred shrine of Kusam ibn Abbas, a cousin of the Prophet Muhammad. The ensemble consists of more than 20 buildings lined along a narrow street, each distinguished by its exquisite tilework and mystical patterns. Known as the "Blue Museum" due to the harmony of deep blue, light blue, and turquoise tiles, it offers a breathtaking visual experience. Shah-i-Zinda is not only a historical monument but also a revered pilgrimage site and a pinnacle of medieval architectural decorative art in Central Asia.',
      descriptionRu:
      'Уникальный комплекс мавзолеев XIV-XV веков, название которого означает «Живой царь». Здесь находится святыня Кусама ибн Аббаса, двоюродного брата пророка Мухаммеда. Ансамбль состоит из более чем 20 зданий, расположенных вдоль узкой улицы, каждое из которых выделяется изысканной мозаикой и мистическими узорами. Благодаря гармонии синих, голубых и бирюзовых изразцов это место называют «голубым музеем». Шахи-Зинда — это не только исторический памятник, но и почитаемое место паломничества, представляющее собой вершину средневекового декоративного искусства и архитектуры.',
      latitude: 39.6631,
      longitude: 66.9877,
      image: 'https://www.youtube.com/watch?v=NObxATiD5RQ',
      category: 'Ziyoratgoh',
      rating: 4.9,
    ),

    Landmark(
      id: '5',
      nameUz: 'Ulug‘bek Rasadxonasi',
      nameEn: 'Ulugh Beg Observatory',
      nameRu: 'Обсерватория Улугбека',
      descriptionUz:
      '1420-yillarda buyuk astronom va davlat arbobi Mirzo Ulug‘bek tomonidan barpo etilgan ilmiy markaz. Bu yerda o‘rta asrlardagi eng aniq va mukammal yulduzlar jadvali — "Ziji Jadidi Ko‘ragoniy" tuzilgan bo‘lib, unda 1018 ta yulduzning koordinatalari ko‘rsatilgan. Rasadxonada o‘sha davr uchun misli ko‘rilmagan darajada katta bo‘lgan, radiusi 40 metrdan ortiq ulkan sekstant (kvadrant) asbobi o‘rnatilgan edi. Bugungi kunda ushbu ulkan asbobning yer ostidagi qismlari va uning qoldiqlari saqlanib qolgan. Bu joy Samarqandning jahon ilm-fani va astronomiya rivojiga qo‘shgan ulkan hissasining jonli isbotidir.',
      descriptionEn:
      'A world-renowned scientific center established in the 1420s by the great astronomer-king Ulugh Beg. It was here that one of the most accurate star catalogues of the Middle Ages, the "Zij-i Sultani," was compiled, detailing the coordinates of 1,018 stars. The observatory featured a massive sextant (quadrant) with a radius of over 40 meters, which was unprecedented for its time in terms of scale and precision. Today, the underground remains of this enormous instrument are preserved and open to visitors. This site stands as a testament to Samarkand’s immense contribution to the development of global science, mathematics, and astronomy.',
      descriptionRu:
      'Всемирно известный научный центр, основанный в 1420-х годах великим астрономом и государственным деятелем Мирзо Улугбеком. Именно здесь был составлен один из самых точных звездных каталогов средневековья — «Зидж-и Султани», содержащий координаты 1018 звезд. В обсерватории был установлен гигантский секстант (квадрант) радиусом более 40 метров, не имевший аналогов в то время по масштабу и точности. Сегодня сохранились и доступны для посещения подземные части этого огромного прибора. Это место является живым доказательством огромного вклада Самарканда в развитие мировой науки и астрономии.',
      latitude: 39.6748,
      longitude: 67.0063,
      image: 'https://www.youtube.com/watch?v=dQWx6faFUrI',
      category: 'Muzey',
      rating: 4.7,
    ),

    Landmark(
      id: '6',
      nameUz: 'Afrosiyob Muzeyi va Shaharchasi',
      nameEn: 'Afrosiyab Museum & Settlement',
      nameRu: 'Музей Афросиаб',
      descriptionUz:
      'Qadimgi Samarqandning poydevori hisoblangan Afrosiyob tepaliklari miloddan avvalgi VIII asrdan boshlab hayot mavjud bo‘lgan hududdir. Bu yerda olib borilgan arxeologik qazishmalar natijasida shaharning Islomgacha bo‘lgan boy tarixi ochib berilgan. Muzeyning eng qimmatli eksponati — VII asrga oid Sug‘d hukmdori saroyining devoriy suratlari bo‘lib, unda turli davlatlardan kelgan elchilar, ov sahnalari va marosimlar tasvirlangan. Shuningdek, muzeyda qadimiy kulolchilik namunalari, tangalar, qurol-yarog‘lar va uy-ro‘zg‘or buyumlari saqlanadi. Bu joy sayyohlarga Samarqandning uch ming yillik tarixini o‘z ko‘zlari bilan ko‘rish imkonini beradi.',
      descriptionEn:
      'The Afrosiyab hills represent the original site of ancient Samarkand, where human settlement dates back to the 8th century BC. Archaeological excavations here have revealed the city\'s rich pre-Islamic history and cultural evolution. The museum\'s most precious exhibit is the 7th-century Sogdian wall paintings from a royal palace, depicting foreign ambassadors, hunting scenes, and ritual ceremonies. In addition, the museum houses ancient pottery, coins, weapons, and household artifacts found during excavations. Visiting this site allows travelers to experience the three-thousand-year history of Samarkand and understand its role as a pivotal hub on the Great Silk Road.',
      descriptionRu:
      'Холмы Афросиаб являются местом основания древнего Самарканда, где жизнь зародилась еще в VIII веке до н.э. Археологические раскопки здесь раскрыли богатую доисламскую историю города и его культурную эволюцию. Самый ценный экспонат музея — настенные росписи согдийского дворца VII века, на которых изображены послы из разных стран, сцены охоты и ритуальные церемонии. Кроме того, в музее хранятся образцы древней керамики, монеты, оружие и предметы быта. Это место дает туристам уникальную возможность прикоснуться к трехтысячелетней истории Самарканда и его роли как ключевого узла Великого шелкового пути.',
      latitude: 39.669422,
      longitude: 66.993354,
      image: 'https://www.youtube.com/watch?v=WLgmk1cNWUw',
      category: 'Arxeologiya',
      rating: 4.6,
    ),

    Landmark(
      id: '7',
      nameUz: 'Xoja Daniyor Maqbarasi',
      nameEn: 'Tomb of Saint Daniel',
      nameRu: 'Мавзолей Ходжа Данияр',
      descriptionUz:
      'Uchta yirik din — islom, xristianlik va iudaizm vakillari tomonidan birdek hurmat qilinadigan dunyodagi kam sonli muqaddas joylardan biri. Afsonalarga ko‘ra, bu yerda payg‘ambar Doniyorning (Daniyel) xoki keltirib dafn etilgan. Maqbaraning o‘ziga xosligi shundaki, uning uzunligi 18 metrni tashkil etadi — rivoyatlarga ko‘ra, avliyoning jasadi yillar davomida o‘sib borgan. Maqbara Siyob arig‘i bo‘yida, sokin va go‘zal tabiat qo‘ynida joylashgan bo‘lib, uning yonidagi shifobaxsh buloq suvi va 500 yillik pista daraxti ham ziyoratchilarning diqqat markazida. Bu yer ma’naviy tinchlik va dinlararo totuvlik ramzi hisoblanadi.',
      descriptionEn:
      'One of the few holy sites in the world revered equally by followers of Islam, Christianity, and Judaism. According to legend, the remains of the Prophet Daniel (Daniyar) were brought here and buried. The unique feature of the mausoleum is its 18-meter length—legend says the saint’s body continues to grow over time. Located on the banks of the Siab river in a peaceful and scenic area, the site also features a healing spring and a 500-year-old pistachio tree that recently blossomed again. It is a place of spiritual tranquility and stands as a powerful symbol of interfaith harmony and respect across different religious traditions.',
      descriptionRu:
      'Одно из немногих святых мест в мире, одинаково почитаемых последователями ислама, христианства и иудаизма. Согласно преданиям, здесь покоится прах пророка Данияра (Даниила). Особенностью мавзолея является его необычная длина — 18 метров: по легенде, тело святого продолжает расти с годами. Мавзолей расположен на берегу реки Сиаб в тихом и живописном месте. Рядом находятся целебный источник и 500-летнее фисташковое дерево, которое чудесным образом зацвело несколько лет назад. Это место является символом духовного спокойствия и межрелигиозного согласия, привлекая паломников со всего мира.',
      latitude: 39.673448,
      longitude: 66.994593,
      image: 'https://www.youtube.com/watch?v=MmK477ptDq4',
      category: 'Ziyoratgoh',
      rating: 4.7,
    ),
  ];
}