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

# 1 Ocak 1949'dan başlayarak, AirPassengers verisinin uzunluğu
# kadar (144 ay) aylık tarih içeren "tarihler" değişkenini üretin.



#2. Veri Setini Oluşturma

#Yolcu veri setini oluşturun



#3. Temel Çizgi grafiği

# Oluşturuğunuz yolcu veri seti iel Tarihlere göre yolcu 
# sayılarının çizgi grafiğini üretin


#4.Yatay referans çizgisi ekleme
# Oluşturduğunuz grafiğe, y ekseninde 300 değerinden geçen
# yatay bir referans çizgisi ekleyin.



#5. 1955 yılı sonrası gözlemleri inceleme

# 5. 1955 yılı ve sonrasındaki gözlemleri inceleme
# 1955-1960 dönemine ait gözlemleri seçip yolcu_yeni veri
# çerçevesine atayın ve  x ekseni etiketleri 6 aylık aralıklarla
# olcak şekilde bu dönemin çizgi grafiğini çizin



#6. Yatay ve dikey referans çizgileri ekleme

# a) Yolcu sayılarının ortalamasını hesaplayıp "ortalama"
#    adlı bir değişkene atayın.
# b) En yüksek yolcu sayısını "maksimum", bu değerin
#    görüldüğü tarihi "maksimum_tarih" adlı değişkenlere
#    atayın. 
# c) Çizgi grafiğine ortalama değerden geçen mavi, kesikli
#    (dashed) yatay bir referans çizgisi ekleyin.
# d) En yüksek değerin görüldüğü tarihe kırmızı, noktalı
#    (dotted) dikey bir referans çizgisi ekleyin.
# e) x ekseninde yıllar ikişer yıl aralıkla ve yalnızca yıl
#    olarak görünsün. (İpucu: scale_x_date())
# f) Yorum: Yolcu sayısı ilk kez hangi yıl ortalamanın
#    üstüne çıkmıştır? En yüksek değer hangi ayda görülmüştür?

maksimum_tarih = yolcu$Tarih[which.max(yolcu$Yolcu)]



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



#10. Yıllık toplam yolcu sayısı hesaplama
#10 Yıllık toplam yolcu sayısını hesaplaynız ve yıllık uçus
#grafiğini çiziniz. 


#11. Aylık yolcu sayısındaki değişimi hesaplama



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
