 % Calculate RMS and average values
 V_rms = sqrt(mean(halfwave_Vo.^2));
% RMS output voltage
 V_avg = mean(halfwave_Vo);
% Average (DC) output voltage
 I_rms = sqrt(mean(halfwave_Is.^2));
% RMS load current
 I_avg = mean(halfwave_Is);
% Average load current

 % Display results
 fprintf('RMS Output Voltage: %.3f V\n', V_rms);
 fprintf('Average Output Voltage: %.3f V\n', V_avg);
 fprintf('RMS Load Current: %.3f A\n', I_rms);
 fprintf('Average Load Current: %.3f A\n', I_avg);

 % Calculate ripple factor
 ripple_factor = sqrt((V_rms/V_avg)^2- 1);
 fprintf(’Ripple Factor: %.3f\n’, ripple_factor);
 