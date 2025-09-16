function y = ROI_def(x)

    Ar1 = [1:4]; % Left Frontal
    Ar2 = [17,18,20,21]; % Right Frontal
    Ar3 = [5,6,7,10]; % Left Central
    Ar4 = [22,23,25,28]; % Right Central
    Ar5 = [8,9,12]; % Left Temporal
    Ar6 = [26,27,30]; % Right Temporal
    Ar7 = [11,13,14]; % Left Pareito-occipital
    Ar8 = [29,31,32];% Right Pareito-occipital
    A1 = x(:,Ar1);
    A2 = x(:,Ar2);
    A3 = x(:,Ar3);
    A4 = x(:,Ar4);
    A5 = x(:,Ar5);
    A6 = x(:,Ar6);
    A7 = x(:,Ar7);
    A8 = x(:,Ar8);
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %% PLV Calculation
    p1 = phase_lock(A1);
    p2 = phase_lock(A2);
    p3 = phase_lock(A3);
    p4 = phase_lock(A4);
    p5 = phase_lock(A5);
    p6 = phase_lock(A6);
    p7 = phase_lock(A7);
    p8 = phase_lock(A8);
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %% MI Calculation
    m1 = MI_t(A1);
    m2 = MI_t(A2);
    m3 = MI_t(A3);
    m4 = MI_t(A4);
    m5 = MI_t(A5);
    m6 = MI_t(A6);
    m7 = MI_t(A7);
    m8 = MI_t(A8);
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    y=[p1,p2,p3,p4,p5,p6,p7,p8,m1,m2,m3,m4,m5,m6,m7,m8];
    