function [data, syndrome, word_err] = parity_check(rx_word)
    rx_word = double(rx_word(:).');
    assert(numel(rx_word)==15 && all(ismember(rx_word,[0 1])), 'Invalid codeword');
    data = rx_word(1:11);
    encoded = encode(data,15,11,'hamming/binary');
    encoded = encoded(:).';
    syndrome = xor(encoded(1:4),rx_word(12:15));
    word_err = any(syndrome);
end
