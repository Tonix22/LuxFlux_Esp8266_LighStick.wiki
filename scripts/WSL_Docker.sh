#!/bin/sh
cd LuxFlux_Esp8266_LighStick
#echo $PWD
sudo service docker start
x=$1
echo "Iniciando ttyS$x"

sudo chmod -R 777 /dev/ttyS$x
sudo docker run -it --mount src="$(pwd)",target=/home/esp/LuxFlux_Esp8266_LighStick,type=bind --device=/dev/ttyS$x tonix22/esp8266-idf