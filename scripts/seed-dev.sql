-- Made-up events and announcements for the dev preview's own database
-- (grusiber-dev). Never run this against the real `grusiber` database.
--   npx wrangler d1 execute grusiber-dev --remote --file scripts/seed-dev.sql
DELETE FROM events;
DELETE FROM announcements;

INSERT INTO events (id, title, type, start, "end", place, description, link, updated_at, updated_by) VALUES
  ('tanisma-toplantisi', 'tanışma toplantısı', 'toplanti', '2026-11-12T18:00', '2026-11-12T19:30', 'mühendislik fakültesi, z-12', 'yeni üyelerle tanıştık, dönem planını konuştuk. gelemeyenler için sunum duyurularda.', NULL, '2026-12-06T00:00:00Z', 'seed'),
  ('linux-101', 'linux komut satırı atölyesi', 'atolye', '2026-11-19T17:00', '2026-11-19T19:00', 'bilgisayar lab 2', 'dosya sistemi, izinler, pipe ve grep. bilgisayarını getir, live usb hazır olacak.', NULL, '2026-12-06T00:00:00Z', 'seed'),
  ('picoctf-pratik', 'picoctf pratik gecesi', 'ctf', '2026-11-26T18:00', '2026-11-26T21:00', 'bilgisayar lab 2', 'başlangıç seviyesi sorularla birlikte çözüm. pizza bizden.', 'https://picoctf.org/', '2026-12-06T00:00:00Z', 'seed'),
  ('hafta-sonu-ctf', 'hafta sonu ctf', 'ctf', '2026-12-05T10:00', '2026-12-06T22:00', 'online', 'grusiber takımıyla katılıyoruz. discord kanalından takıma katıl.', 'https://ctftime.org/', '2026-12-06T00:00:00Z', 'seed'),
  ('aralik-toplanti', 'aylık toplantı', 'toplanti', '2026-12-09T17:00', '2026-12-09T18:00', 'z-12', 'ctf sonuçları ve ocak planı.', NULL, '2026-12-06T00:00:00Z', 'seed'),
  ('web-guvenligi', 'web güvenliğine giriş', 'sunum', '2026-12-10T18:30', '2026-12-10T20:00', 'konferans salonu', 'owasp top 10 üzerinden canlı örneklerle sql injection, xss ve csrf.', NULL, '2026-12-06T00:00:00Z', 'seed'),
  ('wireshark-atolye', 'wireshark ile ağ analizi', 'atolye', '2026-12-17T17:00', '2026-12-17T19:30', 'bilgisayar lab 1', 'paket yakalama, filtreler ve şüpheli trafiği bulma. örnek pcap dosyaları verilecek.', NULL, '2026-12-06T00:00:00Z', 'seed'),
  ('kapanis-ctf', 'dönem sonu iç ctf', 'ctf', '2026-12-20T13:00', '2026-12-20T19:00', 'bilgisayar lab 2', 'kulüp içi ctf: web, crypto, forensics ve misc. ilk üçe ödül var.', NULL, '2026-12-06T00:00:00Z', 'seed'),
  ('kariyer-sunum', 'siber güvenlikte kariyer', 'sunum', '2026-12-24T18:00', '2026-12-24T19:30', 'online', 'sektörden konuk: soc analisti olmak, sertifikalar ve staj.', NULL, '2026-12-06T00:00:00Z', 'seed'),
  ('ocak-toplanti', 'ocak toplantısı', 'toplanti', '2027-01-07T17:00', NULL, 'z-12', 'final haftası öncesi kısa toplantı.', NULL, '2026-12-06T00:00:00Z', 'seed');

INSERT INTO announcements (id, date, title, body, banner, updated_at, updated_by) VALUES
  ('ic-ctf-kayit', '2026-12-05', 'dönem sonu iç ctf kayıtları açıldı', '20 aralık''ta kulüp içi ctf yapıyoruz. tek başına ya da en fazla 3 kişilik takımla katılabilirsin.

kayıt için discord''daki #ctf kanalına takım adını yaz. ilk üçe ödül var.', 1, '2026-12-06T00:00:00Z', 'seed'),
  ('hafta-sonu-ctf-sonuc', '2026-12-06', 'hafta sonu ctf sonuçları', 'takımımız 412 takım arasında 58. oldu. katılan herkese teşekkürler.

çözümleri aylık toplantıda anlatacağız.', 0, '2026-12-06T00:00:00Z', 'seed'),
  ('lab-saatleri', '2026-11-28', 'lab saatleri değişti', 'bilgisayar lab 2 aralık boyunca salı ve perşembe 17:00–20:00 arası kulübe açık.', 0, '2026-12-06T00:00:00Z', 'seed'),
  ('linux-sunum', '2026-11-20', 'linux atölyesi sunumu yüklendi', 'atölyede kullandığımız komut listesi ve alıştırmalar drive klasöründe. gelemeyenler kendi başına deneyebilir.', 0, '2026-12-06T00:00:00Z', 'seed'),
  ('yeni-donem', '2026-11-05', 'grusiber yeni döneme başlıyor', 'bu dönem atölyeler, ctf''ler ve sunumlarla dolu. takvimi takip et, duyurular bu sayfada.

katılmak için bir etkinliğe gelmen yeterli.', 0, '2026-12-06T00:00:00Z', 'seed');
