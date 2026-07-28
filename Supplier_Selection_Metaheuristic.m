clc
clear
close all

i=10 %i=product
j=4 % j=supplier

%ProcureCost = randi([5,10],4,10)
ProcureCost =   [8    10     5    10    10     7     5     9     5     9
    10    10 m    7     8     9     8     6     9     7     6
    10     7    10     5     9     6     5     6     7     7
    5     9     9    10    9     9     5    10     9     7]

OrdCost=[225 380 440 350]
TransCost = [11 14 13 10]
distance = [1000 750 950 1200]
CarbonCost = [10 15 12 18]
DelayPeriod =[ 1 2 2 1]
CO2Emission =[15 12 20 16]
Budget = 100000
DelayCost = 1000
Demand = 20000

%fitness = ProcureCost*Demand + OrdCost*Demand + TransCost*distance*Demand
%+ CarbonCost*distance*Demand + DelayPeriod**DelayCost*Demand
popsize = 10
maxiter=5000/popsize;

pc=0.8 %pc=probability of crossover
ncross=round(popsize*pc) % ncross = number of crossover

pm=0.15  %pm=probability of mutation
nmut=round(popsize*pm) % nmut = number of mutation


emp.s=[] %s=solution
emp.fit=[] %fit=fitness
pop=repmat(emp,popsize,1) %pop= population



for w = 1:popsize
    s= randi([1,4],1,10)
    pop(w).s= s
    fitness=zeros(1,10)
    for k =1:i
        fitness(k) = ProcureCost(s(k),k)*Demand + OrdCost(s(k))*Demand + TransCost(s(k))*distance(s(k))*Demand + CarbonCost(s(k))*distance(s(k))*Demand + DelayPeriod(s(k))*DelayCost*Demand
    end
    pop(w).fit = sum(fitness)
end


[value,index]=sort([pop.fit])
pop=pop(index)
best_pop = pop(1) % best individual of the population
worst_pop=pop(popsize) % worst individual of the population

tic

for iter=1:maxiter
    
    crosspop=repmat(emp,ncross,1)
    
    for n=1:2:ncross
        random_sample = randperm(popsize,3) % selection
        
        fitness_matrix_of_random_sample=[pop(random_sample(1)).fit; pop(random_sample(2)).fit; pop(random_sample(3)).fit]
        
        [~,I]=mink(fitness_matrix_of_random_sample, 2) % I is an index that returns the two most minimum value from fitness_matrix
        
        if ismember(I,[1 2])
            I=[random_sample(1); random_sample(2)]
        end
        
        if ismember(I,[2 3])
            I=[random_sample(2); random_sample(3)]
        end
        
        if ismember(I,[3 1])
            I=[random_sample(3); random_sample(1)]
        end
        
        
        p1=pop(I(1)).s %p1= parent 1
        p2=pop(I(2)).s %p2= parent 2
        
        j=randi([1 i-1])
        
        o1=[p1(1:j) p2(j+1:end)] % o1 = child 1
        o2=[p2(1:j) p1(j+1:end)] % o1 = child 1
        
        crosspop(n).s=o1
        fitness=zeros(1,10)
        for k =1:i
            fitness(k) = ProcureCost(o1(k),k)*Demand + OrdCost(o1(k))*Demand + TransCost(o1(k))*distance(s(k))*Demand + CarbonCost(o1(k))*distance(o1(k))*Demand + DelayPeriod(o1(k))*DelayCost*Demand
        end
        crosspop(n).fit = sum(fitness)
        
        if rand<pm
            mutpop=repmat(emp,1,1)
            s=crosspop(n).s
            mutpop(1)=crosspop(n)
            
            j1=randi([1 i-1])
            j2=randi([j1+1 i])
            
            nj1=s(j1)
            nj2=s(j2)
            
            s(j1)=nj2
            s(j2)=nj1
            
            mutpop(1).s=s
            fitness=zeros(1,10)
            for k =1:i
                fitness(k) = ProcureCost(s(k),k)*Demand + OrdCost(s(k))*Demand + TransCost(s(k))*distance(s(k))*Demand + CarbonCost(s(k))*distance(s(k))*Demand + DelayPeriod(s(k))*DelayCost*Demand
            end
            mutpop(1).fit = sum(fitness)
            
            %update population
            if mutpop.fit < pop(popsize).fit
                pop(popsize)=mutpop
            end
        end
        
        % update population
        
        if crosspop(n).fit < pop(popsize).fit
            pop(popsize)=crosspop(n)
        end
        
        
        crosspop(n+1).s=o2
        fitness=zeros(1,10)
        for k =1:i
            fitness(k) = ProcureCost(o2(k),k)*Demand + OrdCost(o2(k))*Demand + TransCost(o2(k))*distance(o2(k))*Demand + CarbonCost(o2(k))*distance(o2(k))*Demand + DelayPeriod(o2(k))*DelayCost*Demand
        end
        crosspop(n+1).fit = sum(fitness)
        
        
        if rand<pm
            s=crosspop(n+1).s
            mutpop(1)=crosspop(n+1)
            
            j1=randi([1 i-1])
            j2=randi([j1+1 i])
            
            nj1=s(j1)
            nj2=s(j2)
            
            s(j1)=nj2
            s(j2)=nj1
            
            mutpop(1).s=s
            fitness=zeros(1,10)
            for k =1:i
                fitness(k) = ProcureCost(s(k),k)*Demand + OrdCost(s(k))*Demand + TransCost(s(k))*distance(s(k))*Demand + CarbonCost(s(k))*distance(s(k))*Demand + DelayPeriod(s(k))*DelayCost*Demand
            end
            mutpop(1).fit = sum(fitness)
        end
        
        % update population
        if crosspop(n+1).fit < pop(popsize).fit
            pop(popsize)=crosspop(n+1)
        end
        
    end
end

[value,index]=sort([pop.fit])
pop=pop(index)
best_pop = pop(1)
toc




