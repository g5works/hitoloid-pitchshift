function o = takestft(sample, countpercell) %sample is the sample data, cellcount is the number of stft cells, ratio is the amount of "current" data vs the amount of "future" data

    length = size(sample);
    length = length(1);
    num_cells = ceil(length/countpercell)*2;
    pad_length = (num_cells/2) * countpercell;
   
    inter = zeros(pad_length, 1);
    inter(1:length) = sample;

    kick_size = countpercell/2;

    %original signal is now padded.
    
    %create the matrix for our windowed chunks.
    o = zeros(countpercell, num_cells);

    w = zeros(countpercell, 1);
    for s = 1:countpercell
        n = s-1;
        w(s, 1) = 1-cos((2/countpercell)*pi*n);
    end

    for s = 1:num_cells-1
           n = s-1;
           k = (kick_size*n)+1;
           e = k+countpercell-1;
           o(:, s) = inter(k:e, 1);
           o(:, s) = o(:,s).*w;
           o(:, s) = fft(o(:, s));
    end   


end
