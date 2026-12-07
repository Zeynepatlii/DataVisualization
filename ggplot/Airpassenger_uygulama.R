# AIRPASSENGERS VERİ SETİ
#
# AirPassengers, R içerisinde hazır olarak bulunan
# bir zaman serisi veri setidir.
#
# Ocak 1949 - Aralık 1960 tarihleri arasındaki aylık
# uluslararası havayolu yolcu sayılarını içermektedir.
#
# Yolcu sayıları bin kişi cinsinden verilmiştir.
# Veri seti 12 yıllık toplam 144 gözlemden oluşmaktadır.
#
# Veri setinin sınıfı "ts" (time series) yani zaman serisidir.
# Gözlemler eşit zaman aralıklarıyla (aylık) kaydedilmiştir.
#
# Veri seti trend ve mevsimsellik özelliklerinin
# incelenmesi açısından uygun bir örnektir.

AirPassengers
class(AirPassengers)
length(AirPassengers)
head(AirPassengers)
tail(AirPassengers)
summary(AirPassengers)

#1. Aylık Tarihler Üretme

tarihler = seq(as.Date("1949-01-01"),
               by = "month",
               length.out = length(AirPassengers))
head(tarihler, 3)

#2. Veri Setini Oluşturma

yolcu = data.frame(
  Tarih = tarihler,
  Yolcu = as.numeric(AirPassengers))
head(yolcu, 3)


#3. Temel Çizgi grafiği

ggplot(yolcu, aes(Tarih, Yolcu)) +
  geom_line(color = "steelblue") +
  labs(y = "Yolcu (bin)") +
  theme_minimal()

#4.Yatay referans çizgisi ekleme

ggplot(yolcu, aes(Tarih, Yolcu)) +
  geom_line(color = "steelblue") +
  geom_hline(yintercept = 300, linetype = "dotted",
             color="red")+
  labs(y = "Yolcu (bin)") +
  theme_minimal()


#5. 1955 yılı sonrası gözlemleri inceleme

yolcu_yeni = subset(yolcu,Tarih >= as.Date("1955-01-01"))

ggplot(yolcu_yeni, aes(Tarih, Yolcu)) +
  geom_line(color = "blue") +
  scale_x_date(date_breaks = "6 months",
               date_labels = "%m.%Y") +
  theme_minimal()

#6. Yatay ve dikey referans çizgileri ekleme

ortalama = mean(yolcu$Yolcu)

maksimum = max(yolcu$Yolcu)

maksimum_tarih = yolcu$Tarih[which.max(yolcu$Yolcu)]

ortalama
maksimum
maksimum_tarih
ggplot(yolcu, aes(Tarih, Yolcu)) +
  geom_line() +
  geom_hline(yintercept = ortalama,
             color = "blue",
             linetype = "dashed") +
  geom_vline(xintercept = maksimum_tarih,
             color = "red",
             linetype = "dotted") +
  scale_x_date(date_breaks = "2 years",
               date_labels = "%Y") +
  theme_minimal()


#9. Grafiğe aaçıklama ekleme

#annotate() fonksiyonu grafiğe metin, 
#nokta, dikdörtgen gibi açıklayıcı grafik öğeleri 
#eklemek için kullanılır.

#"text": Eklenecek öğenin metin olduğunu belirtir.
#x:	     Metnin X eksenindeki konumu
#y:	     Metnin Y eksenindeki konumu
#label:	 Gösterilecek metin
#hjust:	 Yatay hizalama
#vjust:	 Dikey hizalama


ggplot(yolcu, aes(Tarih, Yolcu)) +
  geom_line() +
  geom_point(x = maksimum_tarih,
             y = maksimum,
             color = "red",
             size = 3) +
  annotate("text",
           x = maksimum_tarih,
           y = maksimum,
           label = "En yüksek yolcu sayısı",
           hjust = 1.1,
           color = "red") +
  theme_minimal()

#10. Yıllık toplam yolcu sayısı hesaplama
yolcu$Yil = format(yolcu$Tarih, "%Y")

yillik_ucus = aggregate(Yolcu ~ Yil,
                        data = yolcu,
                        FUN = sum)




ggplot(yillik_ucus, aes(Yil, Yolcu)) +
  geom_col(fill = "steelblue") +
  geom_line(aes(group = 1), color = "red", linewidth = 1) +
  geom_point(color = "red", size = 2) +
  labs(x = "Yıl",
       y = "Toplam yolcu sayısı (bin kişi)") +
  theme_minimal()

#11. Aylık yolcu sayısındaki değişimi hesaplama

yolcu$Degisim = c(NA, diff(yolcu$Yolcu))

head(yolcu)

ggplot(yolcu, aes(Tarih, Degisim)) +
  geom_col(na.rm = TRUE) +
  geom_hline(yintercept = 0,
             color = "red") +
  labs(x = "Tarih",
       y = "Bir önceki aya göre değişim (bin kişi)") +
  theme_minimal()


#1.1958–1960 yılları arasındaki gözlemleri seçiniz.
#2.Aylık yolcu sayılarını mavi çizgi ve siyah noktalarla gösteriniz.
#3.Seçilen dönemdeki ortalama yolcu sayısına yeşil, 
 #kesikli bir yatay referans çizgisi ekleyiniz.
#4.En yüksek yolcu sayısının gerçekleştiği tarihe kırmızı, 
# noktalı bir dikey referans çizgisi ekleyiniz.
#5.X eksenindeki tarihleri üç ayda bir, ay ve yıl biçiminde gösteriniz.
#6.En yüksek yolcu sayısını annotate() fonksiyonu 
# ile grafik üzerinde belirtiniz.


#ÇÖZÜM
secili_ucus = subset(yolcu,
                     Tarih >= as.Date("1958-01-01") &
                       Tarih <= as.Date("1960-12-31"))

ort = mean(secili_ucus$Yolcu)

max_yolcu = max(secili_ucus$Yolcu)

max_tarih = secili_ucus$Tarih[which.max(secili_ucus$Yolcu)]

ggplot(secili_ucus, aes(Tarih, Yolcu)) +
  geom_line(color = "blue") +
  geom_point(color = "black") +
  geom_hline(yintercept = ort,
             color = "green",
             linetype = "dashed") +
  geom_vline(xintercept = max_tarih,
             color = "red",
             linetype = "dotted") +
  annotate("text",
           x = max_tarih,
           y = max_yolcu,
           label = max_yolcu,
           vjust = -1,
           color = "red") +
  scale_x_date(date_breaks = "3 months",
               date_labels = "%m.%Y") +
  labs(title = "1958-1960 Havayolu Yolcu Sayıları",
       x = "Tarih",
       y = "Yolcu sayısı (bin kişi)") +
  theme_minimal()