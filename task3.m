% Script MATLAB for Linear regression assignment
% Alberto Bono



%%%%%%%%%%%%%  TASK_3 TEST REGRESSION MODEL %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

dimension_subset_percent_=0.05;
element_subset=round(height(turk)*dimension_subset_percent_*0.1)*10;
%allIndices = randperm(height(t)-element_subset);
values_objective=zeros(element_subset,1);
values_coeffang=zeros(element_subset,1);

for j=1:1000
    allIndices = randperm(height(turk)-element_subset);
   % randomSubset = allIndices(1,1);
    data = turk(allIndices(1):allIndices(1) + element_subset - 1, :);
    x=data(:,1);
    t=data(:,2);
    summ_numeratore=sum(x.*t);
    summ_denominator=sum(power(x,2));
    coeffang=summ_numeratore/summ_denominator;
    x0=min(x);
    xend=max(x);
    xi=linspace(x0,xend,element_subset);
    y=0+coeffang*xi;

    diff_target_model=y'-t;
   % values_coeffang(j)=coeffang;
    objective=sum(diff_target_model.^2)/element_subset;
    values_objective(j)=objective;
end
%asciss_w= linspace(val_min_w,val_max_w,90);
disp(['Value of objective for ' num2str(5 + 90 * (i - 1)) '% of the Data: ' num2str(objective)]);          

intervalli=min(values_objective):5.8000e-05:max(values_coeffang)

figure(5); 
% Crea l'istogramma
histogram(values_objective, 'BinLimits', [min(values_objective), max(values_objective)],'NumBins', 10);

% Personalizza il grafico (titolo, etichette degli assi, ecc.)
title('Istogramma dei dati');
xlabel('Valori');
ylabel('Frequenza');

% Mostra l'istogramma
grid on; % Mostra una griglia
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
dimension_subset_percent_=0.95;
element_subset=round(height(turk)*dimension_subset_percent_*0.1)*10;
values_objective=zeros(element_subset,1);

for j=1:100000
    allIndices = randperm(height(turk)-element_subset);
   % randomSubset = allIndices(1,1);
    data = turk(allIndices(1):allIndices(1) + element_subset - 1, :);
    x=data(:,1);
    t=data(:,2);
    summ_numeratore=sum(x.*t);
    summ_denominator=sum(power(x,2));
    coeffang=summ_numeratore/summ_denominator;
    x0=min(x);
    xend=max(x);
    xi=linspace(x0,xend,element_subset);
    y=0+coeffang*xi;

    diff_target_model=y'-t;
   % values_coeffang(j)=coeffang;
    objective=sum(diff_target_model.^2)/element_subset;
    values_objective(j)=objective;
end
%asciss_w= linspace(val_min_w,val_max_w,90);
disp(['Value of objective for ' num2str(5 + 90 * (i - 1)) '% of the Data: ' num2str(objective)]);          


figure(6); 
% Crea l'istogramma
histogram(values_objective, 'BinLimits', [min(values_objective), max(values_objective)],'NumBins', 10);
% Personalizza il grafico (titolo, etichette degli assi, ecc.)
title('Istogramma dei dati');
xlabel('Valori');
ylabel('Frequenza');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%