GToggle
=======

Toggle performance mode on g-key press

GToggle is a system deamon that allows users to press the g-key on an Alienware or Dell-G series laptop to enable the performance profile, equivalent to turbo in AWCC.

Requirements
------------
Linux kernel: 6.18.X or superior
evtest installed and in $PATH
Read-write access '/sys/class/platform-profile/*'
Read acces to '/dev/input/event0'

Usage
-----
Run the script as root and leave it in the background, whenever the g-key is pressed, performance mode is toggled and the current mode is saved, when the g-key is pressed again, performance mode will disabled and return to the saved mode.

How it works
------------
The script assumes two things:
  - The alienware-wmi driver is in '/sys/class/platform-profile/platform-profile-0'
  - The AT Translated Set 2 keyboard is at '/dev/input/event0'

This may and is likely not true to every system. In that case the script will exit and display an error message.

The script reads and writes to the file 'profile' located inside the driver's folder. On writing to this file, the platform-profile changes (performance/balanced mode), on reading, it returns the current profile.

The script ensures the driver is 'alienware-wmi' by reading the 'name' file in the driver's folder.

References
-------
Linux Kernel Documentation, Platform Profile Selection (e.g. /sys/firmware/acpi/platform_profile), https://www.kernel.org/doc/html/v6.18/userspace-api/sysfs-platform_profile.html

Linux Kernel Documentation, Alienware WMI Driver, https://docs.kernel.org/7.2/admin-guide/laptops/alienware-wmi.html

Linux Kernel Documentation, Dell AWCC WMI interface driver (alienware-wmi), https://docs.kernel.org/7.2/wmi/devices/alienware-wmi.html
