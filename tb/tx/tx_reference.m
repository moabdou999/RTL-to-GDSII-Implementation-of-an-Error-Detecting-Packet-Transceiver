function tx_reference()
    clear tx_model;
    fid = fopen('test_vectors.txt','r');
    assert(fid ~= -1,'Cannot open test_vectors.txt');
    in = textscan(fid,'%d %d %s');
    fclose(fid);
    rst = in{1};  start = in{2};  data = in{3};
    assert(~isempty(rst) && rst(1) == 0,'First vector must assert reset');

    fid = fopen('expected.txt','w');
    for cycle = 1:numel(rst)
        d = data{cycle} - '0';
        [link,busy,state] = tx_model(rst(cycle),start(cycle),d);
        fprintf(fid,'%d %s %d %d\n',cycle,sprintf('%d',link),busy,state);
    end
    fclose(fid);
    fprintf('Generated expected.txt: %d cycles\n',numel(rst));
end
