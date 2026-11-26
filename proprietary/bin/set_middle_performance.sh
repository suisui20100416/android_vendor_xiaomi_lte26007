echo 2 > /sys/devices/platform/mali.0/perf_level
echo 40000 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/timer_rate
echo 50000 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/timer_slack
echo 40000 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/min_sample_time
echo 1 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/above_hispeed_delay
echo 90 > /sys/devices/system/cpu/cpu0/cpufreq/interactive/target_loads
