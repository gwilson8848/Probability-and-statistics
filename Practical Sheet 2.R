xpop=rnorm(10000,50,6)
x1=sample(xpop,100,replace=FALSE)
x2=sample(xpop,100,replace=FALSE)
x3=sample(xpop,100,replace=FALSE)
x4=sample(xpop,100,replace=FALSE)
m1=cbind(x1,x2,x3,x4)

m1[1,]
m1[2,]

mean(m1[1,])
mean(m1[2,])

xbar=apply(m1,1,mean)
hist(xpop,xlim = c(30,70))#restricts x axis range
hist(xbar,xlim=c(30,70))
par(mfrow=c(1,2))#puts two graphs next to each other 1 row 2 coulmns
#a) x bar is normally distributed
#b) the mean of xpop and xbar is 50 but the variance of xbar is less

#Question2
theta.1=rep(0,10000)
theta.2=rep(0,10000)
for(i in 1:10000){
  x=rgamma(6,2,1)
  theta.1[i]=mean(x)
  theta.2[i]=(9/30)*sum(x[1:3])+(1/30)*sum(x[4:6])
}

par(mfrow=c(1,1))


hist(theta.1,xlim=c(0,5),freq=FALSE,main="Histogram of theta.1 and pdf of Gamma(12,6)")
x.grid=seq(0.0001,5,length=1000)


