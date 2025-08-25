clear all;

tmp=dlmread('Vf.txt');

nens=100;

y=zeros(nens,30,14000);

for i=1:30
    [surr1, params1] = surrogate(tmp(:,i), nens, 'AAFT', 1, 1);
    y(:,i,:)=surr1(:,1:14000);
end 



%fileID1 = fopen('forcing1_surr.txt','w');
%fileID2 = fopen('forcing2_surr.txt','w');


%fprintf(fileID1,'%1.8f\n',surr1(10,:)');
%fprintf(fileID2,'%1.8f\n',surr2(10,:)');

fileID1 = fopen('Vf_stochastic_100cases2.txt','w');


fprintf(fileID1,'%1.16f\n',y(:,:,:));