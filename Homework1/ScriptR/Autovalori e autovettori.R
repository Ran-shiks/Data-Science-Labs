M <- matrix(0,2,2)
M[,1]<- c(3,2)
M[,2]<- c(2,6)

# calcolo gli autovalori e autovettori
eigen(M)

e <- eigen(M)
e$vectors[,1]

# prodotto scalare

# Possiamo vedere che M*e=lambda*e
M%*%e$vectors[,1]

e$values[1]%*%e$vectors[,1]

M%*%e$vectors[,2]

e$values[2]%*%e$vectors[,2]

# passiamo a un caso reale
# di solito abbiamo non una matrice reale

M <- matrix(0,5,2)
M[,1]<- c(1.2,2.2, 3.6, 4.3,5.7)
M[,2]<- c(0.8,2.9,4.1,6.1,6.5)

plot(M, pch=20, xlim = c(0,7), ylim = c(0,7))

# facciamo la trasposta della matrice
t(M)
# il prodotto di una matrice per la trasposta dellla matrice stessa abbiamo una matrice quadrata
# ortogonale
t(M)%*%M
# calcoliamo gli autovalori e gli autovettori del prodotto
e <- eigen(t(M)%*%M)

arrows(0,0,e$vectors[1,1], e$vectors[2,1], col = "red")
arrows(0,0,e$vectors[1,2], e$vectors[2,2], col = "red")

#ma se faccio 
M%*%e$vectors
# ottengo i punti della matrice nel nuovo sistema di riferimento

# in r c'e una funzione per fare tutto questo

p <-prcomp(M,scale = FALSE)

# quando lo abbiamp fatto a manella il centro non si è spostato
# mentre s elo facciamo con la funzione il centro viene spostato nella media dei punti
p$rotation
p$center

# scaricato factoextra
# c'e un dataset giocattolo
# ci sono funzioni di R base migliorate
# fa plot migliori

dataset <-data("decathlon2")
force(decathlon2)

D <- decathlon2[,1:10]
p <- prcomp(D, scale = FALSE)

p$x # i punti trasformati

# per decidere quante colonne
screeplot(p)

 #abbiamo la stessa cosa da 
p$sdev
#con la prima colonna possiamo spiegare il 71%
p$sdev[1]^2/sum(p$sdev^2)
# con le prime tre il 99%
sum(p$sdev[1:3]^2)/sum(p$sdev^2)

# altro plot critico è biplot
biplot(p) # questo è quello base di R

fviz_pca_var(p) # questo è del nuovo pacchetto
# un biplot mi plotta solo le prime due componenti principali
# e ci riporta la varianza spiegata.
# ogni freccia
# la lunghezza della freccia dice quanta varianza di quell'attributo è spiegata da quella componente
# inclinazione

# criticità: in un dataset posso avere degli attributi che misurano cose estremamente diverse misurate con unita di misure diverse
# bisogna fare scaling dei dati
# si puo fare in diversi modi 
# noi adesso lo facciamo attraverso la media e la deviazione standard

# dobbiamo prima scalare i dati del dataset e poi procedere con la riduzione di dimensionalità

# per fare una PCA scalata basta fare

p <- prcomp(D, scale = TRUE)
fviz_pca_var(p)











