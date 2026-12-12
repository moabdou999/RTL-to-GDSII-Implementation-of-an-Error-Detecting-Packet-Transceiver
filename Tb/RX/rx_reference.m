function rx_reference()
    clear rx_fsm;
    fi = fopen('test_vectors.txt','r');
    assert(fi ~= -1,'Cannot open test_vectors.txt');
    ci = onCleanup(@() fclose(fi));
    fo = fopen('expected.txt','w');
    assert(fo ~= -1,'Cannot open expected.txt');
    co = onCleanup(@() fclose(fo));
    cycle = 0;
    while true
        line = fgetl(fi);
        if ~ischar(line), break; end
        line = strtrim(line);
        if isempty(line), continue; end
        t = regexp(line,'^([01])\s+([01]{15})$','tokens','once');
        assert(~isempty(t),'Invalid input vector');
        rst_n = str2double(t{1});
        word = t{2}-'0';
        cycle = cycle+1;
        assert(cycle~=1 || rst_n==0,'First vector must assert reset');
        [s,e,state,d,v,err] = rx_model(rst_n,word);
        fprintf(fo,'%d %s %d %d %s %d %d\n',cycle,sprintf('%d',s),e,state,sprintf('%d',d),v,err);
    end
    assert(cycle>0,'Empty stimulus file');
    fprintf('Generated expected.txt: %d cycles\n',cycle);
end
