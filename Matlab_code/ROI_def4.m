function y = ROI_def4(x)

    Ar1 = [1:5,7]; % Left Frontal& Right Frontal
 
    
    Ar3 = [17,18,20:22,25]; % Left Central& Right Central

    
    Ar5 = [9,11:14]; % Left Temporal& Right Temporal
  
    
    Ar7 = [26,27,29,31,32]; % Left Pareito-occipital& Right Pareito-occipital
   
    A1 = x(:,Ar1);

    A3 = x(:,Ar3);

    A5 = x(:,Ar5);

    A7 = x(:,Ar7);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %% PLV Calculation
    p1 = phase_lock(A1);

    p3 = phase_lock(A3);

    p5 = phase_lock(A5);

    p7 = phase_lock(A7);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    %% MI Calculation
    m1 = MI_t(A1);

    m3 = MI_t(A3);

    m5 = MI_t(A5);

    m7 = MI_t(A7);

    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    y=[p1,p3,p5,p7,m1,m3,m5,m7];
    