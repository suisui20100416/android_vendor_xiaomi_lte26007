#!/system/bin/sh

GPS_CONFIG_FOLDER=/data/etc/
GPS_CONFIG_FILE=/data/etc/glconfig.xml
AGPS_CONFIG_FILE=/data/etc/gps.conf
GPS_BAK_FILE=/system/etc/glconfig.xml
AGPS_BAK_FILE=/system/etc/gps.conf

if [ ! -d $GPS_CONFIG_FOLDER ]; then
mkdir $GPS_CONFIG_FOLDER
fi
chown system.system $GPS_CONFIG_FOLDER

if [ ! -f $GPS_CONFIG_FILE ]; then
cp $GPS_BAK_FILE $GPS_CONFIG_FILE
fi

if [ ! -s $GPS_CONFIG_FILE ]; then
rm -f $GPS_CONFIG_FILE
cp $GPS_BAK_FILE $GPS_CONFIG_FILE
fi
chown system.system $GPS_CONFIG_FILE
chmod 0664 $GPS_CONFIG_FILE

if [ ! -f $AGPS_CONFIG_FILE ]; then
cp /system/etc/gps.conf $AGPS_CONFIG_FILE
fi
chown system.system $AGPS_CONFIG_FILE
chmod 0664 $AGPS_CONFIG_FILE

GPS_CFG_TIME=`busybox stat -c %Y $GPS_CONFIG_FILE`
AGPS_CFG_TIME=`busybox stat -c %Y $AGPS_CONFIG_FILE`
GPS_BAK_TIME=`busybox stat -c %Y $GPS_BAK_FILE`
AGPS_BAK_TIME=`busybox stat -c %Y $AGPS_BAK_FILE`

if [ $GPS_BAK_TIME -gt $GPS_CFG_TIME ]; then
rm -f $GPS_CONFIG_FILE
cp $GPS_BAK_FILE $GPS_CONFIG_FILE
chown system.system $GPS_CONFIG_FILE
chmod 0664 $GPS_CONFIG_FILE
fi

if [ $AGPS_BAK_TIME -gt $AGPS_CFG_TIME ]; then
rm -f $AGPS_CONFIG_FILE
cp $AGPS_BAK_FILE $AGPS_CONFIG_FILE
chown system.system $AGPS_CONFIG_FILE
chmod 0664 $AGPS_CONFIG_FILE
fi
