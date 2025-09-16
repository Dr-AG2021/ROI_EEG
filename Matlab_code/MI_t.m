function me = MI_t(data)
[nc, nt] = size( data );
   
e = zeros(nt,nt);  
for i = 1:nt
    for j = i:nt
        phase_sig1 = data(:,i);
        phase_sig2 = data(:,j);
        % compute MI
        e(i,j) = mutualInfoDis(phase_sig1, phase_sig2);
    end
end
for i = 1:nt
    e(i,i)=0;
end
mq = find(e==0);
e(mq)=[];
me = mean(e);