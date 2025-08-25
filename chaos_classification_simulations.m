clear all;

tmp1=dlmread('pc2_stoc_forced.txt');
%tmp2=dlmread('pc1_unforced.txt');


ens=100;



cutoff = 0.99;
stationarity_test = '';
denoising_algorithm = 'schreiber'; %default schreiber, options include ma, wavelet
gaussian_transform = 0;
surrogate_algorithm = 'AAFT'; %default aaft_cpp, options includes IAAFT2, FT, CSS, AAFT, CPP
downsampling_method = 'downsample';%deault downsample, other option: fouda
sigma = 0.5 ; 

K_stoc=zeros(ens,1);
%K_unforced=zeros(ens,1);

for i=1:100
    i
    y1=tmp1(:,i);
    %y2=tmp2(:,i);

    output1 = chaos(y1(:),cutoff,stationarity_test,denoising_algorithm,...
        gaussian_transform,surrogate_algorithm,downsampling_method,sigma);

    %output2 = chaos(y2(:),cutoff,stationarity_test,denoising_algorithm,...
    %    gaussian_transform,surrogate_algorithm,downsampling_method,sigma);
    
    K_stoc(i,1)=output1.K;
    %K_unforced(i,1)=output2.K;
end

writematrix(K_stoc, 'K_stoc2.txt'); 
%writematrix(K_unforced, 'K_unforced.txt'); 

%K_unforced_avg=mean(K_unforced);
K_stoc_avg=mean(K_stoc);