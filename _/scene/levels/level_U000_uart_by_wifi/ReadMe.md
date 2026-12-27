**Required Hardware: Micro:Bit and ESP32-S3-WROOM-1**

For the first levels, we'll assume you have a Micro:Bit at home. This will make it easier to follow the exercises and understand the basics.   
Once we've covered the fundamentals of the Micro:Bit, I'll assume you're interested in taking things further and have an ESP32-S3-WROOM-1 ready for the next exercises.   
The concepts and logic apply to almost any microcontroller, since UART is an industry-standard communication protocol.    

-------

I learned to code by playing my beginner games ;)

Congratulations!

You now want to practise what you've learned in real life.

Easy! We can simply build hardware that uses UART communication.

However, Bluetooth is a pain in the ass to add to a Godot project, especially when you want it to be multiplatform.

So, you'll need to create a Wi-Fi UDP bridge between your hardware and the workshop projects.

**Possible solutions:**
- Use a cable with TTL communication.
- Use an HC-05/HC-06 with Classic Bluetooth.
- Add a UDP server to your Raspberry Pi Pico.
- Add a UDP server to your ESP32-S3.

**My favourite solution:**

Create a portable, battery-powered ESP32-S3 that acts as a bidirectional bridge, with a level shifter to connect to whatever hardware is in front of it.

In the future, I'll try to create tutorials covering all these options.

Choose the one that best fits your skill level and budget.

In the end, all you need to do is send UDP packets to an mDNS hostname or static IP address and receive UDP packets on an open port.

That's all there is to it for this exercise.
