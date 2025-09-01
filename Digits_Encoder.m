function DTMF = Digits_Encoder()
    Fs = 8000; % Sampling frequency
    mark = 0.065;
    space = 0.065;
    symbols = ['1', '2', '3'; '4', '5', '6'; '7', '8', '9'; '*', '0', '#'];
    Fl = [697, 770, 852, 941];
    Fh = [1209, 1336, 1477];
    
    DTMF = []; % Initialize DTMF output
    
    phone_number = input('Please enter a 10-digit phone number: ', 's'); % Ask for a 10-digit phone number
    phone_number = strrep(phone_number, ' ', '');
    if length(phone_number) ~= 10 % Check the length of the inputted digits
        error('Please enter a 10-digit phone number.');
    end
    
    i_space = 0:1/Fs:space; % Generate the zeros (space) within 0.065s
    space = zeros(1, length(i_space));

    % Generate DTMF tones for each digit and insert spaces
    for digit = phone_number
        ismember(digit, symbols)
            [i, j] = find(symbols == digit);
            
            t = 0:1/Fs:mark; % Generate a DTMF tone for each digit
            tone = cos(2 * pi * Fl(i) * t) + cos(2 * pi * Fh(j) * t);

            DTMF = [DTMF, tone]; % Create multiple tone to the DTMF array

                                   
            DTMF = [DTMF, space]; % add space between tones
    end

    % Play the generated DTMF signal
    soundsc(DTMF, Fs);
    n=length(DTMF);
    F=((0:n-1)*Fs)/n;
    subplot(211)
    plot(DTMF)
    title('Waveform of the DTMF signal')
    xlabel('Smaple index n')
    ylabel('Amplitude')
    subplot(212)
    plot(F,abs(fft(DTMF)))
    title('Spectrum the DTMF signal')
    xlabel('Frequency (Hz)')
    ylabel('Magnitude')
    return;
end
