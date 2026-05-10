
# Parte 1

print(2 %% 6)

#Mi spetta il log bglsep_1 (2).
#eseguo Lo script per il conteggio delle tuple

tcount.bglsep_1 <- read.delim("/Users/izzofrancesco/Desktop/data science/Esame data Science/Homework1/ffdatools/counts/tcount-bglsep_1.txt")
plot(tcount.bglsep_1$CWIN, tcount.bglsep_1$COUNT, xlab = "CWIN", ylab = "COUNT", 
     type = "b", xlim = c(0, 1200), ylim = c(0,1200))

# In questo caso possiamo prendere come valore 150
# Leggiamo gli interarrivals che abbiamo trovato usando il secondo script usando la finestra scelta

interarrivals<- read.table("/Users/izzofrancesco/Desktop/data science/Esame data Science/Homework1/ffdatools/tuples-bglsep_1-150/interarrivals.txt")
i <- interarrivals$V1

# Statistiche di base
mean <- mean(i)
median <- median(i)
sd <- sd(i)
min <- min(i)
max <- max(i)
n <- length(i)
range <- max(i) - min(i)
varianza <- sd(i)^2


# funzione skewness
skewness <- function(x) {
  nx <- length(x)
  meanx <- mean(x)
  sdx <- sd(x)
  numeratore <- sum((x - meanx)^3)
  denominatore <- nx*(sdx^3)
  skewness <- numeratore/denominatore
}

# Quartili

SIQR <- function(x){
  Q1 <- quantile(x, 0.25)
  Q3 <- quantile(x, 0.75)
  IQR_val <- Q3 - Q1
  SIQR <- IQR_val/2
}

Q1 <- quantile(i, 0.25)
Q3 <- quantile(i, 0.75)
  
IQR_val <- Q3 - Q1

lower_bound <- Q1 - 1.5 * IQR_val
upper_bound <- Q3 + 1.5 * IQR_val
  
outliers <- i[i < lower_bound | i > upper_bound]
cleaned <- i[i >= lower_bound & i <= upper_bound]

mean_cleaned <- mean(cleaned)
median_cleaned <- median(cleaned)
sd_cleaned <- sd(cleaned)
min_cleaned <- min(cleaned)
max_cleaned <- max(cleaned)
n_cleaned <- length(cleaned)
range_cleaned <- max(cleaned) - min(cleaned)
varianza_cleaned <- sd(cleaned)^2

# Gli outlier impattano sulla media?

conf_int <- function(x, conf = 0.95) {
  n <- length(x)
  se <- sd(x) / sqrt(n)
  error <- qt(conf + (1 - conf)/2, df = n - 1) * se
  mean_x <- mean(x)
  c(lower = mean_x - error, upper = mean_x + error)
}

ci_90_all <- conf_int(i, 0.90)
ci_95_all <- conf_int(i, 0.95)

ci_90_clean <- conf_int(cleaned, 0.90)
ci_95_clean <- conf_int(cleaned, 0.95)

cat("=== Summary: WITH outliers ===\n\n")

cat("media:", mean, "\n")
cat("mediana:", median, "\n")
cat("sd:", sd, "\n")
cat("min:", min, "\n")
cat("max:", max, "\n")
cat("range:", range, "\n")
cat("varianza:", varianza, "\n")
cat("numero:", n, "\n")
cat("skewness:", skewness(i), "\n\n")
cat("siqr:", SIQR(i), "\n\n")


cat("90% CI:", ci_90_all, "\n")
cat("95% CI:", ci_95_all, "\n\n")

cat("=== Summary: WITHOUT outliers ===\n\n")

cat("media:", mean_cleaned, "\n")
cat("mediana:", median_cleaned, "\n")
cat("sd:", sd_cleaned, "\n")
cat("min:", min_cleaned, "\n")
cat("max:", max_cleaned, "\n")
cat("range:", range_cleaned, "\n")
cat("varianza:", varianza_cleaned, "\n")
cat("numero:", n_cleaned, "\n")
cat("skewness:", skewness(cleaned), "\n\n")
cat("siqr:", SIQR(cleaned), "\n\n")

