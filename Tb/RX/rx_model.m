function [syndrome,word_err,state,rx_data,rx_valid,rx_error] = rx_model(rst_n,rx_link_in)
    [data,syndrome,word_err] = parity_check(rx_link_in);
    [rx_data,rx_valid,rx_error,state] = rx_fsm(rst_n,data,word_err);
end
