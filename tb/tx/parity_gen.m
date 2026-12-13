function p = parity_gen(data)
    % data: 1x11 row, MSB first [D10 ... D0]. Returns [P3 P2 P1 P0] from encode().
    persistent lut
    if isempty(lut)
        lut = build_lut();
    end
    p = lut(data * (2.^(10:-1:0)).' + 1, :);
end

function lut = build_lut()
    % encode() orders bits differently from the project, so find the ordering
    % that matches the project parity equations (for all 2048 messages).
    vals = (0:2047).';
    bits = zeros(numel(vals),11);                % column i+1 = D(i)
    for i = 0:10
        bits(:,i+1) = bitget(vals,i+1);
    end
    spec = [mod(sum(bits(:,[0 1 2 4 6 7 10]+1),2),2), ...   % P3
            mod(sum(bits(:,[2 3 4 5 7 9 10]+1),2),2), ...   % P2
            mod(sum(bits(:,[1 2 3 4 6 8 9]+1),2),2), ...    % P1
            mod(sum(bits(:,[0 1 2 3 5 7 8]+1),2),2)];       % P0

    msg_msb_first = fliplr(bits);                % [D10 ... D0]
    for lsb_first = [false true]
        msg = msg_msb_first;
        if lsb_first, msg = fliplr(msg); end
        cw = encode(msg,15,11,'hamming/binary');
        for parity_first = [true false]
            if parity_first, par = cw(:,1:4); else, par = cw(:,12:15); end
            for reversed = [false true]
                p = par;
                if reversed, p = fliplr(p); end
                if isequal(p,spec)
                    lut = p;
                    fprintf('parity_gen: encode() matches (LSB first=%d, parity first=%d, reversed=%d)\n', ...
                            lsb_first,parity_first,reversed);
                    return
                end
            end
        end
    end

    warning('encode() does not match the project parity equations; using the equations.');
    lut = spec;
end