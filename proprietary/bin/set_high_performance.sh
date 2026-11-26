echo 3 > /sys/devices/platform/mali.0/perf_level
echo 25000 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/timer_rate
echo 80000 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/timer_slack
echo 80000 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/min_sample_time
echo 20000 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/above_hispeed_delay
echo 80 799500:85 1199250:90 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/target_loads
