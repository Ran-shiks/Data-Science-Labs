tcount.CStest <- read.delim("/Users/izzofrancesco/Desktop/ffdatools/counts/tcount-CSTest.txt")

plot(tcount.CStest$CWIN, tcount.CStest$COUNT, xlab = "CWIN", ylab = "COUNT", 
     type = "b", xlim = c(0, 1200), ylim = c(0,1200))


i<- read.delim("/Users/izzofrancesco/Desktop/ffdatools/tuples-CSTest-360/interarrivals.txt")

# effettua un analisi univariata sul dataset

boxplot(i)

# stesse analisi con e senza outliars
# rispondere a questa domanda : considerare o meno gli outliers sia al 95 % di confidenza sia con il 90 % di confidenza ha un impatto sulla media?
# fitting non lineare

ttf <- ecdf(i$X17508)
t <- knots(ttf)
plot(t,ttf)
plot(t,ttf(t))

r <- 1 - ttf(t)
plot(t,r)

em <- nls (r~exp(-(l*t)), start = list())


lines (t , predict(em), col= "red")

ks.test(r,predict(em) )


wm <- nls (r~exp(-(l*t)^a), start = list(l = 1/mean(i), a = 0.95))
lines (t , predict(wm), col= "blue")
ks.test(r,predict(em))

#piu modelli possono soddisfare il dataset, ragionare su quale adottare


