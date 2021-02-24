## Docker Image for ESP8266
### 1. Install Docker

If you are on windows, open Linux WSL as admin. [InstallWSL](https://www.youtube.com/watch?v=5RTSlby-l9w) 

1.1 Install docker on linux or WSL

```
sudo apt-get update 

sudo apt-get install libltdl7 apt-transport-https ca-certificates curl gnupg-agent software-properties-common

curl -O https://download.docker.com/linux/ubuntu/dists/xenial/pool/stable/amd64/docker-ce_18.03.1~ce-0~ubuntu_amd64.deb

sudo dpkg -i docker-ce_18.03.1~ce-0~ubuntu_amd64.deb

sudo service docker start

sudo service docker status //#-->this check docker is running

sudo docker run hello-world 
```

### 2. Pull the docker container with the compiler of the project. 
`sudo docker pull tonix22/esp8266-idf:latest`

[Docker Image Repository](https://hub.docker.com/r/tonix22/esp8266-idf)

### 3.Clone the repository 

Clone the repository in your custom folder

`git clone https://github.com/Tonix22/LuxFlux_Esp8266_LighStick.git`

### 4.Run the container

**CHECK** Docker is running, to run docker copy the following command.
`sudo service docker start`

Let's give permission to serial port in linux
* if your are on windows

    /dev/ttyS3 is equivalent at COM3

    /dev/ttySX is equivalent at COMX

* In linux in general is dev/ttyUSB0

#### Windows

`sudo chmod -R 777 /dev/ttySX`

#### Linux

`sudo chmod -R 777 /dev/ttyUSB0`

Then proceed to run the docker image
#### Windows

`sudo docker run -it --mount src="$(pwd)",target=/home/esp/LuxFlux_Esp8266_LighStick,type=bind --device=/dev/ttySX tonix22/esp8266-idf`

#### Linux

`sudo docker run -it --mount src="$(pwd)",target=/home/esp/LuxFlux_Esp8266_LighStick,type=bind -p 3333:3333 --device=/dev/ttyUSB0 tonix22/esp8266-idf`

* mount : sync the git folder to the container
* target : container destination folder
* bind : for socket testing
* device : usb sharing. 

It will open a terminal with "virtual machine"/"Container", with something like that

`root@548b9e72abb3:/home/esp#`

### 5.BUILD

`$cd LuxFlux_Esp8266_LighStick/`

Adapt COM port in default serial port.

`make menu_config` 

[[images/serial_flasher.png | height = 200px]]

[[images/menuconfig.png | height = 200px]]


`make all` # compiles the code

`make flash` # flash binary file in esp8266

`make monitor` #Display log file of running code in esp8266

To exit monitor type = ctrl + }

If “make monitor”serial doesn't work go to make **menuconfig** and go to:
Component config->Common ESP-related->Uart console baud rate setup **115200**
Setup serial terminal make monitor

### 6. Edit Code

You could open VS CODE and edit folder and sources files.

For Windows there is a way to access WSL folders. 

To see the docker terminal inside your vscode run the following command

`sudo docker ps` # get the docker container id

`sudo docker exec -it [container-id] bash`