cat("90% CI:", ci_90_clean, "\n")
cat("95% CI:", ci_95_clean, "\n\n")

# Grafici

hist(i, breaks = 50, main = "Histogram (All)", xlab = "Interarrival Time")
hist(cleaned, breaks = 50, main = "Histogram (No Outliers)", xlab = "Interarrival Time")

plot(density(i), main = "Density (All)")
lines(density(cleaned), col = "blue")
legend("topright", legend = c("All", "No Outliers"), col = c("black", "blue"), lty = 1)

boxplot(i, cleaned, names = c("All", "Cleaned"), main = "Boxplots")

shapiro.test(cleaned)

# Parte 2
# Modellazione della reliability
cat("=== Summary: WITH outliers ===\n\n")

ttf <- ecdf(i)
t <- knots(ttf)
plot(t,ttf(t))

r <- 1 - ttf(t)
plot(t,r)

# Exponential

em <- nls(r~exp( -(l*t)), start = list(l = 1/mean(i)))
lines(t , predict(em), col= "red")
ks_exp <- ks.test(r,predict(em))


# Weibull

wm <- nls(r~exp(-(l*t)^a), start = list(l = 1/mean(i), a = 0.95))
lines (t , predict(wm), col= "blue")
ks_wei <- ks.test(r,predict(wm))


# 2 term hyper exp

hyperexp <- nls(r ~ a1*exp(-l1*t) + (1 - a1)*exp(-l2*t),
                start = list(a1 = 0.5, l1 = 1/mean(i), l2 = 1/(2*mean(i))),
                algorithm = "port",
                lower = c(a1=0, l1=0, l2=0), upper = c(a1=1, l1=Inf, l2=Inf))

lines(t, predict(hyperexp), col = "green")
ks_hyp <- ks.test(r, predict(hyperexp))

# fatto con chatGPT

params_exp <- coef(em)
params_wei <- coef(wm)
params_hyp <- coef(hyperexp)

summary_table <- data.frame(
  Model = c("Exponential", "Weibull", "Hyperexponential"),
  Param1 = c(round(params_exp["l"], 6),
             paste("l =", round(params_wei["l"], 6)),
             paste("a1 =", round(params_hyp["a1"], 2))),
  Param2 = c("",
             paste("a =", round(params_wei["a"], 4)),
             paste("l1 =", round(params_hyp["l1"], 6))),
  Param3 = c("",
             "",
             paste("l2 =", round(params_hyp["l2"], 6))),
  KS_pvalue = c(ks_exp$p.value, ks_wei$p.value, ks_hyp$p.value),
  KS_reject = c(ifelse(ks_exp$p.value < 0.05, "yes", "no"),
                ifelse(ks_wei$p.value < 0.05, "yes", "no"),
                ifelse(ks_hyp$p.value < 0.05, "yes", "no"))
)

#------------------

print(summary_table)

write.csv(summary_table, "summary_models_with_outliers.csv", row.names = FALSE)

plot(t, r, main = "Empirical vs Models", type = "l", xlab = "Time", ylab = "Reliability")
lines(t, predict(em), col = "red", lwd = 2)
lines(t, predict(wm), col = "blue", lwd = 2)
lines(t, predict(hyperexp), col = "green", lwd = 2)
legend("topright", legend = c("Empirical", "Exponential", "Weibull", "Hyperexp"),
       col = c("black", "red", "blue", "green"), lty = 1, lwd = 2)


# senza outliers

cat("=== Summary: WITHOUT outliers ===\n\n")
# Modellazione della reliability

ttf <- ecdf(cleaned)
t <- knots(ttf)
plot(t,ttf(t))

