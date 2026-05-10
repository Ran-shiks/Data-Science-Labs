data <- read.transactions("~/Desktop/datascience/transactions.txt", sep = ',')
inspect(data)
itemFrequencyPlot(data)
itemFrequencyPlot(data, type = 'absolute')
freqit <- apriori(data, parameter = list(support = 3/length(data), target = "frequent itemsets"))
inspect(freqit)
inspect(sort(freqit, by="support"))

#minlen
freqit <- apriori(data, parameter = list(support = 3/length(data), target = "frequent itemsets", minlen = "3"))
inspect(freqit)

#rules
ar <- apriori(data, parameter = list(support = 1/length(data), target = "rules", minlen =3))
inspect(ar)

# lift 