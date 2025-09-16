clc; close all; clear all;
tic

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Load data %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

for q = 1:9
    s = ['load E:\Total_Deap_signals\s0' int2str(q) ];eval (s);
for qq = 1:40
for j = 1:32
    y1 = data(qq,j,:);
    y2(1:8064,j) = y1(:);
end
A1 = ROI_def4(y2);

s = ['w1_' int2str(q) '(' int2str(qq) ' ,:)= A1;'];eval (s);
end
q
end

% % for q = 10:32
for q = 10:32
    s = ['load E:\Total_Deap_signals\s' int2str(q) ];eval (s);
for qq = 1:40
for j = 1:32
    y1 = data(qq,j,:);
    y2(1:8064,j) = y1(:);
end
A1 = ROI_def4(y2);

s = ['w1_' int2str(q) '(' int2str(qq) ' ,:)= A1;'];eval (s);
end
q
end

o=1;
for q = 1:32
s = ['w1_T(o:o+39,:) = w1_' int2str(q) ';'];eval (s);
o=o+40;
end
toc
save w1_T w1_T