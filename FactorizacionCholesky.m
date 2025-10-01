%%Analisis Numerico Matricial en Matlab
% En este script se desarrolla un programa para calcular la
% descomposicion Cholesky de una matriz simetrica.
%La factorización de Cholesky descompone una matriz simétrica definida
% positiva (como A) en el producto de una matriz triangular inferior (L)
% y su transpuesta (L^T), es decir, A = L * L^T. Esta descomposición es única
% y siempre existe para estas matrices, siendo especialmente útil para resolver
% sistemas de ecuaciones lineales de manera eficiente y se utiliza también en 
% simulaciones financieras y en el método de Monte Carlo
A=[10,7,8,7;7,5,6,5;8,6,10,9;7,5,9,10] %Matriz manual
%load('matrix.mat') Funcion load para archivos .mat
%readmatrix('matriz.xlsx') Funcion readmatrix para archivos .xlsx y .csv
b=[32;23;33;31]
R=chol(A) %R es la matriz triangular superior por defecto, es decir, B^t
%R'==chol(An 'lower') %R' es B, matriz triangular inferior
L=R'
L=chol(A,"lower")
%R es distinta de R', de hecho A=R'*R
L\b %solucion del sistema triangular inferior
u=L'\(L\b) %solucion