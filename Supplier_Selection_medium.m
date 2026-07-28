clc
clear
close all

i=50; %i=product
j=50; % j=supplier

ProcureCost = [9	6	9	10	7	10	9	10	10	10	9	5	7	7	5	6	8	6	7	8	10	9	8	9	7	7	5	8	8	7	8	9	9	6	8	8	5	8	7	7	9	10	6	5	8	8	5	6	9	9
7	5	8	6	8	5	6	9	6	10	5	10	10	6	9	6	8	6	5	7	8	6	10	8	7	6	7	8	6	8	5	7	6	6	10	5	5	7	5	8	6	8	5	5	9	9	6	8	10	6
9	8	9	5	6	6	5	10	7	5	6	8	7	9	8	7	6	6	9	9	10	9	9	9	7	6	7	9	10	6	7	8	9	10	10	10	8	9	7	6	9	8	6	9	8	7	9	5	7	6
10	8	10	10	7	5	7	8	6	6	7	8	5	10	7	6	10	5	5	5	9	10	7	9	7	6	5	5	5	8	5	10	9	10	5	9	5	5	5	10	10	9	8	7	9	9	7	5	5	9
8	5	10	7	5	5	10	9	10	8	5	7	9	5	5	9	9	7	5	9	6	8	10	8	10	8	7	5	6	6	10	7	6	8	7	7	10	7	9	6	5	8	8	9	7	10	7	6	10	8
8	8	5	6	8	6	7	8	5	8	9	8	10	6	10	8	8	6	8	6	5	6	9	9	8	8	10	6	8	7	8	8	10	6	10	7	7	7	10	10	7	8	5	6	10	7	6	10	9	5
7	6	7	9	10	7	8	7	5	10	7	7	10	5	9	10	6	9	8	7	6	10	10	7	7	10	9	10	7	10	7	5	7	7	5	8	7	6	8	6	6	6	8	6	8	9	10	8	8	5
6	6	5	5	7	5	7	5	8	8	5	10	10	8	8	9	10	7	9	9	7	10	10	9	9	9	10	9	8	9	9	10	8	10	7	9	6	5	10	10	7	10	6	7	9	7	7	8	5	10
5	5	5	10	5	7	10	8	6	6	8	5	7	6	6	7	8	6	9	9	10	5	5	6	10	9	5	5	8	6	5	10	10	10	5	5	5	9	9	5	6	8	7	7	6	8	10	5	6	5
6	10	9	10	6	9	9	9	8	9	10	10	5	9	9	7	9	8	9	9	9	7	8	10	9	7	10	10	8	10	9	6	10	9	10	8	5	9	5	10	5	6	6	6	10	9	7	5	6	7
7	5	6	9	7	5	5	5	8	10	8	10	6	5	7	9	5	7	9	6	9	8	7	6	10	7	10	7	7	7	10	5	5	8	9	10	10	7	8	6	10	10	5	9	9	5	8	9	6	9
5	9	8	8	8	6	6	5	6	10	6	8	5	5	8	9	6	8	6	6	7	6	9	7	9	5	5	9	6	10	7	8	9	9	8	10	7	6	9	8	10	7	7	7	7	8	10	10	8	5
9	10	5	10	7	9	8	8	9	10	6	6	10	8	5	5	7	5	10	10	7	6	9	5	8	5	6	8	8	8	9	5	5	9	8	8	6	7	6	6	8	6	9	8	6	7	5	9	7	9
10	9	10	6	9	5	6	10	9	10	7	9	9	5	9	10	6	5	5	5	7	5	7	8	10	7	9	10	5	8	8	6	7	7	9	9	7	10	8	7	8	7	6	10	8	6	5	10	10	10
9	6	6	9	7	6	9	7	9	6	10	8	6	8	9	8	9	9	7	5	6	9	8	7	9	9	7	10	6	8	6	5	7	7	10	10	9	7	6	6	7	5	8	9	5	9	6	10	7	9
6	10	6	6	6	7	7	6	10	8	6	5	8	10	6	5	6	6	8	9	5	10	7	7	10	5	10	9	5	7	8	9	6	10	9	7	7	5	10	9	5	5	8	8	9	10	8	7	9	8
6	7	7	7	10	5	9	8	9	5	8	10	5	7	10	5	8	9	6	6	9	7	7	5	6	6	8	6	8	9	5	5	6	6	8	10	10	10	5	5	7	5	9	10	5	9	8	5	6	10
5	9	8	5	10	8	7	6	6	7	7	5	7	10	5	5	9	6	8	6	5	8	10	10	10	5	10	5	9	5	5	5	9	8	6	8	10	9	9	8	8	8	7	5	9	7	6	9	6	8
10	10	8	9	6	10	6	7	6	6	8	6	5	5	5	7	9	10	8	8	9	9	5	10	5	7	7	7	8	8	10	8	5	6	8	10	8	7	6	7	10	8	8	8	5	6	7	10	9	8
8	5	7	5	6	5	8	9	9	8	5	10	9	5	9	9	8	6	7	6	10	10	7	8	7	10	7	7	10	7	6	10	7	7	7	10	7	9	8	9	5	8	8	5	5	6	6	5	6	8
5	6	5	8	6	8	10	9	9	9	9	6	6	6	8	5	10	6	6	7	9	6	9	8	7	9	9	6	9	6	8	7	6	8	8	6	10	6	7	9	9	5	5	9	5	9	5	9	6	10
5	9	6	7	5	10	7	8	8	7	7	5	10	8	7	8	7	7	5	7	7	8	8	7	5	6	9	5	5	8	6	5	5	10	5	8	10	6	9	10	9	10	5	6	7	7	7	9	7	6
5	7	7	9	8	5	5	6	5	5	10	6	9	5	10	6	8	7	5	6	10	9	6	9	5	6	10	9	9	8	7	7	8	9	10	7	8	6	10	9	6	7	5	6	10	8	5	9	9	8
6	5	8	8	5	10	8	10	8	5	9	7	8	9	9	8	5	6	6	5	5	8	5	8	10	6	9	6	7	8	6	8	10	10	7	7	10	8	6	6	7	6	8	8	8	5	6	7	6	9
10	8	7	6	8	10	9	9	8	5	5	6	10	8	10	9	7	5	7	5	10	8	5	6	8	7	6	5	9	8	10	5	9	7	8	9	10	5	8	8	10	8	10	7	6	7	6	7	10	10
10	7	8	7	9	5	10	6	5	9	10	10	9	6	5	10	5	7	9	10	6	6	7	7	10	5	8	7	8	5	5	7	5	10	7	6	6	7	10	6	10	9	9	8	6	5	10	7	10	7
9	7	8	9	9	5	9	5	10	8	6	5	10	5	5	6	6	10	8	9	7	5	6	7	10	5	5	7	10	8	10	8	6	5	7	6	9	9	8	9	5	10	9	8	8	5	9	6	7	5
10	10	6	10	8	10	10	10	8	8	5	7	8	6	9	10	10	9	7	10	7	10	5	5	8	5	9	6	8	9	5	5	9	5	7	9	9	5	8	10	7	6	10	5	6	5	6	10	5	7
5	8	10	7	7	7	7	6	9	6	7	9	5	9	10	5	8	7	7	5	6	5	5	6	10	5	6	6	9	10	7	7	6	8	9	8	7	7	6	10	9	9	8	5	9	6	9	8	8	6
5	10	8	9	9	10	5	10	5	8	6	10	7	7	9	6	6	5	8	6	10	7	9	6	5	8	8	10	6	8	10	10	8	7	7	6	5	9	8	7	6	5	8	9	8	6	9	9	7	6
5	5	8	7	10	6	10	10	9	8	6	5	9	9	10	5	8	8	5	10	6	9	10	7	7	10	10	9	10	7	8	6	5	9	7	5	10	10	8	5	6	6	5	6	8	9	6	7	5	7
6	10	10	6	7	6	8	6	8	10	6	8	8	10	9	9	9	7	8	6	7	6	5	6	9	9	9	8	9	7	9	6	10	8	5	8	10	8	7	5	10	10	8	6	6	8	10	5	6	10
7	8	6	9	10	9	10	5	10	9	9	10	6	6	9	9	10	6	6	9	9	5	8	8	8	7	10	10	10	10	5	9	8	7	10	10	10	7	5	10	6	5	10	5	9	10	5	9	7	7
6	7	5	5	10	10	9	9	10	6	10	8	10	8	8	8	8	6	6	7	10	8	6	8	7	8	10	5	7	9	7	8	9	8	9	8	10	9	6	9	8	9	6	6	10	5	8	6	9	9
7	6	10	7	7	6	8	5	7	10	9	9	5	5	8	8	10	7	7	6	10	5	5	10	7	10	8	6	7	8	9	5	7	10	7	9	8	6	8	6	7	5	8	8	9	7	9	8	10	6
10	5	5	10	6	7	7	5	8	5	10	5	8	5	6	7	5	9	6	7	6	6	6	8	8	8	8	10	8	7	8	8	10	6	10	5	6	9	7	10	7	9	7	10	5	5	7	10	6	5
9	9	7	9	5	8	10	10	9	7	10	8	5	5	7	6	9	7	5	6	6	8	7	9	8	10	8	8	5	8	9	6	7	6	8	10	8	6	8	9	10	10	5	8	5	5	6	10	5	7
10	10	8	10	5	7	5	7	9	10	5	7	5	5	5	10	9	10	8	5	5	10	9	8	5	5	6	10	8	5	8	5	5	9	7	10	8	6	8	8	10	10	9	7	10	7	9	7	10	7
10	8	6	7	8	7	6	5	7	10	10	9	7	6	6	6	8	10	7	10	5	10	8	9	6	6	9	5	9	6	10	9	9	8	8	10	7	10	6	5	10	10	10	7	5	9	5	9	7	5
7	10	5	6	9	8	9	5	7	5	8	9	6	7	8	7	5	9	5	8	6	10	7	8	6	9	8	7	6	8	6	9	10	7	8	6	7	6	7	8	7	10	8	5	8	10	9	9	7	6
9	10	5	6	6	9	5	8	6	5	8	10	10	10	5	5	8	9	8	10	5	5	7	5	5	5	8	8	7	7	8	9	6	7	10	5	6	8	6	7	9	9	6	10	7	6	8	8	10	8
6	7	7	7	5	9	6	9	8	7	7	9	10	8	8	9	8	5	6	10	5	6	7	10	5	5	8	8	10	7	6	10	6	9	10	8	7	10	9	9	7	5	10	7	10	8	7	7	5	10
10	6	10	6	9	10	7	7	8	9	5	8	7	5	10	10	7	6	6	8	6	10	7	8	7	10	10	8	7	7	9	10	5	10	6	9	10	9	7	5	6	7	9	8	5	8	6	9	10	6
7	8	9	10	6	9	10	6	7	8	6	9	9	6	10	6	6	7	9	6	9	7	7	6	7	10	5	8	9	6	7	10	7	7	9	6	5	5	9	5	8	7	7	8	6	5	7	9	6	5
8	5	10	7	8	7	8	6	5	7	5	8	9	10	10	7	10	10	9	6	9	5	8	10	10	9	5	6	10	5	6	7	9	6	8	9	6	10	9	9	8	5	8	8	5	8	9	5	10	10
7	5	6	6	5	8	5	7	6	6	9	5	10	9	6	9	9	5	7	8	10	9	9	8	7	5	8	9	5	6	6	10	5	9	9	9	6	10	8	5	10	8	8	6	5	5	8	5	7	5
9	5	5	5	6	8	10	6	9	6	10	8	9	6	9	6	6	9	9	5	5	8	7	8	8	7	9	6	10	10	5	8	10	9	6	7	7	5	8	5	6	6	8	6	7	9	8	7	8	10
8	7	10	8	8	10	7	6	10	7	10	7	8	6	6	7	5	6	8	6	10	5	10	8	8	9	6	8	10	7	5	7	10	9	8	10	10	6	10	8	7	7	10	8	8	8	8	9	7	10
9	9	8	9	7	9	9	9	7	7	6	7	10	10	5	9	10	9	5	5	6	9	8	5	6	9	5	10	6	8	9	8	5	9	6	7	6	7	10	7	10	10	9	8	8	6	5	8	8	6
6	5	7	5	9	10	10	9	5	8	6	7	7	8	6	6	9	5	5	7	7	7	7	10	7	6	5	5	7	6	7	10	5	7	8	6	7	9	8	6	6	8	9	8	9	7	8	8	5	7];

