## OVERALL SYNCHRONIZATION OPERATION

1. To propagate an already set pattern, start the synchronization process by pressing the button 4 times until you see a  flashing blue light.

2. For the other light stick press the button for 3 seconds to start the pattern transmission. You should be able to see the same flashing blue light.

3. Once the synchronization is started you will see a "progress bar" like pattern.

4. After the communication is done, the light pattern will stop.

5. The light stick will reset and the transmitted pattern will start.


## CHUNK STRUCTURE

The structure of the chunks works in such a way that you can individually modify each RGB LED. LEDs can have either individually one color or be in a set of other LEDs of the same colour (RGB).  If there are for example 4 LEDs red and 4 green, we have two groups, with different RGB. Such a way of expressing the format may be the following:
<p align="center">
[[images/chunk1.png | height = 50px]]
</p>                             

However, the structure above can consume a lot of memory and it is easy to make mistakes, so compression by repetition is suggested. Note: The number of LEDs must not exceed the total number available on the led strip.

<p align="center">
[[images/chunk2.png | height = 50px]]
</p>                             

<p align="center">
  [[images/ledchunkexample.png | height = 70px]]
</p>

## FRAME STRUCTURE

Each set of groups has a time length. The group sets the LED color. Therefore, each group will be called as a "frame".
<p align="center">
[[images/code1.png | height = 100px]]
</p>

<p align="center">
[[images/code2.png | height = 100px]]
</p>

Finally, all frames are accommodated in a linked list which is of variable size. To move to the next item in the list, the time frame is read, and a delay of such amount occurs, then a new frame is read and so on. Once the iteration ends, it is re-read.

<p align="center">
[[images/code3.png | height = 50px]]
</p>

## SYNCHRONIZATION
Since the esp8266 microcontroller has a WiFi module, IP-based communication protocols can be used. Through the lwip library, the sockets, the most basic structure will be used.

The deployment process is based on a server-client relationship, where the client asks the server for data to download and the server should only download info if it is via an android or PC app. The android app writes directly to a server file so that the server can modify its sequence in a certain MENU. Through sync, you can update the other lightstick.


<p align="center">
[[images/diagram3.jpg | height = 300px]]
[[images/diagram1.jpg | height = 300px]]
</p>

Such a connection is made through TCP port 3333. Keep in mind that the server does not need to know the client address as it accepts any request from any ip (0.0.0.0). On the other hand, the server address remains the same since it is presented as a WiFi router, therefore its IP will be that of the default gateway (192.168.X.1). 

## UNIT TESTING
In order to test this operation, the following test design was performed, which involves generating RGB by means of a python script to generate chunks. 
These are then sent to the PC simulating a server, and the micro downloads them in the form of a client.
<p align="center">
[[images/diagram2.jpg | height = 200px]]
</p>

The next step is to move the microcontroller from the client to the server so that you are able to synchronize another lightstick in client mode, propagating its RGB sequence. 

## TCP SERVER-CLIENT COMMUNICATION

<p align="center">
[[images/server_client_com.png | height = 1000px]]
</p>

## SERVER-CLIENT AND LIGHT QUEUE COMMUNIATION
<p align="center">
  [[images/diagram_tcpqueue.png | height = 700px]]
</p>

