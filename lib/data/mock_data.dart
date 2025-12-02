
class Place {
  final String name;
  final String province;
  final String description;
  final String imageUrl;

  Place({
    required this.name,
    required this.province,
    required this.description,
    required this.imageUrl,
  });


  Map<String, dynamic> toMap(int userId) {
    return {
      'userId': userId,
      'name': name,
      'province': province,
      'description': description,
      'imageUrl': imageUrl,
    };
  }
}

class MockDataService {
  

  static List<Place> getPopularPlaces() {
    return [
      Place(
        name: "Candi Borobudur",
        province: "Jawa Tengah",
        description: "Candi Borobudur adalah sebuah candi Buddha Mahayana yang terletak di Magelang, Jawa Tengah, Indonesia. Candi ini merupakan salah satu monumen Buddha terbesar di dunia.",

        imageUrl: "https://i0.wp.com/wisatavwborobudur.com/wp-content/uploads/2021/12/wisata-borobudur.jpg?resize=570%2C320&ssl=1",
      ),
      Place(
        name: "Raja Ampat",
        province: "Papua Barat Daya",
        description: "Kepulauan Raja Ampat adalah gugusan kepulauan yang berlokasi di barat bagian Semenanjung Kepala Burung (Vogelkop) Pulau Papua. Gugusan ini merupakan tujuan penyelam yang terkenal.",

        imageUrl: "https://images.unsplash.com/photo-1516690561799-46d8f74f9abf?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%D%D&auto=format&fit=crop&q=80&w=1170",
      ),
      Place(
        name: "Gunung Bromo",
        province: "Jawa Timur",
        description: "Gunung Bromo adalah sebuah gunung berapi aktif di Jawa Timur, Indonesia. Gunung ini memiliki ketinggian 2.329 meter di atas permukaan laut dan merupakan bagian dari Taman Nasional Bromo Tengger Semeru.",

        imageUrl: "https://images.unsplash.com/photo-1602154663343-89fe0bf541ab?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%D&auto=format&fit=crop&q=80&w=1331",
      ),
      Place(
        name: "Danau Toba",
        province: "Sumatera Utara",
        description: "Danau Toba adalah danau alami besar di Indonesia yang berada di kaldera gunung supervulkan. Danau ini memiliki panjang 100 kilometer, lebar 30 kilometer, dan kedalaman 505 meter.",

        imageUrl: "https://images.unsplash.com/photo-1440558929809-1412944a6225?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%D&auto=format&fit=crop&q=80&w=1329",
      ),
      Place(
        name: "Pulau Komodo",
        province: "Nusa Tenggara Timur",
        description: "Pulau Komodo adalah sebuah pulau yang terletak di Kepulauan Nusa Tenggara. Pulau Komodo dikenal sebagai habitat asli hewan komodo, kadal terbesar di dunia.",

        imageUrl: "https://plus.unsplash.com/premium_photo-1661876927993-bedb3ab87208?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%D&auto=format&fit=crop&q=80&w=1255",
      ),
    ];
  }

  static List<String> getProvinces() {
    return [
      "Aceh",
      "Bali",
      "Banten",
      "Bengkulu",
      "DI Yogyakarta",
      "DKI Jakarta",
      "Gorontalo",
      "Jambi",
      "Jawa Barat",
      "Jawa Tengah",
      "Jawa Timur",
      "Kalimantan Barat",
      "Kalimantan Selatan",
      "Kalimantan Tengah",
      "Kalimantan Timur",
      "Kalimantan Utara",
      "Kepulauan Bangka Belitung",
      "Kepulauan Riau",
      "Lampung",
      "Maluku",
      "Maluku Utara",
      "Nusa Tenggara Barat",
      "Nusa Tenggara Timur",
      "Papua",
      "Papua Barat",
      "Papua Barat Daya",
      "Papua Pegunungan",
      "Papua Selatan",
      "Papua Tengah",
      "Riau",
      "Sulawesi Barat",
      "Sulawesi Selatan",
      "Sulawesi Tengah",
      "Sulawesi Tenggara",
      "Sulawesi Utara",
      "Sumatera Barat",
      "Sumatera Selatan",
      "Sumatera Utara"
    ];
  }


