
> y <- c(4.2, 6, 7.8,8.9,7.6,45.6,3.4,6,3,5.6,4.6)
> mean (y)
[1] 9.336364
> sd(y)
[1] 12.16982
> median(y)
[1] 6
> lenght(x)
Error in lenght(x) : could not find function "lenght"
> length(x)
Error: object 'x' not found
> length(y)
[1] 11
> min(y)
[1] 3
> max(y)
[1] 45.6
> hist (x, 50)
Error: object 'x' not found
> hist (y, 50)
> hist (y, 3)
> hist (y, 4)
> hist (y, 8)
> hist (y, 16)
> hist (y)
> abline(y=median(y), col = "blue")
> abline(v=median(y), col = "blue")
> abline(v=mean(y), col = "red", lwd=2)

> quantile(y, 0.25)
25% 
4.4 
> boxplot(y)
> ecdf(y)
> ey <- ecdf(y)
> plot(ey)
> ey (15)
[1] 0.9090909
> knots(ey)
[1]  3.0  3.4  4.2  4.6  5.6  6.0  7.6  7.8  8.9 45.6
> k<-knots(ey)
> ey(k)
[1] 0.09090909 0.18181818 0.27272727 0.36363636 0.45454545 0.63636364 0.72727273
[8] 0.81818182 0.90909091 1.00000000
> ey(30)
[1] 0.9090909
> plot(k, ex(k))
Error in ex(k) : could not find function "ex"
> plot(k, ey(k))
> plot(k, ey(k), ylim= c(0,1))
> plot(k, ey(k), ylim= c(0,1), xlim=c(0, 45))
> plot(k, ey(k), ylim= c(0,1), xlim=c(0, 30))
> plot(k, ey(k), ylim= c(0,1), xlim=c(0, 45))
> ey(5)
[1] 0.3636364
> mean(p1)
Error: object 'p1' not found
> pnorm(5,mean(y), sd (y))
[1] 0.3608001
> ey(5)
[1] 0.3636364
> pnorm(k,mean(y), sd (y), )
[1] 0.3013011 0.3128479 0.3364915 0.3485681 0.3794145 0.3919844 0.4432723
[8] 0.4497695 0.4856985 0.9985578
> points(k, pnorm(k,mean(y), sd (y)) )
> points(k, pnorm(k,mean(y), sd (y)) col = "red", pch = 20)
Error: unexpected symbol in "points(k, pnorm(k,mean(y), sd (y)) col"
> points(k, pnorm(k,mean(y), sd (y)), col = "red", pch = 20)
> qqnorm(y)
> qqline(y)
> shapiro.test(y)

Shapiro-Wilk normality test

data:  y
W = 0.49046, p-value = 1.164e-06

> t -> c(14, 16 , 27 , 39, 42, 50 , 83 )
Error in c(14, 16, 27, 39, 42, 50, 83) <- t : 
  target of assignment expands to non-language object
> t <- c(14, 16 , 27 , 39, 42, 50 , 83 )
> r <- c(2,5,7,10,9,13,20)
> plot(t,r,xlab = "t", ylab = "r")
> plot(t,r,xlab = "t", ylab = "r", pch = 20)
> plot(t,r,xlab = "t", ylab = "r", pch = 20, xlim = c(0,100), ylim = c(0,25))
> lm (r~t)

Call:
  lm(formula = r ~ t)

Coefficients:
  (Intercept)            t  
-0.008282     0.243756  

> lreg<_lm (r~t)
Error: unexpected symbol in "lreg<_lm"
> lreg<-lm (r~t)
> predict(lreg)
1         2         3         4         5         6         7 
3.404307  3.891820  6.573140  9.498216 10.229485 12.179536 20.223496 
> yp <-predict(lreg)
> lines (t, yp, lty=2, col= "blue")
> (r - yp)^2
1          2          3          4          5          6          7 
1.97207767 1.22806386 0.18220976 0.25178708 1.51163390 0.67316087 0.04995066 
> sse <- sum((r - yp)^2)
> sse
[1] 5.868884
> sst <- sum((r - mean(r))^2)
> sst
[1] 205.7143
> ssr <- sum((yp - mean(r))^2)
> ssr
[1] 199.8454
> ssr +sse
[1] 205.7143
> ssr/sst
[1] 0.9714707
> cor (t,r)
[1] 0.9856321
> cor (t,r)^2
[1] 0.9714707
> predict (lreg, level = 0.95, interval ="confidence")
fit       lwr       upr
1  3.404307  1.817945  4.990669
2  3.891820  2.375970  5.407669
3  6.573140  5.379627  7.766652
4  9.498216  8.445498 10.550934
5 10.229485  9.165097 11.293874
6 12.179536 10.995585 13.363488
7 20.223496 17.850591 22.596402
> ci <- predict (lreg, level = 0.95, interval ="confidence")
> ci[1]
[1] 3.404307
> ci[,2]
1         2         3         4         5         6         7 
1.817945  2.375970  5.379627  8.445498  9.165097 10.995585 17.850591 
> lines(t, ci[,2], col="magenta", type = "l")
> lines(t, ci[,3], col="magenta", type = "l")
> ci <- predict (lreg, level = 0.95, interval ="prediction")
Warning message:
  In predict.lm(lreg, level = 0.95, interval = "prediction") :
  predictions on current data refer to _future_ responses

