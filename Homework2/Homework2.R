
library('factoextra')

#Per ciascuna matricola dei componenti del gruppo estrarre l’ultima cifra a destra. Il mio è 399000612
#La somma è 2. Il resto della divisione intera di s su 6 identifica il file di log da analizzare corrispondente al resto ottenuto.
print(2 %% 6)
# In questo caso il file è flows1.csv

df<- read.csv("/Users/izzofrancesco/Desktop/data science/Esame data Science/Homework2/flows/flows1.csv")

#ispeziono il pacchetto
head(df)
str(df)
summary(df)

# Normalizziamo i dati
#df_scaled <- scale(df)

# calcoliamo la distanza euclidea
d <- dist(df, method = "euclidean")

# HCLUST
hc <- hclust(d, method = "ward.D")
plot(hc, main = "Dendrogramma", xlab = "", sub = "")

rect.hclust(hc, k = 2, border = "green")
rect.hclust(hc, k = 3, border = "red")
rect.hclust(hc, k = 4, border = "blue")

cluster_hc_4 <- cutree(hc, k = 4)
table(cluster_hc_4)

# Analisi di sensitività
tss <- numeric(10)
for (i in 1:20) {
  tss[i] <- kmeans(df, i)$tot.withinss
}
plot(1:20, tss, type = "b", pch = 19,
     xlab = "k", ylab = "Tot. withinss", main = "Metodo del gomito")

km <- kmeans(df, centers = 5, nstart = 25)
fviz_cluster(km, data = df[, -5],
             geom = "point",
             ellipse.type = "convex", 
             ggtheme = theme_bw()
)


# TASK 2 PCA
str(df)  # verifichiamo che tutte le colonne siano numeriche
pca_noscale <- prcomp(df, scale. = FALSE)
summary(pca_noscale)

screeplot(pca_noscale)

pca_noscale$sdev[1]^2/sum(pca_noscale$sdev^2)
pca_noscale$sdev[2]^2/sum(pca_noscale$sdev^2)

fviz_pca_var(pca_noscale)

# how much variance is explained by the top 2 PCs? 0.999748
(pca_noscale$sdev[1]^2/sum(pca_noscale$sdev^2)) + (pca_noscale$sdev[2]^2/sum(pca_noscale$sdev^2))
# how many PCs are needed to capture at least the 90% of the total variance? 1


# Standardizzato
str(df)  # verifichiamo che tutte le colonne siano numeriche
pca_scale <- prcomp(df, scale. = TRUE)

summary(pca_scale)

screeplot(pca_scale)

pca_scale$sdev[1]^2/sum(pca_scale$sdev^2)
pca_scale$sdev[2]^2/sum(pca_scale$sdev^2)

fviz_pca_var(pca_scale)

# how much variance is explained by the top 2 PCs? 0.562251
(pca_scale$sdev[1]^2/sum(pca_scale$sdev^2)) + (pca_scale$sdev[2]^2/sum(pca_scale$sdev^2))
# how many PCs are needed to capture at least the 90% of the total variance? 5
(pca_scale$sdev[1]^2/sum(pca_scale$sdev^2)) + (pca_scale$sdev[2]^2/sum(pca_scale$sdev^2)) + (pca_scale$sdev[3]^2/sum(pca_scale$sdev^2)) + (pca_scale$sdev[4]^2/sum(pca_scale$sdev^2)) + (pca_scale$sdev[5]^2/sum(pca_scale$sdev^2))



#TASK 3
# Prendi solo le prime 2 componenti

df_pca_noscale2 <- as.data.frame(pca_noscale$x[, 1:2])
df_pca_scale2 <- as.data.frame(pca_scale$x[, 1:2])


# SCALE = FALSE
wss <- numeric(20)
for (k in 1:20) {
  km <- kmeans(df_pca_noscale2, centers = k, nstart = 25)
  wss[k] <- km$tot.withinss
}

plot(1:20, wss, type = "b", pch = 19, frame = FALSE,
     xlab = "Numero di cluster (k)",
     ylab = "Within-cluster sum of squares",
     main = "Metodo del gomito (su PCA 2D) no scale")

km_res <- kmeans(df_pca_noscale2, centers = 3, nstart = 10)

df_pca_noscale2$cluster <- as.factor(km_res$cluster)

plot(df_pca_noscale2$PC1, df_pca_noscale2$PC2, col = df_pca_noscale2$cluster,
     pch = 19, xlim = c(-3.0e+09, 1e+09), ylim = c(-1e+08, 1e+08), xlab = "PC1", ylab = "PC2", main = "Cluster su PCA no scale (2D)")
#fviz_cluster(km_res, data = df_pca_noscale2)



