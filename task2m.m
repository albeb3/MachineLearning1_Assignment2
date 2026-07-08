%%%%%%%%%%%%%  TASK_2 FIT A LINEAR REGRESSION MODEL %%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% One-dimensional problem without intercept on the Turkish stock exchange 
% data
x=turk(:,1);
t=turk(:,2);
summ_numeratore=sum(x.*t);
summ_denominatore=sum(power(x,2));
coeffang=summ_numeratore/summ_denominatore;
x0=min(x);
xend=max(x);
xi= x0 : 0.01 : xend;
y=0+coeffang*xi;
figure(1); hold on;
title('Daily variation in Stock Exchange Index over 2010');
xlabel('Standard and Poor’s 500 return index');
ylabel('MSCI European index');
grid on;
plot(x,t,'x')
plot(xi,y) 
hold off
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Compare graphically the solution obtained on different random subsets 
% (10%) of the whole data set
%scegliere sottoinsiemi di dati contigui in modo randomico per apprezzare
%le differenze date dalla contiguità dei dati

dimension_subset_percent=0.10;
numero_di_matrici=1/dimension_subset_percent;
element_subset=round(height(turk)*dimension_subset_percent*0.1)*10;
allIndices = randperm(height(turk)-element_subset);
for i=1:numero_di_matrici
    randomSubset = allIndices(1,i);
    turk_subset=turk(randomSubset:randomSubset+element_subset, : );
   
   
    x0=min(turk_subset(:,1));
    xend=max(turk_subset(:,1));
    x=turk_subset(:,1);
    t=turk_subset(:,2);
    summ_numeratore=sum(x.*t);
    summ_denominatore=sum(power(x,2));
    coeffang=summ_numeratore/summ_denominatore;

    xi=linspace(x0,xend,element_subset);
    y=0+coeffang*x;
    figure(2); 
    subplot(3,4,i);hold on;grid on;
    title([num2str(i)  ' : angle coefficient:'  num2str(coeffang)]);
    xlabel('Standard and Poor’s 500 return index'); ylabel('MSCI European index');
    plot(x,t,'x');
    plot(x,y);
end
annotation('textbox', [0.5, 0.95, 0.1, 0.03], 'String', 'Daily variation in Stock Exchange Index over 2010', 'EdgeColor', 'none', 'HorizontalAlignment', 'center', 'FitBoxToText','on','FontSize', 14);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% One-dimensional problem with intercept on the Motor Trends car data, 
% using columns mpg and weight

num_data=height(m);
x0=min(m(:,end));
xend=max(m(:,end));

weight_mean=sum(m(:,end))/num_data;
mpg_mean=sum(m(:,1))/num_data;

summ_numerator=sum((m(:,end)-weight_mean).*(m(:,1)-mpg_mean));
summ_denominator=sum(power((m(:,end)-weight_mean),2));
slope=summ_numerator/summ_denominator;

q0=mpg_mean-slope*weight_mean;
y=q0+slope*m(:,end);

figure(3); hold on;
title(' Motor Trends survey: Car mpg as a function of weight');
xlabel('Car weight (libs/1000)'); ylabel('Fuel efficiency (miles-per-gallon)');
grid on;
plot(m(:,end),m(:,1),'x')
plot(m(:,end),y) 
hold off
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Multi-dimensional problem on the complete MTcars data, using all four
% columns (predict mpg with the other three columns)

ones_coloumn=ones(height(m),1);
X=[ones_coloumn,m];
target=X(:,2);
X=X(:,[1 3 4 5]);
w=inv(X'*X)*X'*target;
y=X*w;
mse = mean((y - target).^2);
disp(['Mean Squared Error: ', num2str(mse)]);

    
a=y-target;
disp('difference between model and target:');disp(a);