price = [21858	12775	35983	11001	44408	39002	41865	47161	44802	16474	22082	27325	13415	38332	28488	26179	43923	25976	10540	33788	19265	10588	24753	44874	10887	13075	19675	28988	11350	25468	11491	19299	41844	22537	17205	42728	26350	10071	15212	32210	32094	21121	26205	32188	17324	35921	13857	26759	15905	48009];

OrdCost = [7	6	5	6	6	7	7	4	5	8	6	5	8	5	4	6	3	6	6	6	6	5	8	8	5	6	4	8	7	6	4	7	7	7	7	5	6	4	4	4	3	5	5	4	7	3	8	8	4	8];

TransCost = [5	4	12	3	14	10	13	12	11	7	11	13	7	7	5	1	14	8	6	13	4	7	11	15	10	5	13	5	15	4	4	12	13	15	10	9	8	4	14	15	3	4	5	6	13	10	8	14	2	1];

distance = [975	909	555	350	614	222	39	213	179	793	524	971	716	911	488	623	975	587	93	372	304	790	35	356	445	592	678	338	352	439	757	84	18	374	118	348	822	741	600	47	192	608	529	167	115	834	952	64	438	236];

CarbonCost = [5	1	2	3	5	2	5	1	5	3	2	4	3	3	2	4	3	2	1	2	3	1	4	5	1	3	1	3	4	2	3	5	5	5	5	2	4	3	5	5	3	1	1	1	2	2	5	3	5	5];


