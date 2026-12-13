function generate_vectors()
    % Writes test_vectors.txt. Columns: rst_n tx_start tx_data (11 bits binary)
    rng(1);
    patterns = [hex2dec('000') hex2dec('7FF') hex2dec('2AA') hex2dec('555') ...
                hex2dec('7EB') hex2dec('001') hex2dec('400')];
    rows = zeros(0,3);

    % Reset
    rows = add(rows,0,0,0);
    rows = add(rows,0,0,0);
    for i = 1:10
        rows = add(rows,0,randi([0 1]),randi([0 2047]));
    end
    rows = add(rows,1,0,0);

    % No start, random data
    for i = 1:10
        rows = add(rows,1,0,randi([0 2047]));
    end

    % Normal packets (payload cycle: data changes, start still high)
    for p = patterns
        rows = add(rows,1,0,p);
        rows = add(rows,1,1,p);
        rows = add(rows,1,1,bitxor(p,2047));
        rows = add(rows,1,0,0);
    end

    % Start falls in the middle, then back-to-back
    for p = patterns
        rows = add(rows,1,1,p);
        rows = add(rows,1,0,p);
        rows = add(rows,1,1,p);
        rows = add(rows,1,0,p);
        rows = add(rows,1,0,0);
    end

    % Start held high
    for i = 1:8
        rows = add(rows,1,1,randi([0 2047]));
    end
    rows = add(rows,1,0,0);
    rows = add(rows,1,0,0);

    % Reset during header and during payload
    rows = add(rows,1,1,hex2dec('123'));
    rows = add(rows,0,0,0);
    rows = add(rows,1,1,hex2dec('456'));
    rows = add(rows,1,0,0);
    rows = add(rows,0,1,hex2dec('456'));
    rows = add(rows,1,0,0);
    rows = add(rows,1,0,0);

    % All 2048 payload values
    for d = 0:2047
        rows = add(rows,1,1,d);
        rows = add(rows,1,0,0);
    end

    % Random, reset about 10% of the time
    for i = 1:3000
        rows = add(rows,rand > 0.1,randi([0 1]),randi([0 2047]));
    end

    fid = fopen('test_vectors.txt','w');
    for i = 1:size(rows,1)
        fprintf(fid,'%d %d %s\n',rows(i,1),rows(i,2),dec2bin(rows(i,3),11));
    end
    fclose(fid);
    fprintf('Generated test_vectors.txt: %d cycles\n',size(rows,1));
end

function rows = add(rows,rst_n,tx_start,tx_data)
    rows(end+1,:) = [rst_n tx_start tx_data];
end
