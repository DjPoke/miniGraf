# miniGraf
 
miniGraf is a simple vectorial graphics tool for Agon series.
It is usefull to create retro images for your text adventure games.
You can even export a BASIC source code file with your graphics inside.
Push 'h' key for Help.

miniGraf is written in BBC BASIC and is under MIT licence.
[![miniGraf](screenshot1.jpg)](https://www.youtube.com/watch?v=Z0MijlmQZ1Q&ab_channel=BrunoVignoli)
[![miniGraf_demo](screenshot2.jpg)]()

While in miniGraf, type h to view help.

*) When you export a picture you've done as a BASIC file, don't forget to add this line of code before : "MODE 8:VDU 26:COLOUR 128:CLS:VDU 23,1,0:VDU 23,0,&C0,0"

*) Don't forget the image you save can be in miniGraf folder or in the root folder, depending on what commands you use to run miniGraf.
   If you use *CD miniGraf, *BBCBASIC24 and LOAD"miniGraf", RUN, the images will be saved in miniGraf's folder.


Simple example:
1) Move the graphic cursor in the middle of the screen with arrow keys an push "L" key for Line tool.
2) Move at right and push "L".
3) Move down and push "L".
4) Move left and push "L".
5) Move up to close the shape and type "L".
6) Put the cursor in the middle of the shape and type "F" for floodfill.
7) Enjoy! :)
