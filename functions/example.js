
// Merhaba! Bu dosya, senin için özel olarak hazırlanmış bir Firebase Functions dersidir.
// Amacımız, index.js dosyasındaki kodları ve daha fazlasını anlamanı sağlamak.
// Her bölümü dikkatlice oku ve kendi kodlarınla karşılaştır.

// =================================================================================================
// BÖLÜM 1: TEMEL KURULUM (Her zaman gerekli)
// =================================================================================================

// Bu satır, Firebase Functions kütüphanesini projemize dahil eder.
// functions.https, functions.firestore gibi tüm tetikleyicilere erişmemizi sağlar.
const functions = require("firebase-functions");

// Bu satır, Firebase Admin SDK'sını dahil eder.
// Admin SDK, sunucu tarafında Firestore'a, Authentication'a ve diğer Firebase servislerine
// tam yetkiyle (admin gibi) erişmemizi sağlar. Veritabanı okuma/yazma, kullanıcı bilgilerini
// yönetme gibi işlemler için bu gereklidir.
const admin = require("firebase-admin");

// Bu komut, Admin SDK'yı başlatır. Bu sayede fonksiyonlarımız Firebase projemizle
// doğru bir şekilde iletişim kurabilir. Bu satır olmadan veritabanı işlemleri yapamayız.
admin.initializeApp();

// Veritabanına daha kolay erişmek için bir kısayol oluşturalım.
const db = admin.firestore();


// =================================================================================================
// BÖLÜM 2: HTTP ON REQUEST FONKSİYONU (En Temel Fonksiyon)
// =================================================================================================
// Bu, en basit fonksiyon türüdür. Belirli bir URL'ye istek (request) geldiğinde tetiklenir.
// Kendi API endpoint'ini oluşturmak gibidir. Tarayıcıdan bile test edilebilir.

exports.merhabaDunya = functions.https.onRequest((request, response) => {
  // functions.logger.info: Firebase konsolundaki "Logs" (Günlükler) bölümüne mesaj yazdırır.
  // Kodunuzda bir sorun olduğunda veya bir şeyin çalışıp çalışmadığını kontrol etmek için çok faydalıdır.
  functions.logger.info("Merhaba Dünya fonksiyonu başarıyla tetiklendi!");

  // response.send(...): Fonksiyonu çağıran istemciye (örneğin tarayıcıya) bir cevap gönderir.
  response.send("Merhaba! Gemini tarafından hazırlanan ilk fonksiyonun çalışıyor!");
});
// NASIL ÇALIŞIR?
// Bu fonksiyonu deploy ettiğinizde (yüklediğinizde), Firebase size özel bir URL verir.
// O URL'ye tıkladığınızda tarayıcıda "Merhaba! ..." mesajını görürsünüz.


// =================================================================================================
// BÖLÜM 3: HTTP ON CALL (CALLABLE) FONKSİYONU (SENİN KODUNDA KULLANILAN)
// =================================================================================================
// Bu fonksiyon türü, senin index.js dosyasında en çok kullandığın türdür (`functions.https.onCall`).
// Flutter, React, Angular gibi client uygulamalarından DOĞRUDAN çağırmak için tasarlanmıştır.

// FARKI NEDİR?
// 1.  **Güvenlik:** Kullanıcının kimlik bilgilerini (authentication token) otomatik olarak doğrular.
// 2.  **Kolaylık:** Client'tan gönderilen veriyi (data) ve kullanıcı bilgilerini (context) otomatik olarak alır.
//     Senin `if (!context.auth)` kontrolü yapman bu yüzdendir. Eğer kullanıcı giriş yapmamışsa,
//     `context.auth` boş gelir ve fonksiyonu durdurabilirsin.

