#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif


uniform vec2 resolution;
uniform mat3 rotationMatrix;


bool check(vec2 p, vec3 vertices[4]){ //ray casting check
  bool inside = false;
  for (int i = 0, j = 3; i < 4; j = i++){ //iterates through adjacent points
    vec2 a = vertices[i].xy;
    vec2 b = vertices[j].xy;
    bool crosses = (a.y > p.y) != (b.y > p.y);

    if (crosses) {
      float crossingX = (b.x - a.x) * (p.y - a.y) / (b.y - a.y) + a.x;
      if (p.x < crossingX) {
        inside = !inside;
      }
    }
  }
    return inside;
  }


float getZ(vec2 p, vec3 vertices[4]){ //gets z using dot product of normal to quad with a line on the quad that contains the current fragment's x and y coords
  vec3 a = vertices[0];
  vec3 normal = cross(vertices[1] - a, vertices[2] - a);
  return a.z - (normal.x*(p.x-a.x) + normal.y*(p.y-a.y))/normal.z;
  }

vec4 color = vec4(0.2,0.2,0.8,1.0); 

void main(void) {


  float ratio = resolution.x/resolution.y;
  vec3 arr[4];
  arr[0] = vec3(-0.7, 0.7, 0.0);
  arr[1] = vec3( 0.7, 0.7, 0.0);
  arr[2] = vec3( 0.7, -0.7, 0.0);
  arr[3] = vec3(-0.7, -0.7, 0.0);


  for (int i=0; i<4; i++){
    arr[i] =(arr[i] * rotationMatrix); //rotates all vertices with rotation of phone
  }

  vec2 pos; //convert fragment position to normalized coord system ([-1,1])
  pos[0] = 2.0*gl_FragCoord.x/resolution.x -1.0;
  pos[1] = (2.0*gl_FragCoord.y/resolution.y -1.0)/ratio;
  
  float depth = getZ(pos, arr)/2.0 +0.5;

  if (check(pos, arr)){
      gl_FragColor = vec4(color.x*depth, color.y*depth, color.z*depth, 1.0);

    }
  else{
    gl_FragColor = vec4(0,0,0,1.0);
    }
  }