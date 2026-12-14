function o = implement_pv(bin_index, dft_size, sample_rate, deltatime, deltaphase, threshold)

    f_match = (sample_rate*bin_index)/dft_size;
    n = 0;
    k = 0;

    % iteratively check for frequency matches until we find something
    % close.
    while (n < dft_size)
        g = (deltaphase + 2*pi*n) / (2*pi*deltatime);
        diff = abs(f_match-g);
        if (diff < threshold) 
            k = g;
        end
        n = n+1;
    end
    
    o = k;

end