r <- 1 - ttf(t)
plot(t,r)

# Exponential

em <- nls(r~exp( -(l*t)), start = list(l = 1/mean(i)))
lines(t , predict(em), col= "red")
ks_exp <- ks.test(r,predict(em))


# Weibull

wm <- nls(r~exp(-(l*t)^a), start = list(l = 1/mean(i), a = 0.95))
lines (t , predict(wm), col= "blue")
ks_wei <- ks.test(r,predict(wm))


# 2 term hyper exp

hyperexp <- nls(r ~ a1*exp(-l1*t) + (1 - a1)*exp(-l2*t),
                start = list(a1 = 0.5, l1 = 1/mean(i), l2 = 1/(2*mean(i))),
                algorithm = "port",
                lower = c(a1=0, l1=0, l2=0), upper = c(a1=1, l1=Inf, l2=Inf))

lines(t, predict(hyperexp), col = "green")
ks_hyp <- ks.test(r, predict(hyperexp))

# fatto con chatGPT

params_exp <- coef(em)
params_wei <- coef(wm)
params_hyp <- coef(hyperexp)

summary_table <- data.frame(
  Model = c("Exponential", "Weibull", "Hyperexponential"),
  Param1 = c(round(params_exp["l"], 6),
             paste("l =", round(params_wei["l"], 6)),
             paste("a1 =", round(params_hyp["a1"], 2))),
  Param2 = c("",
             paste("a =", round(params_wei["a"], 4)),
             paste("l1 =", round(params_hyp["l1"], 6))),
  Param3 = c("",
             "",
             paste("l2 =", round(params_hyp["l2"], 6))),
  KS_pvalue = c(ks_exp$p.value, ks_wei$p.value, ks_hyp$p.value),
  KS_reject = c(ifelse(ks_exp$p.value < 0.05, "yes", "no"),
                ifelse(ks_wei$p.value < 0.05, "yes", "no"),
                ifelse(ks_hyp$p.value < 0.05, "yes", "no"))
)

#---------------

print(summary_table)

write.csv(summary_table, "summary_models_with_outliers.csv", row.names = FALSE)

plot(t, r, main = "Empirical vs Models", type = "l", xlab = "Time", ylab = "Reliability")
lines(t, predict(em), col = "red", lwd = 2)
lines(t, predict(wm), col = "blue", lwd = 2)
lines(t, predict(hyperexp), col = "green", lwd = 2)
legend("topright", legend = c("Empirical", "Exponential", "Weibull", "Hyperexp"),
       col = c("black", "red", "blue", "green"), lty = 1, lwd = 2)


# Parte 3

library(arules)
lines <- readLines("/Users/izzofrancesco/Desktop/data science/Esame data Science/Homework1/ffdatools/bglsep_1")
split_lines <- strsplit(lines, " ")

tuple_map <- list()
for (entry in split_lines) {
  if (length(entry) >= 3) {
    tuple_id <- entry[[1]]
    node <- entry[[3]]
    if (!is.null(tuple_map[[tuple_id]])) {
      tuple_map[[tuple_id]] <- c(tuple_map[[tuple_id]], node)
    } else {
      tuple_map[[tuple_id]] <- c(node)
    }
  }
}

tuple_map <- lapply(tuple_map, unique)

writeLines(
  sapply(tuple_map, function(nodes) paste(nodes, collapse = ",")),
  con = "transactions.txt"
)


cat("File transactions.txt generato con", length(tuple_map), "transazioni.\n")

# Carica le transazioni
trans <- read.transactions("transactions.txt", format = "basket", sep = ",")

# Genera regole
rules <- apriori(trans, parameter = list(supp = 0.015, conf = 0.5, maxlen = 4))

# Ordina per lift
rules_sorted <- sort(rules, by = "lift", decreasing = TRUE)

length(rules_sorted)

# Visualizza le prime 20
inspect(rules_sorted)


