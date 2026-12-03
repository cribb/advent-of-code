
data = readlines("input_data.txt");

% convert matrix to boolean matrix
data = cellfun(@(x)strrep(x,'.','0'),data,"UniformOutput",false);
data = cellfun(@(x)strrep(x,"#","1"),data,"UniformOutput",false);
data = cellfun(@(x)num2cell(char(x)), data,"UniformOutput",false);
data = vertcat(data{:});
data = cellfun(@(x)logical(str2double(x)),data,"UniformOutput",false);
data = cell2mat(data);

% data = ones(7);

total = 0;

for N = 2:size(data,1)
    for shift = 0:N-1-1 %-1 offset -1 non-overlapped kernels
    % for N = 7:7
        kernel = mkkernel(N, shift);
        count = scour(kernel, data);
        total = total + count;
    end
end
fprintf("The total count is: %i\n", total)

function count = scour(kernel, data)
% res = conv2(data, kernel, "same");
    % stride = 1;
    
    K = size(kernel,1);
    D = size(data,1);
    loc_list = [1:D-K+1];
    count = 0;
    for m = loc_list
        for n = loc_list
            mask = zeros(size(data));
            mask(m:m+K-1,n:n+K-1) = kernel;
            
            matches = double(data) .* mask;
            if floor(sum(matches,"all")/4 ) > 0
                count = count + 1;
            end
        end
    end
    fprintf("count for %i kernel-size: %i\n", K, count);
end

function kernel = mkkernel(N,shift)
    % N = kernel size
    kernel = zeros(N);    
    % kernel([1 N N^2-N+1 N^2]) = 1;
    kernel(1+shift,1) = 1;
    kernel(N,1+shift) = 1;
    kernel(1,N-shift) = 1;
    kernel(N-shift,N) = 1;
    kernel = logical(kernel);    
end

