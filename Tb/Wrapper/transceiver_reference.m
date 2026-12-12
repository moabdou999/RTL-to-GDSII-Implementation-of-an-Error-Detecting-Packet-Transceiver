function transceiver_reference()

    clear transceiver_fsm;

    fi = fopen('test_vectors.txt','r');
    assert(fi ~= -1,'Cannot open test_vectors.txt');
    ci = onCleanup(@() fclose(fi));

    fo = fopen('expected.txt','w');
    assert(fo ~= -1,'Cannot create expected.txt');
    co = onCleanup(@() fclose(fo));

    cycle = 0;

    while true

        line = fgetl(fi);

        if ~ischar(line)
            break;
        end

        line = strtrim(line);

        if isempty(line)
            continue;
        end

        t = regexp(line,'^([01])\s+([01])\s+([01]{11})$', ...
                   'tokens','once');

        assert(~isempty(t),'Invalid input vector');

        rst_n = str2double(t{1});
        tx_start = str2double(t{2});
        tx_data = bin2dec(t{3});

        cycle = cycle + 1;

        assert(cycle ~= 1 || rst_n == 0, ...
               'First vector must assert reset');

        [link,busy,data,valid,err,txs,rxs] = ...
            transceiver_fsm(rst_n,tx_start,tx_data);

        fprintf(fo,'%d %s %d %s %d %d %d %d\n', ...
            cycle, ...
            dec2bin(link,15), ...
            busy, ...
            dec2bin(data,11), ...
            valid,err,txs,rxs);

    end

    assert(cycle > 0,'Empty stimulus file');

    fprintf('Generated expected.txt: %d cycles\n',cycle);

end
