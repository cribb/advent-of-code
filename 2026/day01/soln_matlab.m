format long g

data = csvread("input_data.csv");
bins = [min(data):max(data)+1];
[hc, val] = histc(data, bins);
A = [hc(:), bins(:)];
B = sortrows(A, -1);
soln1 = prod(B([1:3],2));
disp(soln1)

idx0 = (B(:,1) == 0);
B(idx0,:) = [];
soln2 = prod(B([end-2:end],2));
disp(soln2)

