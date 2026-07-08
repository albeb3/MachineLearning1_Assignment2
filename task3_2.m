
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% One-dimensional problem with intercept on the Motor Trends car data, 
% using columns mpg and weight
%%low dataset 
values_objective=zeros(1,5);
values_coeffang=zeros(1,5);
for i=1:1000
    allIndices = randperm(height(m));
    ym=m( allIndices(1:5), : ) ;
    weight_mean=sum(ym(:,end))/5;
    mpg_mean=sum(ym(:,1))/5;

    summ_numerator=sum((ym(:,end)-weight_mean).*(ym(:,1)-mpg_mean));
    summ_denominator=sum(power((ym(:,end)-weight_mean),2));
    slope=summ_numerator/summ_denominator;

    q0=mpg_mean-slope*weight_mean;
    y=q0+slope*ym(:,end);

    diff_target_model=y-ym(:,1);
    values_coeffang(i)=slope;
    objective=sum(diff_target_model.^2)/5;
    values_objective(i)=objective;
end
figure(6); 

histogram(values_objective, 10);
%title('Istogramma of the Mean Square Error values for 1000 different data subsets');
xlabel('Objective function values ');
ylabel('Number of occurances');

% Mostra l'istogramma
grid on; 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%5
%%alto dataset 

values_objective=zeros(1,25);
values_coeffang=zeros(1,25);
for i=1:1000
    allIndices = randperm(height(m));
    ym=m( allIndices(1:25), : ) ;
    weight_mean=sum(ym(:,end))/25;
    mpg_mean=sum(ym(:,1))/25;

    summ_numerator=sum((ym(:,end)-weight_mean).*(ym(:,1)-mpg_mean));
    summ_denominator=sum(power((ym(:,end)-weight_mean),2));
    slope=summ_numerator/summ_denominator;

    q0=mpg_mean-slope*weight_mean;
    y=q0+slope*ym(:,end);

    diff_target_model=y-ym(:,1);
    values_coeffang(i)=slope;
    objective=sum(diff_target_model.^2)/25;
    values_objective(i)=objective;
end

figure(7); 
% Crea l'istogramma
histogram(values_objective, 10);
% Personalizza il grafico (titolo, etichette degli assi, ecc.)
%title('Istogramma of the Mean Square Error values for 1000 different data subsets');
xlabel('Objective function values ');
ylabel('Number of occurances');
% Mostra l'istogramma
grid on; % Mostra una 

