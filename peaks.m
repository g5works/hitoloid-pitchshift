function o = peaks(data, min)
    clip = data;
    l = size(data);
    o = zeros(l);
    l = l(1);
    for s = 1:l
        if (data(s, 1) >= min)
            clip(s, 1) = data(s, 1);
        else
            clip(s, 1) = 0;
        end
    end


    for s = 2:l-1
        
        p = clip(s-1, 1);
        c = clip(s, 1);
        n = clip(s+1, 1);
      
        if (c > n && c > p)
            o(s) = 1;
        else 
            o(s) = 0;
        end
        
    end

    if (clip(1, 1) > clip(2, 1))
        o(1) = 1;
    else
        o(1) = 0;
    end

    if (clip(l, 1) > clip(l-1, 1))
        o(l, 1) = 1;
    else
        o(l, 1) = 0;
    end

end