Budget = 2000000*i;
Ccap = 20000*i*max(distance);
OT = 0; %OT = order time
WIC = [5	1	5	4	4	5	3	3	5	5	4	2	1	5	3	3	3	4	1	2	3	4	4	3	5	3	3	3	5	4	3	3	4	3	4	3	5	5	3	5	3	5	2	2	2	4	5	5	3	5]; % warehouse inventory cost
TIC =2*WIC; %transport inventory cost
PenaltyCost = 20000; % penalty cost per day
alpha=0.01;

Demand = [1710	2839	1471	1522	2945	2206	1005	1811	1066	1881	2519	1842	1848	1166	2024	2700	2933	1751	2027	1222	2460	2577	1088	2651	1089	1775	2236	1163	1124	1306	2355	1219	1278	2272	1734	2162	1237	2456	2520	1424	2412	2981	2755	2044	2619	2376	1834	2483	2191	2430];
WarehouseCap = [1033	1918	1412	1053	1901	2112	2494	1750	1760	1799	1581	1559	1682	2264	2019	1318	1517	1795	2322	2467	1029	2258	1666	1820	2021	1067	2449	1133	1480	1877	2491	1403	1447	2064	1379	2316	1745	1633	1407	1355	1396	2163	2130	2144	2448	1232	1979	2014	1368	1245]; 
LeadTime = [3	2	5	4	3	5	4	1	4	3	1	4	1	1	3	1	5	2	4	5	1	5	3	2	4	5	5	2	5	4	1	3	1	2	2	5	2	3	5	1	3	4	4	3	3	2	4	5	4	1];
Deadline = max(LeadTime); %deadline for delivering items to the customer
DelayProb = [0.120513025604957	0.0324914720161125	0.198292958321374	0.0410741262191134	0.137697476999164	0.0926274511970490	0.0170528170762422	0.0933457553996114	0.145516313672268	0.150482877430044	0.0854209453232643	0.183233007769568	0.120462237556441	0.0772596902138462	0.171549043001288	0.0100028209039239	0.147382523994940	0.116515770140936	0.104284271572496	0.0436652347709885	0.170088093583128	0.136927068193937	0.171120739815843	0.0655532974362831	0.141479509297331	0.164057051996244	0.140668904385849	0.197051474293529	0.0122240529846174	0.133128406103016	0.0809944297888197	0.109755224397609	0.0483723902423514	0.168320697476624	0.0575364163489693	0.103427292098054	0.0482625628537105	0.127494270668661	0.183636432457754	0.0120334711274896	0.164242670464578	0.167922528921197	0.0125776081568076	0.130430144901125	0.166632250603403	0.148096186907600	0.194953321050316	0.130624838032485	0.0906092977970427	0.0826928052564969]; 
DelayTime = [3	1	5	5	1	1	4	2	2	2	1	2	4	5	3	5	4	1	2	2	2	2	4	1	5	5	4	4	4	5	1	5	1	2	2	3	2	2	5	3	2	1	4	5	1	3	5	5	3	1];


