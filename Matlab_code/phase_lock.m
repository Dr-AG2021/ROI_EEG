function me = phase_lock(data)
[nc, nt] = size( data );

    hd = hilbert(data);
    phs = angle(hd);
    
plv = zeros(nt,nt);  
for i = 1:nt
    for j = i:nt
        phase_sig1 = phs(:,i);
        phase_sig2 = phs(:,j);
        % compute PLV
        e = exp(1i*(phase_sig1 - phase_sig2));
        qq=abs(mean(e));
        plv(i,j) = qq;
    end
end
for i = 1:nt
    plv(i,i)=0;
end
mq = find(plv==0);
plv(mq)=[];
me = mean(plv);