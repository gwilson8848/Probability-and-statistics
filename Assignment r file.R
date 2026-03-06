set.seed(30)
theta.1=rep(0,10^6)
theta.2=rep(0,10^6)
for(i in 1:10^6){
  x=rnorm(10)
  theta.1[i]=mean((x-mean(x))^2)
  theta.2[i]=(x[1]-x[2])^2/2
}

round(summary(theta.1),digits=3)  
round(summary(theta.2),digits=3)

hist(theta.1,xlim=c(-5,10))
hist(theta.2,xlim=c(-5,10))
Bias.1=round((mean(theta.1)-1),digits=3)
Bias.2=round((mean(theta.2)-1),digits=3)
MSE.1=round((Bias.1^2+var(theta.1)),digits=3)
MSE.2=round((Bias.2^2+var(theta.2)),digits=3)
data=c(-1.1,0.5,1.9,-2.1,0.3,2.0,5.2,2.9,0.5,0.8,0.3,2.0,2.9,1.6,2.5)

data.1=mean(())
Bias.1
MSE.1
MSE.2
var=round(mean((data-mean(data))^2),digits=3)
var
