######################################################
#         VBA203 Veri Görselleştirme                 #
#                 UYGULAMA                           #
######################################################

# Soru1: 27 Şubat 2024 tarihine üç gün ekleyiniz.

tarih = as.Date("2024-02-27")
class(tarih)

tarih + 3

# Soru2: 2026 yılının ilk altı ayının ilk günlerini üretiniz.

baslangic = as.Date("2026-01-01")

aylar = seq(from = baslangic,
            by = "month",
            length.out = 6)

aylar

# Soru3: Yalnızca Şubat satışlarını çiziniz. Noktaları kırmızı yapınız.


veri = data.frame(
  Tarih = seq(as.Date("2026-01-29"),
              by = "day",
              length.out = 6),
  Satis = c(120, 180, 100, 210, 140, 220)
)

veri


subat = subset(veri,
               Tarih >= as.Date("2026-02-01") &
                 Tarih <= as.Date("2026-02-28"))

subat

library(ggplot2)

ggplot(subat, aes(x = Tarih, y = Satis)) +
  geom_line() +
  geom_point(color = "red", size = 3)

# Soru4: Tarih etiketlerini gün/ay biçiminde gösteriniz


ggplot(subat, aes(x = Tarih, y = Satis)) +
  geom_line() +
  geom_point(color = "red", size = 3) +
  scale_x_date(date_breaks = "1 day",
               date_labels = "%d/%m")+
  labs(title="Şubat ayı satışları")+
  theme_minimal()


#Soru5: Grafiğin başlığını "Şubat Ayı Satışları" olarak belirleyiniz.
#       Çizginin rengini mavi yapınız.
#       Noktaların büyüklüğünü 5 olarak değiştiriniz.
#       Tarih etiketlerini gün.ay.yıl biçiminde gösteriniz.

ggplot(subat, aes(x = Tarih, y = Satis)) +
  geom_line(color = "blue") +
  geom_point(color = "red", size = 5) +
  scale_x_date(date_breaks = "1 day",
               date_labels = "%d.%m.%Y") +
  labs(title = "Şubat Ayı Satışları")

#Soru6: Yalnızca satış miktarı 200'ün üzerinde olan Şubat gözlemlerini seçiniz.

subset(subat, Satis > 200)

veri$Ay = format(veri$Tarih, "%Y.%m")

veri[, c("Satis", "Ay")]
veri

aggregate(satis~Ay, data=veri, FUN=sum)
