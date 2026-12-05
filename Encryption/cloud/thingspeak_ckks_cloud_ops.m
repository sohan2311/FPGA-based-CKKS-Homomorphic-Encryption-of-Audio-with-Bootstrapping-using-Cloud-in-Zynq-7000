readChannelID  = 3606595;
readAPIKey     = '<THINGSPEAK_INPUT_READ_API_KEY>';
writeChannelID = 3606603;
writeAPIKey    = '<THINGSPEAK_RESULT_WRITE_API_KEY>';

Q_L    = uint64(4503599627370496);
MASK26 = uint64(67108863);
MASK52 = uint64(4503599627370495);

mul52 = @(a, b) bitand( ...
    bitand(a, MASK26) * bitand(b, MASK26) + ...
    bitshift(bitand(bitand(a, MASK26) * bitshift(b, -26) + bitshift(a, -26) * bitand(b, MASK26), MASK26), 26), ...
    MASK52);

data = thingSpeakRead(readChannelID, 'Fields', [1 2 3 4], 'NumPoints', 1, 'ReadKey', readAPIKey);

C1_x = uint64(data(1));
C2_x = uint64(data(2));
C1_y = uint64(data(3));
C2_y = uint64(data(4));

C1_add = mod(C1_x + C1_y, Q_L);
C2_add = mod(C2_x + C2_y, Q_L);

D1 = mul52(C1_x, C1_y);
D2 = mod(mul52(C1_x, C2_y) + mul52(C2_x, C1_y), Q_L);
D3 = mul52(C2_x, C2_y);

fprintf('Input  : C1_x=%lu, C2_x=%lu, C1_y=%lu, C2_y=%lu\n', C1_x, C2_x, C1_y, C2_y);
fprintf('FHE.Add: C1_add=%lu, C2_add=%lu\n', C1_add, C2_add);
fprintf('FHE.Mul: D1=%lu, D2=%lu, D3=%lu\n', D1, D2, D3);

thingSpeakWrite(writeChannelID, ...
    [double(C1_add), double(C2_add), double(D1), double(D2), double(D3)], ...
    'WriteKey', writeAPIKey);
