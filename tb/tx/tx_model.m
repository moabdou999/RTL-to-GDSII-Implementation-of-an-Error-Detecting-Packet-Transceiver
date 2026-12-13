function [link,busy,state] = tx_model(rst_n,tx_start,tx_data)
    % One call = one rising clock edge. Returns the outputs after that edge.
    persistent state_reg data_reg
    IDLE = 0; HEADER = 1; PAYLOAD = 2;
    HDR_DATA = dec2bin(hex2dec('7EB'),11)-'0';

    if isempty(state_reg)
        state_reg = IDLE;
        data_reg = zeros(1,11);
    end

    if ~rst_n
        state_reg = IDLE;
        data_reg = zeros(1,11);
    elseif state_reg == HEADER
        state_reg = PAYLOAD;
    elseif tx_start                     % from IDLE or PAYLOAD (back-to-back)
        state_reg = HEADER;
        data_reg = tx_data;
    else
        state_reg = IDLE;
    end

    state = state_reg;
    busy = double(state ~= IDLE);
    switch state
        case IDLE,    link = zeros(1,15);
        case HEADER,  link = [HDR_DATA parity_gen(HDR_DATA)];
        case PAYLOAD, link = [data_reg parity_gen(data_reg)];
    end
end