save data

%fitness= ProcureCost*Demand + OrdCost*Demand + TransCost*distance*Demand
%+ CarbonCost*distance*Demand + DelayPeriod*DelayCost*Demand

%algorithm's parameter setting
data=load('data.mat');

popsize = 100;
maxiter=5000/popsize;

pc=0.7; %pc=probability of crossover
ncross=round(popsize*pc); % ncross = number of crossover

pm=0.05;  %pm=probability of mutation
nmut=round(popsize*pm); % nmut = number of mutation

pi=1; %pi=probability of immunization
nimmune=round(popsize*pi); % nmut = number of immunization


emp.s=[]; %s = solution or selected suppliers
emp.TSP=[]; %Total selling price
emp.TOC=[]; %Total ordering cost
emp.TPC=[]; %TPC = total procurement cost
emp.TTC=[]; %Total transportation cost
emp.TCC=[]; %TCC = tatal carbon cost
emp.TWIC=[]; %Total warehouse inventory cost
emp.TTIC=[]; %Total transport inventory cost
emp.TPeC=[]; %Total penalty cost for missing deadline fo delay in delivery
emp.fit=[]; %fit = fitness

pop=repmat(emp,popsize,1); %pop= population

tic


for w = 1:popsize
  
    pop(w).s = randi([1,j],1,j);
    pop(w)=fitness_Supplier_Selection(pop(w),data);
    
