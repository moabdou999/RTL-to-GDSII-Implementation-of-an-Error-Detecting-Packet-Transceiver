function [data, syndrome, word_err] = parity_check(rx_word)

    % Convert input to row vector.
    rx_word = double(rx_word(:).');

    assert(numel(rx_word)==15 && ...
        all(ismember(rx_word,[0 1])), ...
        'Invalid codeword');

    % Extract data and received parity.
    data = rx_word(1:11);
    received_parity = rx_word(12:15);

    % Recalculate Hamming parity.
    encoded = encode(data,15,11,'hamming/binary');
    encoded = encoded(:).';

    % Calculate syndrome.
    syndrome = xor(encoded(1:4),received_parity);

    % Error detection.
    word_err = any(syndrome);

end
