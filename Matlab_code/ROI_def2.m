function y = ROI_def2(x)

    Ar1 = [1:4,5,6,7,10,8,9,12,11,13,14]; % Left Frontal,Central,Temporal,Pareito-occipital
    Ar2 = [17,18,20,21,22,23,25,28,26,27,30,29,31,32]; % Right Frontal,Central,Temporal,Pareito-occipital

    A1 = x(:,Ar1);
    A2 = x(:,Ar2);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %% PLV Calculation
    p1 = phase_lock(A1);
    p2 = phase_lock(A2);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %% MI Calculation
    m1 = MI_t(A1);
    m2 = MI_t(A2);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    y=[p1,p2,m1,m2];
    