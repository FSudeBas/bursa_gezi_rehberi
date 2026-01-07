class GezilecekYer {
  final String id;
  final String semt;
  final String ad;
  final String imageAsset;
  final String aciklama;
  final double? lat;
  final double? lng;

  const GezilecekYer({
    required this.id,
    required this.semt,
    required this.ad,
    required this.imageAsset,
    required this.aciklama,
    this.lat,
    this.lng,
  });
}

const List<GezilecekYer> gezilecekYerler = [
  // =========================
  // OSMANGAZİ
  // =========================
  GezilecekYer(
    id: 'osm_ulucami_ici',
    semt: 'Osmangazi',
    ad: 'Ulu Camii',
    imageAsset: 'assets/yerler/ulucami_ici.jpg',
    aciklama:
        'Bursa’nın en ikonik yapılarından. Geniş iç mekânı, hat sanatı ve manevi atmosferiyle '
        'rotaya “tarihi bir başlangıç” ekler.',
    lat: 40.1840,
    lng: 29.0617,
  ),
  GezilecekYer(
    id: 'osm_kozahan',
    semt: 'Osmangazi',
    ad: 'Koza Han',
    imageAsset: 'assets/yerler/kozahan.jpg',
    aciklama:
        'Tarihi hanlar bölgesinin kalbi. Avluda kahve molası + ipek ürünleriyle kısa bir alışveriş '
        'durağı yapmak için harika.',
    lat: 40.1846,
    lng: 29.0635,
  ),
  GezilecekYer(
    id: 'osm_tophane',
    semt: 'Osmangazi',
    ad: 'Tophane Saat Kulesi',
    imageAsset: 'assets/yerler/tophane.jpg',
    aciklama:
        'Manzara izlemek ve fotoğraf çekmek için efsane bir nokta. Özellikle gün batımında '
        'Bursa panoraması çok güzel görünür.',
    lat: 40.1876,
    lng: 29.0575,
  ),
  GezilecekYer(
    id: 'osm_inkaya_cinar',
    semt: 'Osmangazi',
    ad: 'İnkaya Çınarı',
    imageAsset: 'assets/yerler/inkaya_cinar.jpg',
    aciklama:
        'Kısa bir nefes alma durağı. Doğa + serin hava isteyenler için rotayı yumuşatan bir seçenek.',
    lat: 40.1825,
    lng: 29.0166,
  ),
  GezilecekYer(
    id: 'osm_turbe',
    semt: 'Osmangazi',
    ad: 'Osmangazi Türbesi',
    imageAsset: 'assets/yerler/turbe.jpg',
    aciklama:
        'Tarihi doku ve sakin bir atmosfer. Sessiz bir ziyaretle rotaya “kültürel ara” ekleyebilirsin.',
    lat: 40.1868,
    lng: 29.0573,
  ),

  // =========================
  // NİLÜFER
  // =========================
  GezilecekYer(
    id: 'nil_nilufer_park',
    semt: 'Nilüfer',
    ad: 'Nilüfer Park',
    imageAsset: 'assets/yerler/nilufer_park.jpg',
    aciklama:
        'Yürüyüş ve dinlenme için ferah bir alan. Özellikle gün içinde kısa mola vermek için ideal.',
    lat: 40.2151,
    lng: 28.9900,
  ),
  GezilecekYer(
    id: 'nil_aglayan_cinar',
    semt: 'Nilüfer',
    ad: 'Ağlayan Çınar',
    imageAsset: 'assets/yerler/aglayan_cinar.jpg',
    aciklama:
        'Fotoğraf çekmeyi sevenlere güzel bir durak. Rotaya “doğa + sakinlik” hissi katıyor.',
    lat: 40.1674,
    lng: 28.6807,
  ),
  GezilecekYer(
    id: 'nil_golyazi',
    semt: 'Nilüfer',
    ad: 'Gölyazı',
    imageAsset: 'assets/yerler/golyazi.jpg',
    aciklama:
        'Göl manzarası, yürüyüş ve gün batımı için çok keyifli. “Romantik / sakin rota” isteyenlere tam uyar.',
    lat: 40.1676,
    lng: 28.6783,
  ),
  GezilecekYer(
    id: 'nil_hudavendigar',
    semt: 'Nilüfer',
    ad: 'Hüdavendigar Parkı',
    imageAsset: 'assets/yerler/hudavendigar.jpg',
    aciklama:
        'Şehir içinde rahat bir nefes. Piknik, yürüyüş ve fotoğraf için güçlü bir seçenek.',
    lat: 40.2020,
    lng: 29.0014,
  ),
  GezilecekYer(
    id: 'nil_aktopraklik',
    semt: 'Nilüfer',
    ad: 'Aktopraklık Açık Hava Müzesi',
    imageAsset: 'assets/yerler/aktopraklik.jpg',
    aciklama:
        'Tarih meraklıları için çok iyi bir durak. Açık hava konseptiyle gezmesi keyifli ve öğretici.',
    lat: 40.1730,
    lng: 28.7724,
  ),

  // =========================
  // YILDIRIM
  // =========================
  GezilecekYer(
    id: 'yil_irgandi_kopru',
    semt: 'Yıldırım',
    ad: 'Irgandı Köprüsü',
    imageAsset: 'assets/yerler/irgandi_kopru.jpg',
    aciklama:
        'Tarihi köprü atmosferi ve çevresiyle güzel bir fotoğraf noktası. Kısa ama etkili bir durak.',
    lat: 40.1822,
    lng: 29.0708,
  ),
  GezilecekYer(
    id: 'yil_emirsultan',
    semt: 'Yıldırım',
    ad: 'Emir Sultan Camii',
    imageAsset: 'assets/yerler/emirsultan.jpg',
    aciklama:
        'Manevi atmosferi ve çevresindeki tarihi doku ile çok özel. Sessiz bir ziyaret isteyenler için ideal.',
    lat: 40.1818,
    lng: 29.0809,
  ),
  GezilecekYer(
    id: 'yil_yesil_turbe',
    semt: 'Yıldırım',
    ad: 'Yeşil Türbe',
    imageAsset: 'assets/yerler/yesil_turbe.jpg',
    aciklama:
        'Bursa’nın sembollerinden. Mimari detayları ve çevresiyle “klasik Bursa rotası”nın olmazsa olmazı.',
    lat: 40.1815,
    lng: 29.0748,
  ),
  GezilecekYer(
    id: 'yil_cumalikizik',
    semt: 'Yıldırım',
    ad: 'Cumalıkızık',
    imageAsset: 'assets/yerler/cumalikizik.jpg',
    aciklama:
        'Tarihi sokaklar, renkli evler ve köy kahvaltısı. “Nostaljik” bir deneyim arıyorsan süper.',
    lat: 40.1794,
    lng: 29.1698,
  ),
  GezilecekYer(
    id: 'yil_tofas_muze',
    semt: 'Yıldırım',
    ad: 'Tofaş Müzesi',
    imageAsset: 'assets/yerler/tofas_muze.jpg',
    aciklama:
        'Araçlar ve tarih temalı keyifli bir müze durağı. Ailece gezmek için de çok uygun.',
    lat: 40.1767,
    lng: 29.0710,
  ),

  // =========================
  // GEMLİK
  // =========================
  GezilecekYer(
    id: 'gem_gemlik_sahil',
    semt: 'Gemlik',
    ad: 'Gemlik Sahil',
    imageAsset: 'assets/yerler/gemlik_sahil.jpg',
    aciklama:
        'Deniz havası almak, yürüyüş yapmak ve gün batımını izlemek için güzel bir sahil rotası.',
    lat: 40.43186303526092,
    lng: 29.153280096431505,
  ),
  GezilecekYer(
    id: 'gem_kucukkumla',
    semt: 'Gemlik',
    ad: 'Küçükkumla',
    imageAsset: 'assets/yerler/kucukkumla.jpg',
    aciklama:
        'Yaz havası ve sahil keyfi. Daha rahat, “kaçamak” bir durak arayanlara iyi gider.',
    lat: 40.47519902807239,
    lng: 29.0919979785747,
  ),
  GezilecekYer(
    id: 'gem_bolge_parki',
    semt: 'Gemlik',
    ad: 'Bölge Parkı',
    imageAsset: 'assets/yerler/bolge_parki.jpg',
    aciklama:
        'Dinlenme ve kısa yürüyüş için ideal. Rotaya “ara mola” eklemek için pratik bir seçenek.',
    lat: 40.43186153580864,
    lng: 29.170823754103225,
  ),

  // =========================
  // MUDANYA
  // =========================
  GezilecekYer(
    id: 'mud_mudanya_sahil',
    semt: 'Mudanya',
    ad: 'Mudanya Sahil',
    imageAsset: 'assets/yerler/mudanya_sahil.jpg',
    aciklama:
        'Sahil yürüyüşü ve deniz havası için birebir. Özellikle akşam saatlerinde çok keyifli.',
    lat: 40.3829,
    lng: 28.8709,
  ),
  GezilecekYer(
    id: 'mud_mutareke_evi',
    semt: 'Mudanya',
    ad: 'Mütareke Evi',
    imageAsset: 'assets/yerler/mutareke_evi.jpg',
    aciklama:
        'Tarihi ve anlamı güçlü bir durak. Kısa sürede gezilir ama rotaya “tarih” katmanı ekler.',
    lat: 40.3799,
    lng: 28.8817,
  ),
  GezilecekYer(
    id: 'mud_guzelyali',
    semt: 'Mudanya',
    ad: 'Güzelyalı',
    imageAsset: 'assets/yerler/guzelyali.jpg',
    aciklama:
        'Sahil hattı ve kafeleriyle daha sosyal bir durak. Dinlenme + fotoğraf için uygun.',
    lat: 40.35705494668868,
    lng: 40.35705494668868,
  ),
  GezilecekYer(
    id: 'mud_kilise',
    semt: 'Mudanya',
    ad: 'Hagioi Apostoloi Kilisesi',
    imageAsset: 'assets/yerler/kilise.jpg',
    aciklama:
        'Tarihi dokuyu görmek isteyenlere güzel bir seçenek. Farklı bir mimari atmosfer sunar.',
    lat: 40.3315,
    lng: 28.9151,
  ),
  GezilecekYer(
    id: 'mud_tirilye',
    semt: 'Mudanya',
    ad: 'Tirilye',
    imageAsset: 'assets/yerler/tirilye.jpg',
    aciklama:
        'Taş sokaklar ve sahil kasabası havası. “Gez-çek-ye” modunda çok keyifli bir rota parçası.',
    lat: 40.3940,
    lng: 28.7960,
  ),

  // =========================
  // İNEGÖL
  // =========================
  GezilecekYer(
    id: 'ine_inegol_kofte',
    semt: 'İnegöl',
    ad: 'İnegöl Köfte',
    imageAsset: 'assets/yerler/inegol_kofte.jpg',
    aciklama:
        'Rotaya lezzet molası eklemek için klasik bir durak. Kısa mola + enerji tazeleme.',
    lat: 40.0806,
    lng: 29.5083,
  ),
  GezilecekYer(
    id: 'ine_ishakpasa',
    semt: 'İnegöl',
    ad: 'İshakpaşa Camii',
    imageAsset: 'assets/yerler/ishakpasa.jpg',
    aciklama:
        'Tarihi doku görmek isteyenler için güzel bir seçenek. Sessiz ve etkileyici bir atmosferi var.',
    lat: 40.0786,
    lng: 29.5123,
  ),
  GezilecekYer(
    id: 'ine_oylat',
    semt: 'İnegöl',
    ad: 'Oylat Mağarası',
    imageAsset: 'assets/yerler/oylat.jpg',
    aciklama:
        'Doğa, serin hava ve kısa kaçamak için ideal. Rotayı “doğada toparlama” ile bitirmek isteyenlere iyi gider.',
    lat: 39.9438,
    lng: 29.5913,
  ),

  // =========================
  // KARACABEY
  // =========================
  GezilecekYer(
    id: 'kar_uluabat',
    semt: 'Karacabey',
    ad: 'Uluabat Gölü',
    imageAsset: 'assets/yerler/uluabat.jpg',
    aciklama:
        'Manzara ve sakinlik isteyenler için güzel bir durak. Fotoğraf çekmek için de çok uygun.',
    lat: 40.1410,
    lng: 28.6429,
  ),
  GezilecekYer(
    id: 'kar_kuscenneti',
    semt: 'Karacabey',
    ad: 'Kuş Cenneti',
    imageAsset: 'assets/yerler/kuscenneti.jpg',
    aciklama:
        'Doğa severlere birebir. Kuş gözlemi ve yürüyüş için rota içinde çok keyifli bir seçenek.',
    lat: 40.2189,
    lng: 28.4579,
  ),
  GezilecekYer(
    id: 'kar_longoz',
    semt: 'Karacabey',
    ad: 'Longoz Ormanları',
    imageAsset: 'assets/yerler/longoz_orman.jpg',
    aciklama:
        'Yeşilin içinde yürüyüş ve doğa havası. Şehir kalabalığından uzaklaşmak için harika.',
    lat: 40.3864,
    lng: 28.4246,
  ),
  GezilecekYer(
    id: 'kar_kocacay',
    semt: 'Karacabey',
    ad: 'Kocacay Deltası',
    imageAsset: 'assets/yerler/kocacay.jpg',
    aciklama:
        'Doğa rotasını güçlendiren bir durak. Daha sakin, keşif tadında bir yürüyüş isteyenlere uygun.',
    lat: 40.3838,
    lng: 28.4962,
  ),

  // =========================
  // MUSTAFAKEMALPAŞA
  // =========================
  GezilecekYer(
    id: 'mks_selale',
    semt: 'Mustafakemalpaşa',
    ad: 'Suuçtu Şelalesi',
    imageAsset: 'assets/yerler/selale.jpg',
    aciklama:
        'Serin hava ve doğa manzarası. Özellikle yazın “oh be” dedirten bir rota sonu olur.',
    lat: 39.9018,
    lng: 28.3854,
  ),
  GezilecekYer(
    id: 'mks_lalasahin',
    semt: 'Mustafakemalpaşa',
    ad: 'Lala Şahin Paşa Türbesi',
    imageAsset: 'assets/yerler/lalasahin.jpg',
    aciklama:
        'Tarihi ve kültürel bir durak. Rotaya kısa ama anlamlı bir ziyaret eklemek için ideal.',
    lat: 40.0341,
    lng: 28.4123,
  ),
];