> pi <- predict (lreg, level = 0.95, interval ="prediction")
Warning message:
  In predict.lm(lreg, level = 0.95, interval = "prediction") :
  predictions on current data refer to _future_ responses

> lines(t, pi[,3], col="green", type = "l")
> lines(t, pi[,2], col="green", type = "l")
> shapiro.test(yp-y)

Shapiro-Wilk normality test

data:  yp - y
W = 0.72166, p-value = 0.0008902

Warning message:
  In yp - y : longer object length is not a multiple of shorter object length
> shapiro.test(y -yp)

Shapiro-Wilk normality test

data:  y - yp
W = 0.72166, p-value = 0.0008902

Warning message:
  In y - yp : longer object length is not a multiple of shorter object length
> shapiro.test(r -yp)

Shapiro-Wilk normality test

data:  r - yp
W = 0.89283, p-value = 0.2897

> i <- c(10,15,30,41,60,75,78,90)
> 0 <- c(4.0,7.8,15.0,25.5,50.0,90,120.0,161.0)
Error in 0 <- c(4, 7.8, 15, 25.5, 50, 90, 120, 161) : 
  invalid (do_set) left-hand side to assignment
> o <- c(4.0,7.8,15.0,25.5,50.0,90,120.0,161.0)
> nls(o~a*exp(b*i), start = list(a = 1, b= 1))
Error in nls(o ~ a * exp(b * i), start = list(a = 1, b = 1)) : 
  singular gradient
> nls(o~a*exp(b*i), start = list(a = 1, b= 0.05))
Nonlinear regression model
model: o ~ a * exp(b * i)
data: parent.frame()
a       b 
5.52218 0.03782 
residual sum-of-squares: 290.6

Number of iterations to convergence: 7 
Achieved convergence tolerance: 1.95e-06
> nlreg <- nls(o~a*exp(b*i), start = list(a = 1, b= 0.05))
> predict(nlreg)
[1]   8.060548   9.738490  17.174049  26.034674  53.411507  94.192410 105.509635 166.110459
> nlyp <- predict(nlreg)
> plot(i,o,xlab = "i", ylab = "o")
> lines(i, nlyp, col="blue", lty =2)
> sum ((i-nlyp)^2)
[1] 7381.25
> sum ((o-nlyp)^2)
[1] 290.5603
> nlsse <- sum ((o-nlyp)^2)
> nlsse <- sum ((o- mean(o))^2)
> nlsse <- sum ((o-nlyp)^2)
> nlsst <- sum ((o- mean(o))^2)
> nlssr <- sum ((nlyp- mean(o))^2)
> nlsse
[1] 290.5603
> nlsst
[1] 23871.48
> nlssr
[1] 22760.72
> ks.test(o,nlyp)

Exact two-sample Kolmogorov-Smirnov test

data:  o and nlyp
D = 0.25, p-value = 0.9801
alternative hypothesis: two-sided

> #
  > #probabilita alta
  > # il modello è un buon modello
  > c1 <- ecdf(o)
> c2<- ecdf(nlyp)
> c1(100)
[1] 0.75
> k <-seq (0, 180,0.1)
> plot ()k, c1(k), ylim = c(0,1), type = "l", col = "red")
Error: unexpected symbol in "plot ()k"
> plot (k, c1(k), ylim = c(0,1), type = "l", col = "red")
> plot (k, c2(k), ylim = c(0,1), type = "l", col = "red")
> plot (k, c1(k), ylim = c(0,1), type = "l", col = "red")
> lines (k, c2(k), ylim = c(0,1), type = "l", col = "red")
> plot (k, c1(k), ylim = c(0,1), type = "l",)
> lines (k, c2(k), ylim = c(0,1), type = "l", col = "red")
> max (abs(c1(k) - c2(k)))
[1] 0.25
> qsmirnov(1-0.98011, c(8,8))
[1] 0.25