## OVERALL SYNCHRONIZATION OPERATION

1. For the light stick, that you are aware already has the light pattern, start the synchronization process by pressing the button 4 times until you see the flashing blue light pattern.

2. For the light stick to which the information will be transmitted press the button for 3 seconds until you see the same flashing blue light pattern.

3. Once the communication has started you will see a fade blue light pattern.

4. After the communication ends the light pattern will stop.

5. The light stick will reset and the synchronized pattern will start.

<p align="center">
[[images/insertimage.png | height = 200px]]
</p>

## CHUNK STRUCTURE

The structure of the chunks works in such a way that you can individually modify each RGB pixel. Pixels can have either individually one color or be in a set of other pixels of the same colour (RGB).  If there are for example 4 pixels red and 4 green, we have two groups, with different RGB. Such a way of expressing the format may be the following:
<p align="center">
[[images/chunk1.png | height = 50px]]
</p>                             

However, the structure above can consume a lot of memory and it is easy to make mistakes, so compression by repeat number is proposed.

<p align="center">
[[images/chunk2.png | height = 50px]]
</p>                             

<p align="center">
  [[images/ledchunkexample.png | height = 70px]]
</p>

## SERVER-CLIENT COMMUNICATION
<p align="center">
  [[images/diagram_tcpqueue.png | height = 700px]]
</p>

[[images/diagram1.jpg | height = 200px]]

[[images/diagram2.jpg | height = 200px]]

[[images/diagram3.jpg | height = 200px]]

[[images/code1.png | height = 100px]]

[[images/code2.png | height = 100px]]

[[images/code3.png | height = 50px]]

[[images/ledstrip.png | height = 70px]]
