function DecodedDigits = DTMF_Decoder(DTMF)
    Fs = 8000;
    n = length(DTMF); % 8000*[(mark+space)*10] 
    segmentLength = n/10; % We can find the lenght of each indeices
    DecodedDigits = '';
    for i = 1:segmentLength:n
        if i + segmentLength - 1 > n
            break; % Exit the loop if the segment extends beyond the end of the DTMF signal
        else
            segment = DTMF(i:i+segmentLength-1);

            % Compute the FFT of the segment
            F = (0:(segmentLength-1)) * Fs / segmentLength;
            spectrum = abs(fft(segment));

            % Find the dominant frequencies (peaks) in the spectrum to determine the
            % two tones
            [~, peak_indices] = findpeaks(spectrum, 'MinPeakHeight', 200);

            j = F(peak_indices(1));
            k = F(peak_indices(2));

            % Map the frequencies to the corresponding digit
            if j <= 732.59 && k <= 1270.91
                DecodedDigits = [DecodedDigits, '1'];
            elseif j <= 732.59 && k <= 1404.73
                DecodedDigits = [DecodedDigits, '2'];
            elseif j <= 732.59 && k <= 1553.04
                DecodedDigits = [DecodedDigits, '3'];
            elseif j <= 809.96 && k <= 1270.91
                DecodedDigits = [DecodedDigits, '4'];
            elseif j <= 809.96 && k <= 1404.73
                DecodedDigits = [DecodedDigits, '5'];
            elseif j <= 809.96 && k <= 1553.04
                DecodedDigits = [DecodedDigits, '6'];
            elseif j <= 895.39 && k <= 1270.91
                DecodedDigits = [DecodedDigits, '7'];
            elseif j <= 895.39 && k <= 1404.73
                DecodedDigits = [DecodedDigits, '8'];
            elseif j <= 895.39 && k <= 1553.04
                DecodedDigits = [DecodedDigits, '9'];
            elseif j > 895.40 && k <= 1270.91
                DecodedDigits = [DecodedDigits, '*'];
            elseif j > 895.40 && k <= 1404.73
                DecodedDigits = [DecodedDigits, '0'];
            elseif j > 895.40 && k <= 1553.04
                DecodedDigits = [DecodedDigits, '#'];
            end
        end
    end
end
