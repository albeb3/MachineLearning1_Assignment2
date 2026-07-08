%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%5
% Multi-dimensional problem on the complete MTcars data, using all four
% columns (predict mpg with the other three columns)
values_objective=zeros(5,1);
values_coeffang=zeros(5,1);
for i=1:10000
    allIndices = randperm(height(m));
    ym=m( allIndices(1:5), : ) ;
    
    ones_coloumn=ones(height(ym),1);
    X=[ones_coloumn,ym];
    target=X(:,2);
    X=X(:,[1 3 4 5]);
    w=inv(X'*X)*X'*target;
    y=X*w;
   
    objective=0.5*norm(X*w)^2-w'*X'*target+0.5*norm(target)^2;

    values_objective(i)=objective;

end
figure(9); 
% Crea l'istogramma
histogram(values_objective, 10);

% Personalizza il grafico (titolo, etichette degli assi, ecc.)
%title('Istogramma of the Mean Square Error values for 1000 different data subsets');
xlabel('Objective function values ');
ylabel('Number of occurances');
% Mostra l'istogramma
grid on; % Mostra una 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

values_objective=zeros(25,1);

for i=1:10000
    allIndices = randperm(height(m));
    ym=m( allIndices(1:25), : ) ;
    
    ones_coloumn=ones(height(ym),1);
    X=[ones_coloumn,ym];
    target=X(:,2);
    X=X(:,[1 3 4 5]);
    w=inv(X'*X)*X'*target;
    
    y=X*w;
    
    objective=0.5*norm(X*w)^2-w'*X'*target+0.5*norm(target)^2;
    values_objective(i)=objective;

end
figure(11); 
% Crea l'istogramma
histogram(values_objective, 10);

% Personalizza il grafico (titolo, etichette degli assi, ecc.)
%title('Istogramma of the Mean Square Error values for 1000 different data subsets');
xlabel('Objective function values ');
ylabel('Number of occurances');
% Mostra l'istogramma
grid on; 

