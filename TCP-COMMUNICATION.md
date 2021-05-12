## OVERALL SYNCHRONIZATION OPERATION

1. For the light stick, that you are aware already has the light pattern, start the synchronization process by pressing the button 4 times until you see the flashing blue light pattern.

2. For the light stick to which the information will be transmitted press the button for 3 seconds until you see the same flashing blue light pattern.

3. Once the communication has started you will see a fade blue light pattern.

4. After the communication ends the light pattern will stop.

5. The light stick will reset and the synchronized pattern will start.


## CHUNK STRUCTURE

The structure of the chunks works in such a way that you can individually modify each RGB pixel. Pixels can have either individually one color or be in a set of other pixels of the same colour (RGB).  If there are for example 4 pixels red and 4 green, we have two groups, with different RGB. Such a way of expressing the format may be the following:
<p align="center">
[[images/chunk1.png | height = 50px]]
</p>                             

However, the structure above can consume a lot of memory and it is easy to make mistakes, so compression by repeat number is proposed. Note: The number of pixels must not exceed the total number of LEDs available on the ledstrip.

<p align="center">
[[images/chunk2.png | height = 50px]]
</p>                             

<p align="center">
  [[images/ledchunkexample.png | height = 70px]]
</p>

## FRAME STRUCTURE

Each set of groups has a duration. Remember that the group set paints the LED. Therefore we call that micro scene a "frame", which has a duration of time, that is, we increase one more dimension which we will call frame. 
<p align="center">
[[images/code1.png | height = 100px]]
</p>

<p align="center">
[[images/code2.png | height = 100px]]
</p>

Finally, all frames are accommodated in a linked list which is of variable size. To move to the next item in the bound list, the frame time is read, and a delay of that amount of time occurs, then a new frame is read, and so on. When the list is finished, it is re-read from the Head in the list. 

<p align="center">
[[images/code3.png | height = 50px]]
</p>

## SYNCHRONIZATION
Since the esp8266 microcontroller has a Wifi module, ip-based communication protocols can be used, the most basic structure called sockets will be used, through the lwip library made for embedded systems. 

The logic to deploy is based on a server-client relationship, where the client asks the server for data to download it. The server should only be downloading info if it is by an android app or PC apps. The android app writes directly to a server file so that the server can modify its sequence in a certain MENU. If you want to update the other drumstick is through sync.


<p align="center">
[[images/diagram3.jpg | height = 300px]]
[[images/diagram1.jpg | height = 300px]]
</p>

Such a connection is made through TCP over port 3333. Remember that the server does not have to know the client address as it accepts any entry of any ip 0.0.0.0. On the other hand, the server address is the same since it is presented as a Wifi router, therefore its ip will be that of the default gateway 192.168.X.1 

In order to validate this operation, the following test design was performed, which involves generating RGB by means of a python script to generate chunks. 
These are then sent to the PC simulating a server, and the micro downloads them in the form of a client.
<p align="center">
[[images/diagram2.jpg | height = 200px]]
</p>

The next step is to move the micro from the client to the server, so that you can synchronize another drumstick that is in client mode, passing in its obtained RGB colour sequence. 

## TCP SERVER-CLIENT COMMUNIATION

<p align="center">
[[images/server_client_com.png | height = 1000px]]
</p>

## SERVER-CLIENT AND LIGHT QUEUE COMMUNIATION
<p align="center">
  [[images/diagram_tcpqueue.png | height = 700px]]
</p>