  static List<Place> getPlacesByProvince(String province) {
    

    const String placeholderUrl = "https://via.placeholder.com/400x300.png?text=Ganti+Gambar";

    // 1: Aceh
    if (province == "Aceh") {
      return [
        Place(
          name: "Masjid Raya Baiturrahman",
          province: "Aceh",
          description: "Sebuah masjid bersejarah dan ikon di Banda Aceh yang selamat dari tsunami 2004, dikenal dengan arsitektur yang megah.",
          imageUrl: "https://images.unsplash.com/photo-1600949248929-ddf3a9bc0d73?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1228"
        ),
        Place(
          name: "Pulau Weh (Sabang)",
          province: "Aceh",
          description: "Terkenal sebagai titik nol kilometer Indonesia, menawarkan keindahan bawah laut yang luar biasa untuk diving dan snorkeling.",
          imageUrl: "https://images.unsplash.com/photo-1705764414849-674202dd2c79?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1073"
        ),
        Place(
          name: "Museum Tsunami Aceh",
          province: "Aceh",
          description: "Monumen dan museum yang dirancang oleh Ridwan Kamil untuk mengenang korban dan bencana tsunami Samudra Hindia 2004.",
          imageUrl: "https://plus.unsplash.com/premium_photo-1677696967480-38f5b7d32959?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8TXVzZXVtJTIwVHN1bmFtaSUyMEFjZWh8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=600"
        ),
      ];
    }

    // 2: Bali
    if (province == "Bali") {
      return [
        Place(
          name: "Pantai Kuta",
          province: "Bali", 
          description: "Pantai Kuta adalah sebuah tempat pariwisata yang terletak di kecamatan Kuta, sebelah selatan Kota Denpasar, Bali, Indonesia.",
          imageUrl: "https://images.unsplash.com/photo-1666873536534-7b1a5a333d24?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%D&auto=format&fit=crop&q=80&w=1210"
        ),
        Place(
          name: "Ubud",
          province: "Bali", 
          description: "Ubud adalah sebuah kota di pulau Bali di Indonesia, yang terletak di antara sawah dan jurang curam di kaki bukit kabupaten Gianyar.",
          imageUrl: "https://images.unsplash.com/photo-1628697723581-fd4ec5c38ab0?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%D&auto=format&fit=crop&q=80&w=1170"
        ),
        Place(
          name: "Pantai Pandawa",
          province: "Bali", 
          description: "Pantai Pandawa adalah sebuah tempat pariwisata yang terletak di Bali, Indonesia. Daerah ini merupakan sebuah tujuan wisata turis mancanegara.",
          imageUrl: "https://media.istockphoto.com/id/1185852882/id/foto/road-to-the-beach-pandawa-nusa-dua-bali-indonesia.webp?a=1&b=1&s=612x612&w=0&k=20&c=wUAnSB9T5hPJYUcOB2AOmAO-IflAa90evw7hR_GMSVc="
        ),
      ];
    }

    // 3: Banten
    if (province == "Banten") {
      return [
        Place(
          name: "Taman Nasional Ujung Kulon",
          province: "Banten",
          description: "Situs Warisan Dunia UNESCO, rumah bagi badak Jawa yang terancam punah dan menawarkan keindahan alam liar.",
          imageUrl: "https://plus.unsplash.com/premium_photo-1749741838269-a9be18d19247?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8VGFtYW4lMjBOYXNpb25hbCUyMFVqdW5nJTIwS3Vsb258ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=600"
        ),
        Place(
          name: "Pantai Sawarna",
          province: "Banten",
          description: "Desa wisata yang terkenal dengan rangkaian pantai indah, formasi batuan karang (Tanjung Layar), dan gua-gua.",
          imageUrl: "https://images.unsplash.com/photo-1696175314083-ee3bd99da220?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1229"
        ),
        Place(
          name: "Pulau Sangiang",
          province: "Banten",
          description: "Sebuah pulau taman wisata alam di Selat Sunda, menawarkan pantai pasir putih dan spot snorkeling yang menarik.",
          imageUrl: "https://images.unsplash.com/photo-1635067463955-c55b153fe40f?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1170"
        ),
      ];
    }

    // 4: Bengkulu
    if (province == "Bengkulu") {
      return [
        Place(
          name: "Benteng Marlborough",
          province: "Bengkulu",
          description: "Benteng peninggalan Inggris terbesar di Asia Tenggara, menawarkan wisata sejarah dengan pemandangan laut yang indah.",
          imageUrl: "https://media.istockphoto.com/id/2210083500/id/foto/bengkulu-20-maret-2024-menjelajahi-landmark-bersejarah-benteng-marlborough-bengkulu-indonesia.webp?a=1&b=1&s=612x612&w=0&k=20&c=Dzp83q66RUWtjhoPhNw4kS_JfUCIUowm76ujKs52Qm0="
        ),
        Place(
          name: "Rumah Pengasingan Bung Karno",
          province: "Bengkulu",
          description: "Tempat kediaman Soekarno selama masa pengasingannya di Bengkulu (1938-1942), kini menjadi museum sejarah.",
          imageUrl: "https://media.istockphoto.com/id/918675196/id/foto/rumah-kolonial-eropa-di-kolombo-ceylon-inggris-era-inggris.webp?a=1&b=1&s=612x612&w=0&k=20&c=AQ1_v3b4cxisATXvKgWgPLd5D4oUdnNa8Ovszrx03Tw="
        ),
        Place(
          name: "Pantai Panjang",
          province: "Bengkulu",
          description: "Garis pantai yang sangat panjang di kota Bengkulu, populer untuk bersantai, berolahraga, dan menikmati matahari terbenam.",
          imageUrl: "https://media.istockphoto.com/id/1441805964/id/foto/sunset-on-bengkulu-panjang-beach.webp?a=1&b=1&s=612x612&w=0&k=20&c=_0_50A4PUgGCFxVBTRCCjI00ab5IDW9GkHBz0y3FtBY="
        ),
      ];
    }

    // 5: DI Yogyakarta
    if (province == "DI Yogyakarta") {
      return [
        Place(
          name: "Candi Prambanan",
          province: "DI Yogyakarta",
          description: "Kompleks candi Hindu terbesar di Indonesia yang didedikasikan untuk Trimurti, sebuah mahakarya arsitektur klasik.",
          imageUrl: "https://images.unsplash.com/photo-1578469550956-0e16b69c6a3d?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=1106"
        ),
        Place(
          name: "Jalan Malioboro",
          province: "DI Yogyakarta",
          description: "Jantung kota Yogyakarta, pusat perbelanjaan, kuliner, dan kehidupan malam yang ikonik, penuh dengan seni jalanan.",
          imageUrl: "https://images.unsplash.com/photo-1707378174175-82ebe2ee16fd?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=735"
        ),
        Place(
          name: "Keraton Yogyakarta",
          province: "DI Yogyakarta",
          description: "Istana resmi Kesultanan Ngayogyakarta Hadiningrat, pusat budaya Jawa yang masih hidup dengan arsitektur yang agung.",
          imageUrl: "https://media.istockphoto.com/id/1066128592/id/foto/kraton-yogyakarta.webp?a=1&b=1&s=612x612&w=0&k=20&c=-aSAiMAUQ6igEthT9VEpQIvhuihAjI2-mVFH8Z4Ttu0="
        ),
      ];
    }

    // 6: DKI Jakarta
    if (province == "DKI Jakarta") {
      return [
        Place(
          name: "Monumen Nasional (Monas)",
          province: "DKI Jakarta",
          description: "Monumen peringatan setinggi 132 meter di tengah Lapangan Merdeka, simbol perjuangan kemerdekaan Indonesia.",
          imageUrl: "https://images.unsplash.com/photo-1590930754517-64d5fffa06ac?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bW9uYXN8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=600"
        ),
        Place(
          name: "Taman Mini Indonesia Indah (TMII)",
          province: "DKI Jakarta",
          description: "Kawasan taman wisata bertema budaya Indonesia, menampilkan anjungan daerah, museum, dan miniatur kepulauan.",
          imageUrl: "https://plus.unsplash.com/premium_photo-1661963646506-e822afdd50cb?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dGFtYW4lMjBtaW5pJTIwaW5kb25lc2lhJTIwaW5kYWh8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=600"
        ),
        Place(
          name: "Kota Tua Jakarta",
          province: "DKI Jakarta",
          description: "Area bersejarah peninggalan kolonial Belanda (Oud Batavia) dengan Museum Fatahillah sebagai pusatnya.",
          imageUrl: "https://media.istockphoto.com/id/2187993560/id/foto/bangunan-arsitektur-kolonial-di-kali-besar-jakarta-indonesia.webp?a=1&b=1&s=612x612&w=0&k=20&c=1cVLI9n3TrIQAnGmodtbpdn5lxrpCKDG2hgqpjirneA="
        ),
      ];
    }

    // 7: Gorontalo
    if (province == "Gorontalo") {
      return [
        Place(
          name: "Pulo Cinta Eco Resort",
          province: "Gorontalo",
          description: "Resor eksotis di atas air yang berbentuk hati, terletak di Teluk Tomini, sering disebut 'Maladewa-nya Gorontalo'.",
          imageUrl: "https://asset.kompas.com/crops/plwH0vrT5Fg985bSGJ9zzwCI8Go=/18x53:1000x708/750x500/data/photo/2022/03/23/623a96344bce9.jpg"
        ),
        Place(
          name: "Pantai Botubarani (Hiu Paus)",
          province: "Gorontalo",
          description: "Destinasi unik di mana wisatawan dapat berinteraksi dan berenang bersama hiu paus yang jinak di perairan dangkal.",
          imageUrl: "https://img.antaranews.com/cache/1200x800/2023/08/29/Whale-Shark.jpg.webp"
        ),
        Place(
          name: "Taman Laut Olele",
          province: "Gorontalo",
          description: "Surga bawah laut yang terkenal dengan terumbu karang 'Salvador Dali' yang unik dan keanekaragaman hayati lautnya.",
          imageUrl: "https://asset.kompas.com/crops/XOpjDsuuN4kjdGtCVY-zzRUkrvE=/0x0:5472x3648/750x500/data/photo/2019/10/27/5db544ae085e7.jpg"
        ),
      ];
    }

    // 8: Jambi
    if (province == "Jambi") {
      return [
        Place(
          name: "Gunung Kerinci",
          province: "Jambi",
          description: "Gunung berapi tertinggi di Indonesia dan puncak tertinggi di Sumatera, bagian dari Taman Nasional Kerinci Seblat.",
          imageUrl: "https://media.istockphoto.com/id/1289916671/id/foto/piramida-berbentuk-gunung-berapi-kerinci-terlihat-dari-kebun-di-dekatnya-pada-hari-langit-biru.jpg?s=2048x2048&w=is&k=20&c=1gCfg7YKN9yqToS9bcTgrFIgrADSqLAFz2cUbpUzthI="
        ),
        Place(
          name: "Danau Kaco",
          province: "Jambi",
          description: "Danau tersembunyi di kawasan Taman Nasional Kerinci Seblat yang airnya berwarna biru jernih dan dapat memancarkan cahaya.",
          imageUrl: "https://zjglidcehtsqqqhbdxyp.supabase.co/storage/v1/object/public/atourin/images/destination/kerinci/danau-kaco-profile1640675887.png?x-image-process=image/resize,p_100,limit_1/imageslim"
        ),
        Place(
          name: "Geopark Merangin",
          province: "Jambi",
          description: "Situs geologi yang memiliki fosil-fosil flora (Araucarioxylon) berusia ratusan juta tahun di sepanjang sungai.",
          imageUrl: "https://awsimages.detik.net.id/community/media/visual/2022/02/21/geopark-merangin-diproyeksikan-jadi-destinasi-wisata-kelas-dunia_169.png?w=700&q=90"
        ),
      ];
    }

    // 9: Jawa Barat
    if (province == "Jawa Barat") {
      return [
        Place(
          name: "Kawah Putih",
          province: "Jawa Barat",
          description: "Danau kawah vulkanik di selatan Bandung dengan pemandangan yang sureal, air berwarna putih kehijauan, dan pasir putih.",
          imageUrl: "https://awsimages.detik.net.id/community/media/visual/2022/05/03/kawasan-wisata-kawah-putih-1_169.jpeg?w=700&q=90"
        ),
        Place(
          name: "Green Canyon (Cukang Taneuh)",
          province: "Jawa Barat",
          description: "Ngarai di Pangandaran dengan sungai berwarna hijau toska, diapit tebing-tebing batu, populer untuk body rafting.",
          imageUrl: "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/02/65/e4/0a/filename-green-canyon.jpg?w=700&h=400&s=1"
        ),
        Place(
          name: "Tangkuban Perahu",
          province: "Jawa Barat",
          description: "Gunung berapi aktif di utara Lembang dengan kawah yang bisa dilihat dari jarak dekat, terkenal dengan legenda Sangkuriang.",
          imageUrl: "https://rainbowrentcar.com/wp-content/uploads/2023/06/Melihat-Keajaiban-Alam-Tangkuban-Perahu-Landmark-Bersejarah-di-Bandung-jpg.webp"
        ),
      ];
    }

    // 10: Jawa Tengah
    if (province == "Jawa Tengah") {
      return [
        Place(
          name: "Candi Borobudur", 
          province: "Jawa Tengah", 
          description: "Candi Borobudur adalah sebuah candi Buddha Mahayana yang terletak di Magelang, Jawa Tengah, Indonesia. Candi ini merupakan salah satu monumen Buddha terbesar di dunia.",
          imageUrl: "https://wisatavwborobudur.com/wp-content/uploads/2021/12/wisata-borobudur.jpg"
        ),
        Place(
          name: "Dataran Tinggi Dieng", 
          province: "Jawa Tengah", 
          description: "Dataran Tinggi Dieng adalah kawasan vulkanik aktif di Jawa Tengah, yang masuk wilayah Kabupaten Banjarnegara dan Kabupaten Wonosobo. Letaknya berada di sebelah barat kompleks Gunung Sindoro dan Gunung Sumbing.",
          imageUrl: "https://cdn.digitaldesa.com/uploads/profil/33.01.11.2008/berita/941104f5e82fb3a9a034667329273b6f.jpg"
        ),
         Place(
          name: "Kota Lama Semarang",
          province: "Jawa Tengah",
          description: "Kawasan bersejarah di Semarang dengan arsitektur kolonial Belanda yang terawat baik, sering dijuluki 'Little Netherlands'.",
          imageUrl: "https://awsimages.detik.net.id/community/media/visual/2023/11/30/kota-lama-semarang_169.jpeg?w=1200"
        ),
      ];
    }

    // 11: Jawa Timur
    if (province == "Jawa Timur") {
      return [
        Place(
          name: "Gunung Bromo",
          province: "Jawa Timur",
          description: "Gunung berapi aktif di Taman Nasional Bromo Tengger Semeru, terkenal dengan lautan pasir dan pemandangan matahari terbit.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5CEHShXQ4bNjAN_6aEE5y9a_wGCOp6gYRYQ&s"
        ),
        Place(
          name: "Kawah Ijen",
          province: "Jawa Timur",
          description: "Kawah vulkanik di Banyuwangi yang terkenal dengan fenomena 'api biru' (blue fire) dan danau kawah asam yang indah.",
          imageUrl: "https://static.promediateknologi.id/crop/0x0:0x0/750x500/webp/photo/p1/260/2023/10/18/kawah-ijen-1694471239.png"
        ),
        Place(
          name: "Tumpak Sewu",
          province: "Jawa Timur",
          description: "Air terjun menakjubkan di Lumajang yang sering disebut 'Niagara-nya Indonesia' karena formasi airnya yang melebar seperti tirai.",
          imageUrl: "https://awsimages.detik.net.id/community/media/visual/2024/09/22/digitalisasi-informasi-wisata-di-lumajang-2_169.jpeg?w=1200"
        ),
      ];
    }

    // 12: Kalimantan Barat
    if (province == "Kalimantan Barat") {
      return [
        Place(
          name: "Tugu Khatulistiwa",
          province: "Kalimantan Barat",
          description: "Monumen di Pontianak yang menandai titik persis garis ekuator (khatulistiwa), tempat terjadinya kulminasi matahari.",
          imageUrl: "https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/146/2024/10/02/2-691428599.jpg"
        ),
        Place(
          name: "Danau Biru Singkawang",
          province: "Kalimantan Barat",
          description: "Bekas galian tambang yang kini menjadi danau dengan air berwarna biru toska yang sangat indah, spot foto populer.",
          imageUrl: "https://www.suarakalbar.co.id/wp-content/uploads/2023/12/IMG_20231214_001058.jpg"
        ),
        Place(
          name: "Taman Alun-Alun Kapuas",
          province: "Kalimantan Barat",
          description: "Taman kota di tepi Sungai Kapuas, Pontianak. Tempat populer untuk bersantai sore hari dan menikmati kuliner.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0d11BoXerFZx3KsmAuTp6gRBrmHCTCbRXGA&s"
        ),
      ];
    }

    // 13: Kalimantan Selatan
    if (province == "Kalimantan Selatan") {
      return [
        Place(
          name: "Pasar Terapung Lok Baintan",
          province: "Kalimantan Selatan",
          description: "Pasar tradisional di atas sungai di Banjar, di mana pedagang dan pembeli bertransaksi menggunakan perahu (jukung).",
          imageUrl: "https://si-praswita.banjarkab.go.id/assets/img/destinasi/Pasar_Terapung_Lokbaintan-gbr0.jpg"
        ),
        Place(
          name: "Loksado (Bamboo Rafting)",
          province: "Kalimantan Selatan",
          description: "Kawasan di Hulu Sungai Selatan yang terkenal dengan petualangan arung jeram menggunakan rakit bambu tradisional.",
          imageUrl: "https://cdn.antaranews.com/cache/1200x800/2022/03/20/IMG_20220320_010756.jpg"
        ),
        Place(
          name: "Bukit Matang Kaladan (Bukit Rimpi)",
          province: "Kalimantan Selatan",
          description: "Bukit di Pelaihari yang menawarkan pemandangan padang savana hijau dan danau, sering dijuluki 'Bukit Teletubbies'.",
          imageUrl: "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/14/78/67/03/img-20170909-wa0017-largejpg.jpg?w=900&h=500&s=1"
        ),
      ];
    }

    // 14: Kalimantan Tengah
    if (province == "Kalimantan Tengah") {
      return [
        Place(
          name: "Taman Nasional Tanjung Puting",
          province: "Kalimantan Tengah",
          description: "Pusat konservasi orangutan terkenal di dunia, menawarkan wisata susur sungai dengan klotok untuk melihat satwa liar.",
          imageUrl: "https://www.tournesia.com/blog/wp-content/uploads/2025/08/Taman-Nasional-Tanjung-Puting.jpg"
        ),
        Place(
          name: "Taman Nasional Sebangau",
          province: "Kalimantan Tengah",
          description: "Kawasan hutan rawa gambut yang penting bagi konservasi orangutan dan ekosistem unik Kalimantan.",
          imageUrl: "https://berwisata.kalteng.go.id/wp-content/uploads/2023/09/Taman-Nasional-Punggualas_Katingan.jpeg.webp"
        ),
        Place(
          name: "Danau Tahai",
          province: "Kalimantan Tengah",
          description: "Danau di Palangka Raya yang unik dengan air berwarna merah, dikelilingi rumah-rumah apung dan jembatan kayu.",
          imageUrl: "https://upload.wikimedia.org/wikipedia/commons/e/e1/Tahai.jpg"
        ),
      ];
    }

    // 15: Kalimantan Timur
    if (province == "Kalimantan Timur") {
      return [
        Place(
          name: "Pulau Derawan",
          province: "Kalimantan Timur",
          description: "Bagian dari Kepulauan Derawan, terkenal dengan pantai pasir putih, penyu-penyu, dan keindahan bawah lautnya.",
          imageUrl:"https://asset.kompas.com/crops/0WnXv37xRTpB4HOAIDaQE5wTcHY=/0x0:1280x853/1200x800/data/photo/2024/07/05/6687c5da90a75.jpeg"
        ),
        Place(
          name: "Pulau Kakaban",
          province: "Kalimantan Timur",
          description: "Pulau unik yang memiliki danau air payau di tengahnya, tempat wisatawan bisa berenang dengan ubur-ubur tanpa sengat.",
          imageUrl: "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhUlfbuDuon5sJG3u3An1pm0YbIz4Lx0KEW167EczWKxg7n3EFCez2VfOi62zv6cnLzHjuLPt4WHNR0yc6EcdzrH9CnaGLV77YBJvU6wgnvEy7PkgnAv8OwU13E1WfOpbWT7iBNgYGbmXV0zF_zGONf_2Sllyy-0VcNXJEu8Rq6twmbq0iuQXhDnCUEhfC2/s1600/wisata-pulau-derawan.jpg"
        ),
        Place(
          name: "Labuan Cermin",
          province: "Kalimantan Timur",
          description: "Danau dua rasa (asin di dasar, tawar di permukaan) dengan air yang sangat jernih seperti kaca, terletak di Biduk-Biduk.",
          imageUrl: "https://katakaltim.com/wp-content/uploads/2024/04/images-31.jpeg"
        ),
      ];
    }

    // 16: Kalimantan Utara
    if (province == "Kalimantan Utara") {
      return [
        Place(
          name: "Pantai Amal",
          province: "Kalimantan Utara",
          description: "Pantai populer di Tarakan, terutama saat air surut di mana hamparan pasirnya menjadi sangat luas untuk dijelajahi.",
          imageUrl: "https://indonesiakaya.com/wp-content/uploads/2025/01/Pantai-Amal_Asset-1.jpeg"
        ),
        Place(
          name: "Kawasan Konservasi Mangrove Bekantan",
          province: "Kalimantan Utara",
          description: "Hutan bakau di Tarakan yang menjadi habitat alami Bekantan (monyet hidung panjang) dan satwa liar lainnya.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQ0GFWsMmc7A8o0-0ltoFXl6axV5QKdGOWmw&s"
        ),
        Place(
          name: "Gunung Putih",
          province: "Kalimantan Utara",
          description: "Bukit kapur di Bulungan yang menawarkan pemandangan alam indah dan terdapat ukiran-ukiran di dinding batunya.",
          imageUrl: "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/12/0a/b0/a0/tebing-di-gunung-putih.jpg?w=400&h=400&s=1"
        ),
      ];
    }

    // 17: Kepulauan Bangka Belitung
    if (province == "Kepulauan Bangka Belitung") {
      return [
        Place(
          name: "Pantai Tanjung Tinggi",
          province: "Kepulauan Bangka Belitung",
          description: "Pantai ikonik di Belitung yang terkenal dengan formasi batu granit raksasa, lokasi syuting film 'Laskar Pelangi'.",
          imageUrl: "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/11/36/63/c4/wisata-pantai-tanjung.jpg?w=1200&h=-1&s=1"
        ),
        Place(
          name: "Pulau Lengkuas",
          province: "Kepulauan Bangka Belitung",
          description: "Pulau kecil dengan mercusuar peninggalan Belanda yang menjulang tinggi, dikelilingi air jernih untuk snorkeling.",
          imageUrl: "https://www.pakettourbelitung.net/wp-content/uploads/2018/10/pulau-lengkuas-1024x685.jpg"
        ),
        Place(
          name: "Danau Kaolin",
          province: "Kepulauan Bangka Belitung",
          description: "Bekas galian tambang kaolin yang kini menjadi danau dengan air berwarna biru cerah dan daratan putih bersih.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSF2sApkLqJ4EZFU6C_lmMfDyHPqc6V410iGw&s"
        ),
      ];
    }

    // 18: Kepulauan Riau
    if (province == "Kepulauan Riau") {
      return [
        Place(
          name: "Pulau Bintan",
          province: "Kepulauan Riau",
          description: "Pulau terbesar di Kepri, terkenal dengan kawasan resor mewah Lagoi, Treasure Bay, dan pantai-pantai yang indah.",
          imageUrl: "https://asset.kompas.com/crops/X8msDsV8KQi9utXGc3WF53wTBmQ=/0x0:780x520/1200x800/data/photo/2022/02/08/62021a62213b9.jpg"
        ),
        Place(
          name: "Pulau Penyengat",
          province: "Kepulauan Riau",
          description: "Pulau kecil bersejarah di dekat Tanjungpinang, pusat Kesultanan Melayu Riau-Lingga, terkenal dengan Masjid Sultan Riau.",
          imageUrl: "https://www.tanjungpinangkota.go.id/images/berita/big/IMG-20230506-WA0008.jpg"
        ),
        Place(
          name: "Kepulauan Anambas",
          province: "Kepulauan Riau",
          description: "Gugusan pulau tropis yang menakjubkan dengan laguna-laguna biru jernih, sering disebut sebagai surga tersembunyi.",
          imageUrl: "https://apimice.kemenparekraf.go.id/event-daerah/public/668/3ad/47a/6683ad47a917e104185998.jpg"
        ),
      ];
    }

    // 19: Lampung
    if (province == "Lampung") {
      return [
        Place(
          name: "Pulau Pahawang",
          province: "Lampung",
          description: "Pulau di Teluk Lampung yang terkenal sebagai destinasi snorkeling populer dengan taman bawah laut dan pasir timbul.",
          imageUrl: "https://awsimages.detik.net.id/community/media/visual/2023/05/11/pulau-pahawang-lampung_169.jpeg?w=1200"
        ),
        Place(
          name: "Taman Nasional Way Kambas",
          province: "Lampung",
          description: "Pusat konservasi dan pelatihan gajah Sumatera, tempat wisatawan dapat melihat gajah dan satwa liar lainnya.",
          imageUrl: "https://www.hipwee.com/wp-content/uploads/2021/07/hipwee-gajah-pinterest-2.jpg"
        ),
        Place(
          name: "Teluk Kiluan",
          province: "Lampung",
          description: "Teluk yang terkenal sebagai tempat migrasi lumba-lumba hidung botol, menawarkan atraksi melihat lumba-lumba di pagi hari.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ32zEWbdHReqrqMgAaY5TzNiYhurdarrSF9Q&s"
        ),
      ];
    }

    // 20: Maluku
    if (province == "Maluku") {
      return [
        Place(
          name: "Pantai Ora",
          province: "Maluku",
          description: "Pantai di Pulau Seram dengan resor terapung di atas air laut yang jernih, dikelilingi tebing-tebing kapur dan hutan.",
          imageUrl: "https://miro.medium.com/v2/1*rS51AvVdrsjm2CXB2jdgYQ.jpeg"
        ),
        Place(
          name: "Kepulauan Banda",
          province: "Maluku",
          description: "Gugusan pulau bersejarah sebagai pusat perdagangan pala, kini menjadi surga diving dengan laut yang kaya.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1Nn1VnjLcMkYJ55ESL_8GsxfDoyD67zHISg&s"
        ),
        Place(
          name: "Pulau Bair",
          province: "Maluku",
          description: "Pulau di Tual yang memiliki dua teluk dengan air laut toska jernih, mirip dengan Raja Ampat versi mini.",
          imageUrl: "https://asset.kompas.com/crops/MKG7Eizj4zkGdPig6GgT4vhQc4s=/5x15:983x667/1200x800/data/photo/2022/05/28/6292305587a49.jpg"
        ),
      ];
    }

    // 21: Maluku Utara
    if (province == "Maluku Utara") {
      return [
        Place(
          name: "Pulau Dodola",
          province: "Maluku Utara",
          description: "Dua pulau (Dodola Besar & Kecil) di Morotai yang terhubung oleh hamparan pasir putih saat air laut surut.",
          imageUrl: "https://imgsrv2.voi.id/vbsMsccm6qQOYngW6XBdpsChRpElrydBa_SHWs9yHf0/auto/1280/853/sm/1/bG9jYWw6Ly8vcHVibGlzaGVycy8zNTI3NC8yMDIxMDIyNDEzNDctbWFpbi5qcGc.jpg"
        ),
        Place(
          name: "Pulau Morotai",
          province: "Maluku Utara",
          description: "Pulau di utara Halmahera yang kaya akan sejarah Perang Dunia II dan memiliki banyak situs penyelaman bangkai kapal.",
          imageUrl: "https://www.jababekamorotai.com/wp-content/uploads/2019/08/1.jpg"
        ),
        Place(
          name: "Ternate",
          province: "Maluku Utara",
          description: "Kota di kaki Gunung Gamalama, terkenal dengan peninggalan kesultanan, benteng-benteng Portugis, dan Batu Angus.",
          imageUrl: "https://asset.kompas.com/crops/_SYbRLyE23o4l99s1yd4rhleHaI=/102x26:1000x625/1200x800/data/photo/2022/02/02/61faaa743198f.jpg"
        ),
      ];
    }

    // 22: Nusa Tenggara Barat
    if (province == "Nusa Tenggara Barat") {
      return [
        Place(
          name: "Gili Trawangan",
          province: "Nusa Tenggara Barat",
          description: "Pulau terbesar dari tiga Gili di Lombok, terkenal dengan kehidupan malam, pantai, dan bebas kendaraan bermotor.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdPKt6e1pliqgLYJK_OMuceTP9AbfqF0nqKw&s"
        ),
        Place(
          name: "Gunung Rinjani",
          province: "Nusa Tenggara Barat",
          description: "Gunung berapi tertinggi kedua di Indonesia, tujuan pendakian populer dengan Danau Segara Anak di kalderanya.",
          imageUrl: "https://mistar.id/_next/image?url=https%3A%2F%2Ffiles-manager.mistar.id%2Fuploads%2FMISTAR%2F10-08-2025%2Fgunung_rinjani_resmi_dibuka_besok_ada_sop_baru_2025-08-10_11-59-38_5030.jpg&w=750&q=75"
        ),
        Place(
          name: "Pantai Kuta Mandalika",
          province: "Nusa Tenggara Barat",
          description: "Kawasan wisata di Lombok Tengah dengan pantai berpasir merica, sirkuit balap MotoGP, dan bukit-bukit indah.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSt0yFmYUgZY3KgS2m9rLOYwR7I56b2CywHpQ&s"
        ),
      ];
    }

    // 23: Nusa Tenggara Timur
    if (province == "Nusa Tenggara Timur") {
      return [
        Place(
          name: "Taman Nasional Komodo",
          province: "Nusa Tenggara Timur",
          description: "Habitat asli kadal raksasa Komodo, Situs Warisan Dunia UNESCO yang terdiri dari Pulau Komodo, Rinca, dan Padar.",
          imageUrl: "https://tourisminfo.nttprov.go.id/wp-content/uploads/2025/06/Taman-Nasional-Komodo.jpg"
        ),
        Place(
          name: "Danau Kelimutu",
          province: "Nusa Tenggara Timur",
          description: "Danau tiga warna di puncak gunung di Flores, di mana warna air danaunya dapat berubah-ubah seiring waktu.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvy97vRbqNYKmpbcKGreQU-JdrqSI8V_8l0g&s"
        ),
        Place(
          name: "Pulau Padar",
          province: "Nusa Tenggara Timur",
          description: "Pulau di dalam Taman Nasional Komodo yang terkenal dengan pemandangan ikonik tiga teluk dari puncak bukitnya.",
          imageUrl: "https://asset.kompas.com/crops/vU5byo_tLt0zKnHydmi40O-L8DA=/5x65:730x548/1200x800/data/photo/2020/05/18/5ec27908adb29.jpg"
        ),
      ];
    }

    // 24: Papua
    if (province == "Papua") {
      return [
        Place(
          name: "Danau Sentani",
          province: "Papua",
          description: "Danau terluas di Papua yang terletak di dekat Jayapura, terkenal dengan festival budaya tahunannya dan pulau-pulau kecil di tengahnya.",
          imageUrl: "https://cdn0-production-images-kly.akamaized.net/E-hj1CDnb86qVimZ3eIunHt1J3E=/1200x675/smart/filters:quality(75):strip_icc():format(jpeg)/kly-media-production/medias/1981312/original/072618400_1520685692-Danau_Sentani.JPG"
        ),
        Place(
          name: "Pantai Base-G",
          province: "Papua",
          description: "Pantai indah di Jayapura dengan pasir putih dan air yang jernih, memiliki nilai sejarah sebagai pangkalan militer PD II.",
          imageUrl: "https://parksidehotels.co.id/wp-content/uploads/2024/07/base-g.png"
        ),
        Place(
          name: "Tugu MacArthur (Puncak Ifar)",
          province: "Papua",
          description: "Monumen bersejarah di Sentani, bekas markas Jenderal MacArthur, menawarkan pemandangan Danau Sentani dari ketinggian.",
          imageUrl: "https://cdn0-production-images-kly.akamaized.net/rfdTD0Xbokc3jCjeWnJEmess5lY=/1200x675/smart/filters:quality(75):strip_icc():format(jpeg)/kly-media-production/medias/807362/original/004135600_1423238364-MacArthur_01.jpg"
        ),
      ];
    }

    // 25: Papua Barat
    if (province == "Papua Barat") {
      return [
        Place(
          name: "Taman Nasional Teluk Cenderawasih",
          province: "Papua Barat",
          description: "Taman nasional laut terbesar di Indonesia, terkenal sebagai tempat penelitian hiu paus (whale shark) yang dapat ditemui sepanjang tahun.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT60fzlcmQDftAPtYUCBuitJa6MHPK5rrzzZw&s"
        ),
        Place(
          name: "Pegunungan Arfak",
          province: "Papua Barat",
          description: "Kawasan cagar alam di Manokwari, surga bagi pengamat burung (terutama Cenderawasih) dan memiliki danau-danau indah.",
          imageUrl: "https://balitbangda.papuabaratprov.go.id/po-content/uploads/pegunungan-arfak.jpg"
        ),
        Place(
          name: "Pantai Pasir Putih Manokwari",
          province: "Papua Barat",
          description: "Pantai populer di Manokwari yang mudah diakses, tempat bersantai dengan hamparan pasir putih yang lembut.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWkjNJmiYNBFtOWqJ4ZDrMlA_6_D23xICcfA&s"
        ),
      ];
    }

    // 26: Papua Barat Daya
    if (province == "Papua Barat Daya") {
      return [
        Place(
          name: "Kepulauan Raja Ampat",
          province: "Papua Barat Daya",
          description: "Surga tropis yang diakui dunia, terkenal dengan gugusan pulau karst (Pianemo/Wayag) dan keanekaragaman hayati laut tertinggi.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRExRhfJAJ3fmREbv2l9qPcoS-XfLuO32yp0Q&s"
        ),
        Place(
          name: "Desa Wisata Arborek",
          province: "Papua Barat Daya",
          description: "Desa wisata di Raja Ampat, terkenal dengan keramahan penduduk, kerajinan tangan, dan dermaga yang kaya akan ikan.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5iRfbNUFY9SYm62tzBT8cbS1e453KsjcYLw&s"
        ),
        Place(
          name: "Pulau Misool",
          province: "Papua Barat Daya",
          description: "Salah satu pulau utama di Raja Ampat, terkenal dengan laguna-laguna tersembunyi, lukisan purba, dan resort mewah.",
          imageUrl: "https://indonesiajuara.asia/wp-content/uploads/2024/02/Puncak-Dafalen-Harfat_OK-1024x575.webp"
        ),
      ];
    }

    // 27: Papua Pegunungan
    if (province == "Papua Pegunungan") {
      return [
        Place(
          name: "Lembah Baliem",
          province: "Papua Pegunungan",
          description: "Lembah di Wamena yang didiami oleh suku Dani, Yali, dan Lani, terkenal dengan Festival Budaya Lembah Baliem.",
          imageUrl: "http://img.inews.co.id/media/1200/files/inews_new/2022/12/08/lembah_baliem_wamena.jpg"
        ),
        Place(
          name: "Danau Habema",
          province: "Papua Pegunungan",
          description: "Salah satu danau tertinggi di Indonesia, terletak di kaki Gunung Trikora, menawarkan pemandangan alam yang eksotis.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQpqbFUtlpSoxgMBvjMOBdVODoM5NXlgk2AQ&s"
        ),
        Place(
          name: "Pasir Putih Wamena",
          province: "Papua Pegunungan",
          description: "Gundukan pasir yang luas di tengah pegunungan Wamena, sebuah fenomena alam yang unik dan fotogenik.",
          imageUrl: "https://indonesiakaya.com/wp-content/uploads/2020/10/Pasir_putih_menghampar_diantara_bebatuan_besar_dan_bukit_yang_berumput_hijau_.jpg"
        ),
      ];
    }

    // 28: Papua Selatan
    if (province == "Papua Selatan") {
      return [
        Place(
          name: "Taman Nasional Wasur",
          province: "Papua Selatan",
          description: "Kawasan lahan basah di Merauke yang sangat penting bagi burung migran, dijuluki 'Serengeti-nya Papua' karena padang savananya.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTds8LZxWOmZsoqOiFXYHEKzJIEeCUoAytzpQ&s"
        ),
        Place(
          name: "Monumen Kapsul Waktu",
          province: "Papua Selatan",
          description: "Monumen megah di Merauke yang dirancang oleh Joko Widodo, menyimpan impian anak-anak Indonesia untuk 70 tahun ke depan.",
          imageUrl: "https://c.files.bbci.co.uk/1546A/production/_104364178_b14fa678-22b2-42ee-819b-a63cfbfa6278.jpg"
        ),
        Place(
          name: "Pantai Lampu Satu",
          province: "Papua Selatan",
          description: "Pantai populer di Merauke untuk menikmati suasana sore hari dan melihat matahari terbenam (sunset) yang indah.",
          imageUrl: "https://asset.kompas.com/crops/y0_T86TPAjtaDCBkaAY9WS_gPXs=/0x133:1600x1200/1200x800/data/photo/2023/11/14/6552ff43ed87a.jpeg"
        ),
      ];
    }

    // 29: Papua Tengah
    if (province == "Papua Tengah") {
      return [
        Place(
          name: "Taman Nasional Lorentz",
          province: "Papua Tengah",
          description: "Taman nasional terbesar di Asia Tenggara dengan ekosistem terlengkap, dari gletser tropis hingga dataran rendah.",
          imageUrl: "https://www.gotravelaindonesia.com/wp-content/uploads/Taman-Nasional-Lorentz-Papua.jpg"
        ),
        Place(
          name: "Danau Paniai",
          province: "Papua Tengah",
          description: "Danau indah di pegunungan Nabire yang diakui keindahannya dalam Konferensi Danau Sedunia di India.",
          imageUrl: "https://www.tualnews.com/wp-content/uploads/2022/06/surga-tersembunyi-danau-wissel-paniai.jpg"
        ),
        Place(
          name: "Puncak Jaya (Carstensz Pyramid)",
          province: "Papua Tengah",
          description: "Puncak tertinggi di Indonesia, bagian dari 'Seven Summits' dunia, satu-satunya tempat dengan gletser/salju abadi di Indonesia.",
          imageUrl: "https://awsimages.detik.net.id/community/media/visual/2018/11/05/22bde3ab-f0e8-4088-ad1b-b93bd7758a91_169.jpeg?w=620"
        ),
      ];
    }

    // 30: Riau
    if (province == "Riau") {
      return [
        Place(
          name: "Istana Siak Sri Indrapura",
          province: "Riau",
          description: "Istana Kesultanan Siak yang megah di Pekanbaru, peninggalan sejarah Melayu dengan arsitektur Moor, Arab, dan Eropa.",
          imageUrl: "https://upload.wikimedia.org/wikipedia/commons/8/89/Istana_Kerajaan_Siak_%282%29.jpg"
        ),
        Place(
          name: "Ombak Bono (Sungai Kampar)",
          province: "Riau",
          description: "Fenomena alam langka berupa gelombang pasang ('tidal bore') di Sungai Kampar, menjadi spot selancar sungai kelas dunia.",
          imageUrl: "https://asset.kompas.com/crops/mpC0XI8Fi_AZvf9PdL29OhxXfBQ=/0x0:1245x830/1200x800/data/photo/2021/05/29/60b185d510f3d.jpg"
        ),
        Place(
          name: "Candi Muara Takus",
          province: "Riau",
          description: "Situs candi Buddha peninggalan kerajaan Sriwijaya di Kampar, merupakan kompleks candi tertua di Sumatera.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQDAtqADBTFeeBOmDmkej6_DX-0xjmMxmS4oQ&s"
        ),
      ];
    }

    // 31: Sulawesi Barat
    if (province == "Sulawesi Barat") {
      return [
        Place(
          name: "Pantai Manakarra",
          province: "Sulawesi Barat",
          description: "Ikon kota Mamuju, pantai ini memiliki anjungan yang menjadi pusat kegiatan masyarakat dan festival tahunan.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTGIYRGxWc7_6JnygokRG4V1xubHPx1CfG3Q&s"
        ),
        Place(
          name: "Pulau Karampuang",
          province: "Sulawesi Barat",
          description: "Pulau kecil di depan kota Mamuju, menawarkan keindahan bawah laut, gua, dan sumur tiga rasa (Jodoh).",
          imageUrl: "http://jadesta.kemenparekraf.go.id/imgpost/132231.jpg"
        ),
        Place(
          name: "Air Terjun Tamasapi",
          province: "Sulawesi Barat",
          description: "Air terjun indah di Mamuju dengan kolam alami yang jernih, dikelilingi oleh suasana hutan yang asri.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQs7csWpPxMoLvzZKpzuYlvxeL1yN7RIAJaNA&s"
        ),
      ];
    }

    // 32: Sulawesi Selatan
    if (province == "Sulawesi Selatan") {
      return [
        Place(
          name: "Tana Toraja",
          province: "Sulawesi Selatan",
          description: "Dataran tinggi yang terkenal dengan budaya dan ritual pemakaman yang unik (Rambu Solo'), serta rumah adat Tongkonan.",
          imageUrl: "https://bnp.jambiprov.go.id/wp-content/uploads/2023/02/tana-toraja-1.png"
        ),
        Place(
          name: "Pantai Losari",
          province: "Sulawesi Selatan",
          description: "Ikon kota Makassar, sebuah anjungan pantai di pusat kota yang terkenal sebagai tempat menikmati matahari terbenam.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaZAEF551h352B2TYppokojrPOPfUIc_Nm1g&s"
        ),
        Place(
          name: "Benteng Rotterdam",
          province: "Sulawesi Selatan",
          description: "Benteng peninggalan Kerajaan Gowa-Tallo yang kemudian digunakan oleh Belanda, kini menjadi museum La Galigo.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQfChHksTVBjMdvCtwM-cKni58WoP-UsUw_g&s"
        ),
      ];
    }

    // 33: Sulawesi Tengah
    if (province == "Sulawesi Tengah") {
      return [
        Place(
          name: "Kepulauan Togean",
          province: "Sulawesi Tengah",
          description: "Taman nasional di Teluk Tomini, surga bagi penyelam dengan terumbu karang yang masih alami dan danau ubur-ubur.",
          imageUrl: "https://asset.kompas.com/crops/z5x8tBz15E5RKwQz6IDXFGpmtXo=/0x0:1000x667/750x500/data/photo/2019/11/14/5dcd4a9e0f69d.jpg"
        ),
        Place(
          name: "Taman Nasional Lore Lindu",
          province: "Sulawesi Tengah",
          description: "Taman nasional yang terkenal dengan situs-situs megalitikum kuno (patung batu) dan keanekaragaman hayati endemik.",
          imageUrl: "https://cdn.antaranews.com/cache/1200x800/2017/11/20171110tnll-foto.jpg"
        ),
        Place(
          name: "Danau Poso",
          province: "Sulawesi Tengah",
          description: "Danau purba yang dalam dan jernih di Tentena, terkenal dengan pasir putih di tepiannya dan Festival Danau Poso.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNGM4Sl6rTk4QlzFvxSge7HnRaqIrnD8gRbg&s"
        ),
      ];
    }

    // 34: Sulawesi Tenggara
    if (province == "Sulawesi Tenggara") {
      return [
        Place(
          name: "Taman Nasional Wakatobi",
          province: "Sulawesi Tenggara",
          description: "Salah satu surga bawah laut terbaik di dunia, merupakan cagar biosfer UNESCO dengan keanekaragaman hayati laut yang luar biasa.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTUP2L1xPQaNeLdG71JvoI-hJf0iFgwpGp5ng&s"
        ),
        Place(
          name: "Benteng Keraton Buton",
          province: "Sulawesi Tenggara",
          description: "Benteng terluas di dunia (versi MURI & Guinness) di Bau-Bau, peninggalan Kesultanan Buton dengan arsitektur batu kapur.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrOIYaPb-jdCVokQcB0MLWVIguHITylRf2bA&s"
        ),
        Place(
          name: "Pulau Labengki",
          province: "Sulawesi Tenggara",
          description: "Pulau dengan gugusan karst yang indah, laguna, dan Teluk Cinta yang berbentuk hati, sering disebut Raja Ampat-nya Sulawesi.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRhm4u6cHJtDtRKsrdQlvk9lqHp2ZvU9aBEqQ&s"
        ),
      ];
    }

    // 35: Sulawesi Utara
    if (province == "Sulawesi Utara") {
      return [
        Place(
          name: "Taman Nasional Bunaken",
          province: "Sulawesi Utara",
          description: "Taman laut di Manado yang terkenal secara internasional, memiliki dinding-dinding terumbu karang vertikal yang spektakuler.",
          imageUrl: "https://ik.imagekit.io/tvlk/blog/2020/01/keindahan-alam-indonesia-5-Super-Adventure.jpg"
        ),
        Place(
          name: "Selat Lembeh",
          province: "Sulawesi Utara",
          description: "Dijuluki 'Ibukota Muck Diving Dunia', surga bagi fotografer bawah laut untuk mencari biota laut aneh dan langka di Bitung.",
          imageUrl: "https://img.antaranews.com/cache/1200x800/2016/09/20160914selat-lembeh-sulawesi-utara.jpg.webp"
        ),
        Place(
          name: "Kota Bunga Tomohon",
          province: "Sulawesi Utara",
          description: "Kota sejuk di dataran tinggi Minahasa, terkenal dengan Pasar Ekstrem, Danau Linow, dan festival bunga internasional.",
          imageUrl: "https://indonesia.go.id/assets/upload/headline/1576158412_kota_bunga_tomohon_sulawesi_utara_thumb.jpg"
        ),
      ];
    }

    // 36: Sumatera Barat
    if (province == "Sumatera Barat") {
      return [
        Place(
          name: "Jam Gadang",
          province: "Sumatera Barat",
          description: "Menara jam yang menjadi ikon kota Bukittinggi, peninggalan zaman Hindia-Belanda dengan arsitektur yang unik.",
          imageUrl: "https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/217/2025/09/05/sejarah-jam-gadang-di-bukittinggi-dan-berkibarnya-bendera-merah-putih-trf-1675272965.jpg"
        ),
        Place(
          name: "Lembah Harau",
          province: "Sumatera Barat",
          description: "Ngarai di dekat Payakumbuh yang dikelilingi tebing-tebing granit curam, terkenal dengan air terjun dan sawah yang hijau.",
          imageUrl: "https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/236/2025/10/08/harau-2123540872.jpeg"
        ),
        Place(
          name: "Kawasan Mandeh",
          province: "Sumatera Barat",
          description: "Kawasan wisata bahari di Pesisir Selatan yang dijuluki 'Raja Ampat-nya Sumatera' karena gugusan pulau-pulaunya.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZppK_QgnaaafEGX6rUoroeFzujcIssMmREA&s"
        ),
      ];
    }

    // 37: Sumatera Selatan
    if (province == "Sumatera Selatan") {
      return [
        Place(
          name: "Jembatan Ampera",
          province: "Sumatera Selatan",
          description: "Jembatan megah di atas Sungai Musi yang menjadi ikon kota Palembang, menghubungkan Seberang Ulu dan Seberang Ilir.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQhaebmOsMOe01jNwP6M16O79wxtk6evDO9_Q&s"
        ),
        Place(
          name: "Pulau Kemaro",
          province: "Sumatera Selatan",
          description: "Sebuah delta di tengah Sungai Musi, terkenal dengan Pagoda berlantai 9, Klenteng, dan legenda cinta Siti Fatimah.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxC1mRLoV764-YdV47zodmd8OHTysW8yG_1w&s"
        ),
        Place(
          name: "Benteng Kuto Besak",
          province: "Sumatera Selatan",
          description: "Benteng peninggalan Kesultanan Palembang Darussalam yang berdiri kokoh di tepi Sungai Musi, dekat Jembatan Ampera.",
          imageUrl: "https://awsimages.detik.net.id/community/media/visual/2023/05/22/benteng-kuto-besak-masih-berdiri-kokoh-meski-berusia-ratusan-tahun_169.jpeg?w=1200"
        ),
      ];
    }

    // 38: Sumatera Utara
    if (province == "Sumatera Utara") {
      return [
        Place(
          name: "Danau Toba",
          province: "Sumatera Utara",
          description: "Danau vulkanik terbesar di dunia, menawarkan pemandangan yang spektakuler dari berbagai sudut seperti Parapat.",
          imageUrl: "https://torch.id/cdn/shop/articles/Artikel_170_-_Preview.jpg?v=1713641039&width=1100"
        ),
        Place(
          name: "Pulau Samosir",
          province: "Sumatera Utara",
          description: "Pulau vulkanik di tengah Danau Toba, pusat kebudayaan Batak Toba dengan desa-desa adat seperti Tomok dan Ambarita.",
          imageUrl: "https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/257/2025/01/06/patung-yesus-samosir-1514044515.jpg"
        ),
        Place(
          name: "Bukit Lawang",
          province: "Sumatera Utara",
          description: "Kawasan di Taman Nasional Gunung Leuser, terkenal sebagai pusat rehabilitasi orangutan Sumatera dan trekking hutan.",
          imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQeLHux4Vq4vg0TjFzWFJuxS6NdNc46RYyjlA&s"
        ),
      ];
    }

    // Default jika provinsi tidak ada di daftar IF di atas
    // (Ini sama dengan fallback yang Anda miliki sebelumnya)
    return [
       Place(
        name: "Data Belum Ditambahkan",
        province: province,
        description: "Data tempat wisata untuk provinsi $province belum ditambahkan ke dalam file 'lib/data/mock_data.dart'. Silakan tambahkan secara manual.",
        imageUrl: "https://via.placeholder.com/400x300.png?text=Data+Kosong"
      ),
    ];
  }
  // --- ▲▲▲ AKHIR PERBAIKAN 3 ▲▲▲ ---
}