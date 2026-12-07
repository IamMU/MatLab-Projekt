% =========================================================================
% Berechnet die Abstände zwischen aufeinanderfolgenden R-Zacken.
% Bildet die Differenz (diff) der R-Zacken-Indizes und rechnet diese
% über die Abtastrate in Sekunden (Tachogramm) um.
% =========================================================================
function [rr_intervals, rr_times] = calculate_rr_intervals(r_peaks_loc, fs)
    rr_intervals = diff(r_peaks_loc) / fs; % in Sekunden
    rr_times = r_peaks_loc(2:end) / fs;    % Zeitstempel in Sekunden
    rr_intervals = rr_intervals(:);
    rr_times     = rr_times(:);

    % Plausibilitätsprüfung: RR außerhalb 300-1500 ms gelten als fehlerhaft
    RR_MIN_SEC = 0.3;
    RR_MAX_SEC = 1.5;
    valid = rr_intervals >= RR_MIN_SEC & rr_intervals <= RR_MAX_SEC;
    fprintf('   -> %d von %d RR-Intervallen als unplausibel verworfen.\n', ...
        sum(~valid), numel(valid));
    rr_intervals = rr_intervals(valid);
    rr_times     = rr_times(valid);
end