exports.sayilariTopla = functions.https.onCall(async (data, context) => {
  // 1. Kullanıcı Giriş Yapmış mı? Kontrolü (En İyi Pratik)
  if (!context.auth) {
    // Eğer kullanıcı giriş yapmamışsa, hata fırlat. Bu hata client tarafına (Flutter app) iletilir.
    throw new functions.https.HttpsError(
      "unauthenticated", // Hata kodu
      "Bu işlemi yapmak için giriş yapmalısınız." // Hata mesajı
    );
  }

  // 2. Client'tan (Flutter) Gelen Veriyi Al
  // `data` objesi, Flutter'dan gönderdiğin verileri içerir.
  const sayi1 = data.ilkSayi;
  const sayi2 = data.ikinciSayi;

  // 3. Gelen Veri Geçerli mi? Kontrolü
  if (typeof sayi1 !== 'number' || typeof sayi2 !== 'number') {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Lütfen iki adet sayı gönderin."
    );
  }

  // 4. İşlemi Yap ve Sonucu Döndür
  const toplam = sayi1 + sayi2;

  // Fonksiyonun loglara mesaj bırakması
  functions.logger.info(
    `Toplama işlemi yapıldı: ${sayi1} + ${sayi2} = ${toplam}. İşlemi yapan kullanıcı: ${context.auth.uid}`
  );

  // `return` ile döndürdüğün obje, client tarafına (Flutter) sonuç olarak gider.
  return {
    islemSonucu: toplam,
    islemTarihi: new Date().toISOString(),
  };
});
// NASIL ÇALIŞIR?
// Flutter uygulamasından:
// final function = FirebaseFunctions.instance.httpsCallable('sayilariTopla');
// final result = await function.call(<String, dynamic>{
//   'ilkSayi': 10,
//   'ikinciSayi': 20,
// });
// print(result.data['islemSonucu']); // Ekrana 30 yazar.


// =================================================================================================
// BÖLÜM 4: FIRESTORE TETİKLEYİCİLERİ (VERİTABANI OLAYLARI)
// =================================================================================================
// Bu fonksiyonlar, Firestore veritabanında bir şeyler olduğunda OTOMATİK olarak çalışır.
// Örneğin, yeni bir döküman oluşturulduğunda, güncellendiğinde veya silindiğinde.
// Senin `onPlanDelete` fonksiyonun bir Firestore tetikleyicisidir.

// ÖRNEK: `users` koleksiyonuna yeni bir kullanıcı dökümanı eklendiğinde,
// o kullanıcı için otomatik olarak bir "hoş geldin" alt koleksiyonu oluşturalım.

// .document('users/{userId}'): users koleksiyonundaki herhangi bir dökümanı dinler.
// `{userId}` bir "wildcard" (joker karakter) dir. Eşleşen dökümanın ID'sini yakalar.
exports.kullaniciProfiliOlusturuldu = functions.firestore
  .document("users/{userId}")
  .onCreate(async (snap, context) => {
    // `context.params.userId`: Yukarıdaki joker karakterle yakalanan kullanıcı ID'sini verir.
    const yeniKullaniciId = context.params.userId;

    // `snap.data()`: Yeni oluşturulan dökümanın içindeki verileri (isim, email vb.) verir.
    const kullaniciVerisi = snap.data();
    const kullaniciAdi = kullaniciVerisi.name;

    functions.logger.info(`Yeni kullanıcı profili oluşturuldu: ${kullaniciAdi} (${yeniKullaniciId})`);

    // Şimdi bu yeni kullanıcı için bir işlem yapalım.
    // Örneğin, `notifications` adında bir alt koleksiyon ve içine bir hoş geldin mesajı ekleyelim.
    const notificationRef = db.collection("users").doc(yeniKullaniciId).collection("notifications").doc();

    await notificationRef.set({
      message: `Hoş geldin, ${kullaniciAdi}! Uygulamamıza katıldığın için mutluyuz.`,
      timestamp: admin.firestore.FieldValue.serverTimestamp(), // Sunucu saatini kullanır
      read: false,
    });

    return null; // Firestore trigger fonksiyonlarında bir şey döndürmek genellikle gerekmez.
  });
// NASIL ÇALIŞIR?
// Flutter uygulamasından `db.collection("users").doc("yeni_id").set({name: "Ahmet"})`
// kodunu çalıştırdığın an, bu fonksiyon bulutta OTOMATİK olarak tetiklenir ve
// Ahmet'in profili altına bir bildirim dökümanı ekler.


// =================================================================================================
// BÖLÜM 5: AUTHENTICATION TETİKLEYİCİLERİ (KULLANICI GİRİŞ OLAYLARI)
// =================================================================================================
// Bu fonksiyonlar, Firebase Authentication'da bir olay olduğunda tetiklenir.
// En yaygın olanı, yeni bir kullanıcı hesap oluşturduğunda (`onCreate`) çalışmasıdır.

