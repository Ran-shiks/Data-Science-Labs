C<-matrix(0,12,2)
C[,1]<-c(2,3,5,4,4,7,6,9,10,12,11,12)
C[,2]<-c(2,4,2,8,10,10,8,3,5,6,4,3)

plot(C, pch = 20, xlim= c(0,14), ylim= c(0,12))
d<-dist(C, method = 'euclidean')

#ha fatto evolvere l algoritmo di clustering fino alla fine
#ci fa capire come i punti sono stati accorpati e in che ordine
# informazione utile sta sull'asse y, l'altezza
# indicatore di qualita del claster critico
# il cluste durante la prograssine viene monitorato e questo è uno degli indicatori

r <-hclust(d, method = "ward.D")
plot(r)

# funzioni per vedere i rettangoli
rect.hclust(r, k =3)
rect.hclust(r, k =2, border= "green")

# etichettiamo i punti con i cluster

g <- cutree(r, k=3)

# posso usarlo per fare visualizzation
plot(C, xlim= c(0,14), ylim= c(0,12), col=g, pch = g)

#oppure se vogliamo k = 2
g <- cutree(r, k=2)
plot(C, xlim= c(0,14), ylim= c(0,12), col=g, pch = g)

#oppure se vogliamo k = 4
g <- cutree(r, k=4)
plot(C, xlim= c(0,14), ylim= c(0,12), col=g, pch = g)


r<-kmeans(C,6)
r$centers
r$tot.withinss
r$withinss
r$cluster

# analisi di sensitivita, fa parte dell'analisi esplorativa

tss<-seq(1, 10, 1)
tss
for(i in 1:10) tss[i]<-kmeans(C,i)$tot.withinss
plot(tss)
plot(tss, type= "b")
kmeans(C,4)


r<-kmeans(,4)
plot(C, xlim= c(0,14), ylim= c(0,12), col=r$cluster, pch = r$cluster)
points(r$centers, pch =20, col="red")
r$withinss
