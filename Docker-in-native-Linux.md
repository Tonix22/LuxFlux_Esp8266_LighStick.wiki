## Run the container in Linux

**CHECK** Docker is running, to run docker copy the following command.
`sudo service docker start`

Let's give permission to serial port in linux

`sudo chmod -R 777 /dev/ttyUSB0`

#### USB-PORT WITH SOCKET 3333

`sudo docker run -it --mount src="$(pwd)",target=/home/esp/LuxFlux_Esp8266_LighStick,type=bind -p 3333:3333 --device=/dev/ttyUSB0 tonix22/esp8266-idf`

#### DOCKER ONLY
`sudo docker run -it --mount src="$(pwd)",target=/home/esp/LuxFlux_Esp8266_LighStick tonix22/esp8266-idf`