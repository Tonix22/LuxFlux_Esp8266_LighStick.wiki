## Run the container WSL

This page will help to simplify work on windows users.

1. Download this script in the home directory.

* [Script](http://raw.githubusercontent.com/wiki/Tonix22/LuxFlux_Esp8266_LighStick/scripts/WSL_Docker.sh)

If the script only show source, copy script in a text editor. In some browsers download is not supported.


Note: to go home directory only type **cd** in WSL terminal.
```
User:ANY/PATH/$ cd
User:~$cd
```

2. To make script work, clone the repository also in home directory.
```
git clone https://github.com/Tonix22/LuxFlux_Esp8266_LighStick.git
```
3. Give the necessary permission to the script
```
User:~$chmod u+x WSL_Docker.sh
```
4. To run the script you must enter a COM port number of your USB device.
You could check COM port number in the device manager. It will look something like in the image bellow.

<img src="http://www.sharpcam.co.uk/Images/Control-Panel5.jpg" alt="drawing" width="500"/>

For example , in the image the number is 5 because is COM5
```
User:~$./WSL_Docker.sh 5
```

The script will take this number and assign it to its corresponding tty in WSL. 