# SCALE = TRUE
wss <- numeric(20)
for (k in 1:20) {
  km <- kmeans(df_pca_scale2, centers = k, nstart = 10)
  wss[k] <- km$tot.withinss
}

plot(1:20, wss, type = "b", pch = 19, frame = FALSE,
     xlab = "Numero di cluster (k)",
     ylab = "Within-cluster sum of squares",
     main = "Metodo del gomito (su PCA 2D) scaled")

km_res <- kmeans(df_pca_scale2, centers = 8, nstart = 25)

df_pca_scale2$cluster <- as.factor(km_res$cluster)

plot(df_pca_scale2$PC1, df_pca_scale2$PC2, col = df_pca_scale2$cluster,
     pch = 19,xlim = c(-5, 5), ylim = c(-10,5), xlab = "PC1", ylab = "PC2", main = "Cluster su PCA scaled (2D)")
#fviz_cluster(km_res, data = df_pca_scale2)

#Final Task

plot(df$Bwd.Packet.Length.Std, df$Average.Packet.Size)

plot(df$Total.Length.of.Bwd.Packet, df$Total.Fwd.Packet)

plot(df$Fwd.IAT.Std, df$Flow.Duration)


# 1. Modello lineare
mod1 <- lm(Average.Packet.Size ~ Bwd.Packet.Length.Std, data = df)

# 2. R2
summary(mod1)$r.squared

# 3. Intervalli
new_data <- data.frame(Bwd.Packet.Length.Std = df$Bwd.Packet.Length.Std)
pred1 <- predict(mod1, newdata = new_data, interval = "prediction")
conf1 <- predict(mod1, newdata = new_data, interval = "confidence")

# 4. Scatterplot + retta + intervalli
plot(df$Bwd.Packet.Length.Std, df$Average.Packet.Size,
     main = "Regressione: Bwd.Packet.Length.Std vs Average.Packet.Size",
     xlab = "Bwd.Packet.Length.Std", ylab = "Average.Packet.Size", pch = 20)
abline(mod1, col = "blue", lwd = 2)
lines(df$Bwd.Packet.Length.Std, conf1[,2], col = "green", lty = 2)
lines(df$Bwd.Packet.Length.Std, conf1[,3], col = "green", lty = 2)
lines(df$Bwd.Packet.Length.Std, pred1[,2], col = "red", lty = 3)
lines(df$Bwd.Packet.Length.Std, pred1[,3], col = "red", lty = 3)
legend("topright", legend = c("Retta", "Confidenza 95%", "Predizione 95%"),
       col = c("blue", "green", "red"), lty = c(1,2,3), bty = "n")


mod2 <- lm(Total.Fwd.Packet ~ Total.Length.of.Bwd.Packet, data = df)

summary(mod2)$r.squared
new_data2 <- data.frame(Total.Length.of.Bwd.Packet = df$Total.Length.of.Bwd.Packet)
pred2 <- predict(mod2, newdata = new_data2, interval = "prediction")
conf2 <- predict(mod2, newdata = new_data2, interval = "confidence")

plot(df$Total.Length.of.Bwd.Packet, df$Total.Fwd.Packet,
     main = "Total.Length.of.Bwd.Packet vs Total.Fwd.Packet",
     xlab = "Total.Length.of.Bwd.Packet", ylab = "Total.Fwd.Packet", pch = 20)
abline(mod2, col = "blue", lwd = 2)
lines(df$Total.Length.of.Bwd.Packet, conf2[,2], col = "green", lty = 2)
lines(df$Total.Length.of.Bwd.Packet, conf2[,3], col = "green", lty = 2)
lines(df$Total.Length.of.Bwd.Packet, pred2[,2], col = "red", lty = 3)
lines(df$Total.Length.of.Bwd.Packet, pred2[,3], col = "red", lty = 3)

mod3 <- lm(Flow.Duration ~ Fwd.IAT.Std, data = df)
summary(mod3)$r.squared
new_data3 <- data.frame(Fwd.IAT.Std = df$Fwd.IAT.Std)
pred3 <- predict(mod3, newdata = new_data3, interval = "prediction")
conf3 <- predict(mod3, newdata = new_data3, interval = "confidence")

plot(df$Fwd.IAT.Std, df$Flow.Duration,
     main = "Fwd.IAT.Std vs Flow.Duration",
     xlab = "Fwd.IAT.Std", ylab = "Flow.Duration", pch = 20)
abline(mod3, col = "blue", lwd = 2)
lines(df$Fwd.IAT.Std, conf3[,2], col = "green", lty = 2)
lines(df$Fwd.IAT.Std, conf3[,3], col = "green", lty = 2)
lines(df$Fwd.IAT.Std, pred3[,2], col = "red", lty = 3)
lines(df$Fwd.IAT.Std, pred3[,3], col = "red", lty = 3)







