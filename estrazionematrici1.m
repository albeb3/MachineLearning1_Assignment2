% Script MATLAB for Linear regression assignment
% Alberto Bono

clc;
clear;
close all;
turkish=readtable("turkish-se-SP500vsMSCI.csv");
mtcars=readtable("mtcarsdata-4features.csv");
turk=table2array(turkish);
m=table2array(mtcars(2:end,2:end));
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%