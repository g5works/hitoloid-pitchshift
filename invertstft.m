function o = invertstft(cells)
    
    
    length = size(cells);
    

    count_per_cell = length(1);
    num_cells = length(2);
    overlap = count_per_cell/2;

    o = zeros((num_cells*count_per_cell)/2, 1);

    for s=1:(num_cells-1)
        n = s-1;
        offset = overlap*n;
        g = zeros(size(o));
    
        g(offset+1:offset+count_per_cell) = real(ifft(cells(:, s)));

        o = o + g;
    end


end