end

% [value,index]=max([pop.fit]);
% gpop=pop(index); %gpop=great population= best population

[~,index]=sort([pop.fit],'descend');

pop=pop(index);
best_pop = pop(1);  %best individual of the population
worst_pop=pop(popsize); %worst individual of the population



for iter=1:maxiter
    
    %Genetic algorithm
    
    crosspop=repmat(emp,ncross,1);
    
    for n=1:2:ncross
        random_sample = randperm(popsize,3); % selection
        
        fitness_matrix_of_random_sample=[pop(random_sample(1)).fit; pop(random_sample(2)).fit; pop(random_sample(3)).fit];
        
        [~,I]=mink(fitness_matrix_of_random_sample, 2); % I is an index that returns the two most minimum value from fitness_matrix
        
        if ismember(I,[1 2])
            I=[random_sample(1); random_sample(2)];
        end
        
        if ismember(I,[2 3])
            I=[random_sample(2); random_sample(3)];
        end
        
        if ismember(I,[3 1])
            I=[random_sample(3); random_sample(1)];
        end
        
        
        p1=pop(I(1)).s; %p1= parent 1
        p2=pop(I(2)).s; %p2= parent 2
        
        j=randi([1 i-1]);
        
        o1=[p1(1:j) p2(j+1:end)]; % o1 = child 1
        o2=[p2(1:j) p1(j+1:end)]; % o1 = child 1
        
        crosspop(n).s=o1;
        crosspop(n)=fitness_Supplier_Selection(crosspop(n),data);
        
        
        if rand<pm
            mutpop=repmat(emp,1,1);
            s=crosspop(n).s;
            mutpop(1)=crosspop(n);
            
            j1=randi([1 i-1]);
            j2=randi([j1+1 i]);
            
            nj1=s(j1);
            nj2=s(j2);
            
            s(j1)=nj2;
            s(j2)=nj1;
            
            mutpop(1).s=s;
            mutpop(1)=fitness_Supplier_Selection(mutpop(1),data);
            
           
            %update population
            if mutpop.fit < pop(popsize).fit
                pop(popsize)=mutpop;
            end
        end
        
        % update population
        
        if crosspop(n).fit < pop(popsize).fit
            pop(popsize)=crosspop(n);
        end
        
        
        crosspop(n+1).s=o2;
        crosspop(n+1)=fitness_Supplier_Selection(crosspop(n+1),data);
                
        
        if rand<pm
            s=crosspop(n+1).s;
            mutpop(1)=crosspop(n+1);
            
            j1=randi([1 i-1]);
            j2=randi([j1+1 i]);
            
            nj1=s(j1);
            nj2=s(j2);
            
            s(j1)=nj2;
            s(j2)=nj1;
            
            mutpop(1).s=s;
            mutpop(1)=fitness_Supplier_Selection(mutpop(1),data);
                        
        end
        
        
        
        % update population
        if crosspop(n+1).fit < pop(popsize).fit
            pop(popsize)=crosspop(n+1);
        end
        
       % Immune Algorithm
        for w=1:popsize
            
            if rand <pi
                s=pop(w).s;
                immunepop=repmat(emp,1,1);
                
                RandomNo = sort(randi([2,i-1],1,2));
                immune_s = [s(1:RandomNo(1)-1) fliplr(s(RandomNo(1):RandomNo(2))) s(RandomNo(2)+1:i)];
                immunepop(1).s = immune_s;
                immunepop(1)=fitness_Supplier_Selection(immunepop(1),data);
                                
                if immunepop(1).fit < pop(popsize).fit
                    pop(popsize) = immunepop(1);
                end
                
            end
            
        end
        
    end
end

[~,index]=sort([pop.fit],'descend');
pop=pop(index);
best_pop = pop(1)  %best individual of the population

toc


