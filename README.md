# giga-frag-shader
Some fragment shaders I wrote in a mobile app that runs the shader and displays the output onto your wallpaper, under some big constraints.


The fragment shader handles vertices, quad drawing, vector rotation and shading all in one. The vertex data is assigned in the shader itself. 
This had to be done because the app I was using to write and use the shader doesn't allow you to define buffers or anything outside the frag shader code. It was just a fun project.
The shader also takes in rotationMatrix of the device as a uniform mat3, real time rotation.

## App Demonstration
The app used - https://github.com/markusfisch/ShaderEditor

## Cube

<img width="236" height="420" alt="cube1" src="https://github.com/user-attachments/assets/4a027a64-fb1f-4db0-a30c-772f396f01fd" />

<img width="236" height="420" alt="cube2" src="https://github.com/user-attachments/assets/172ddc47-8476-4463-be8d-0983bfcd49d6" />


## Plane

<img width="236" height="420" alt="plane1" src="https://github.com/user-attachments/assets/b3b15fe3-87cc-4a67-a05b-2c09b2c83d02" />

<img width="236" height="420" alt="plane2" src="https://github.com/user-attachments/assets/40a8bc43-75a1-4a8a-a8c8-c96ef872196c" />

## Working

Defined vertices are rotated according to devices rotation matrix, they're also multiplied by a perspective factor, which varies scale according to how far away the point is from the vanishing point, using dot product to ignore lateral distance in distance calculation.

The position of the fragment on the [-1,1] coordinate system that the vertices exist in is found out.
Then a check for if the fragment lies within any of the morphed quads.

A series of if statements check and assign the highest z value the fragment could have if it were a part of those quads, using the getZ function. Then applies lighting values to color of the quad with the highest z value (closest to camera).

The lighting on the cube is determined by some normal calculations on the quad with where the light source is. The light sources here act as 3D directional lights (parallel rays).
The lighting on the plane is just depth shading, it measure z, then darkens fragment color accordingly.

## AI usage
Only used to reduce the repetitive work of repeated statements and defining the vertices, due to constraints within the app used. As far as my knowledge, I can't define buffers or do anything outside editing this shader.