// ÖRNEK: Firebase Auth ile yeni bir kullanıcı kaydolduğunda,
// bu kullanıcının bilgilerini Firestore'daki `users` koleksiyonuna kaydedelim.
// Bu çok yaygın bir kullanım senaryosudur.

exports.yeniKullaniciKaydiniIsle = functions.auth.user().onCreate(async (user) => {
  // `user` objesi, yeni oluşturulan kullanıcının tüm bilgilerini içerir.
  const uid = user.uid;
  const email = user.email;
  const displayName = user.displayName || "İsimsiz Kullanıcı";

  functions.logger.info(`Yeni kullanıcı sisteme kaydoldu: ${displayName} (${uid})`);

  // Firestore'da bu kullanıcı için bir döküman oluşturalım.
  const userRef = db.collection("users").doc(uid);

  await userRef.set({
    email: email,
    name: displayName,
    createdAt: admin.firestore.FieldValue.serverTimestamp(),
    // Diğer başlangıç ayarları buraya eklenebilir.
    // Örneğin senin kodundaki gibi `planIds: []` veya `planCount: 0`
    planIds: [],
    planCount: 0
  });

  return null;
});
// NASIL ÇALIŞIR?
// Flutter uygulamasında `FirebaseAuth.instance.createUserWithEmailAndPassword(...)`
// metodu başarıyla tamamlandığı an, bu fonksiyon bulutta otomatik olarak tetiklenir
// ve kullanıcının bilgilerini veritabanına yazar.


// =================================================================================================
// BÖLÜM 6: ZAMANLANMIŞ (SCHEDULED) FONKSİYONLAR
// =================================================================================================
// Bu fonksiyonlar, belirli bir zaman aralığında (cron job gibi) otomatik olarak çalışır.
// Veritabanı temizliği, rapor oluşturma, e-posta bülteni gönderme gibi işler için idealdir.

exports.gunlukTemizlikGorevi = functions.pubsub
  .schedule("every 24 hours") // "her 24 saatte bir" çalıştır.
  .onRun(async (context) => {
    functions.logger.info("Günlük temizlik görevi başladı!");

    // Örnek bir görev: 30 günden eski "çöp kutusundaki" planları kalıcı olarak silelim.
    const thirtyDaysAgo = new Date();
    thirtyDaysAgo.setDate(thirtyDaysAgo.getDate() - 30);

    // Senin `userPlanSummary` yapına uygun bir sorgu yazalım.
    // `trashed` olan ve `trashedAt` alanı 30 günden eski olanları bul.
    const oldTrashedPlansQuery = db.collectionGroup("userPlanSummary")
      .where("trashed", "==", true)
      .where("trashedAt", "<=", thirtyDaysAgo);

    const snapshot = await oldTrashedPlansQuery.get();

    if (snapshot.empty) {
      functions.logger.info("Temizlenecek eski plan bulunamadı.");
      return null;
    }

    // Silinecek planları bir batch (toplu işlem) içinde silelim. Bu daha performanslıdır.
    const batch = db.batch();
    snapshot.docs.forEach(doc => {
      // Burada direkt planın kendisini silmek daha mantıklı olabilir.
      // Bu örnekte sadece summary'yi siliyoruz ama ana planı silmek için
      // `db.collection('plans').doc(doc.data().planId).delete()` kullanılabilir.
      functions.logger.info(`Plan siliniyor: ${doc.data().planId}`);
      batch.delete(doc.ref);
    });

    await batch.commit(); // Toplu işlemi gerçekleştir.

    functions.logger.info(`${snapshot.size} adet eski plan başarıyla silindi.`);
    return null;
  });

// SONUÇ:
// Bu dosyayı inceleyerek Firebase Functions'ın temel mantığını kavrayabilirsin:
// 1. Bir OLAY olur (HTTP isteği, Veritabanı yazma, Yeni kullanıcı kaydı, Belirlenen zaman geldi).
// 2. Bu olaya bağlı olan FONKSİYON tetiklenir.
// 3. Fonksiyon, sunucu tarafında (bulutta) gerekli işlemleri (veri yazma, okuma, başka bir servise istek atma vb.) yapar.
