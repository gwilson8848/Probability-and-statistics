data=c(15.9,14.5,12.7,13.8,14.2)
mean(data)
qnorm(0.975)
x1=rnorm(200,15,1)
x2=rnorm(200,15,1)
x3=rnorm(200,15,1)
x4=rnorm(200,15,1)
x5=rnorm(200,15,1)
m1=cbind(x1,x2,x3,x4,x5)
m1[1,]
sample.mean=apply(m1,1,mean)
sample.mean
sample.mean2=apply(m1,2,mean)
sample.mean2

ci.lower=sample.mean-1.96/sqrt(5)
ci.upper=sample.mean+1.96/sqrt(5)
data.frame(ci.lower,ci.upper)