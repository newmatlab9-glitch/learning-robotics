% calculate RMS and average value 
V_rms=sqrt(mean(output_voltage.^2));
V_avg=mean(output_voltage);
I_rms=sqrt(mean(load_current.^2));
I_avg=mean(load_current);
V_in_rms= sqrt(mean(input_voltage.^2));
%display result
fprintf('===FULL WAVE RECTIFIER ANALYSIS ==\n');
fprintf('RMS Output Voltage :%.3f V\n',V_avg);
fprintf('Avearge Output Voltage : %.3f V \n',V_avg);
fprintf('RMMS Load Current: %.3f A\n ', I_rms);
fprintf('Average Load Current: %.3f A\n', I_avg);
fprintf('RMS Input Voltage: %.3f V\n', V_in_rms);
%calculate performance parameters
ripple_factor=sqrt((V_rms/V_avg)^2-1);
form_factor=V_rms/V_avg;
rectification_efficiency=(V_avg * I_avg)/(V_in_rms * I_rms)*100;
fprintf('/n=== PERFORMANCE PARAMETER ===\n');
fprintf('Ripple Factor: %.3f\n', ripple_factor);
fprintf('Form Factor: %.3f\n', form_factor); 
fprintf('Rectification Efficiency: %.2f%%\n', rectification_efficiency);
%compare with theoritical value 

V_m = max(input_voltage); % Peak input voltage
V_dc_theoretical = 2 * V_m / pi;
V_rms_theoretical = V_m / sqrt(2);
fprintf('\n=== THEORETICAL VS SIMULATED ===\n');
fprintf('Theoretical V_dc: %.3f V\n', V_dc_theoretical);
fprintf('Simulated V_dc: %.3f V\n', V_avg);
fprintf('Error: %.2f%%\n', abs((V_avg - V_dc_theoretical)/V_dc_theoretical)*100);




