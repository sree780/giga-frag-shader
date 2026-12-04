#version 300 es

#ifdef GL_FRAGMENT_PRECISION_HIGH
precision highp float;
#else
precision mediump float;
#endif


uniform vec2 resolution;
uniform mat3 rotationMatrix;

out vec4 FragColor;

const vec3 vpoint = vec3(0.0,0.0,-2.0); //vanishing point

bool check(vec2 p, vec3 vertices[4]){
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


vec3 getNormal(vec3 quad[4]){
  return normalize(cross(quad[0] - quad[1], quad[1] - quad[3]));
  }


float pFactor(vec3 vertex){ //perspective scale factor
  return (dot(vpoint-vertex, vpoint)/length(vpoint));
  }


float getZ(vec2 p, vec3 vertices[4]) {
    vec3 a = vertices[0];
    vec3 normal = getNormal(vertices);

    return clamp(
        a.z - (normal.x * (p.x - a.x) +
               normal.y * (p.y - a.y)) / normal.z,
        -1.0, 1.0
    );
}


float getLight(vec3 source, vec3 normal){ 
  return (clamp(dot(normalize(source),normal),0.0,1.0));
  }


void main(void) {

  //light locations
  vec3 light1 = vec3(-1.0,-1.0,-1.0);
  vec3 light2 = vec3(1.0,1.0,0.0);
  vec3 light3 = vec3(-1.0,-1.0,1.0);

  //color of cube
  vec4 color1 = vec4(0.2, 0.1, 0.8, 1.0);

  //vertices
  float ratio = resolution.x/resolution.y;
    vec3 front[4] = vec3[4](
    vec3(-0.25,  0.25,  0.25),
    vec3( 0.25,  0.25,  0.25),
    vec3( 0.25, -0.25,  0.25),
    vec3(-0.25, -0.25,  0.25)
    );

    vec3 back[4] = vec3[4](
    vec3(-0.25,  0.25, -0.25),
    vec3( 0.25,  0.25, -0.25),
    vec3( 0.25, -0.25, -0.25),
    vec3(-0.25, -0.25, -0.25)
    );

    vec3 right[4] = vec3[4](
    vec3( 0.25,  0.25,  0.25),
    vec3( 0.25,  0.25, -0.25),
    vec3( 0.25, -0.25, -0.25),
    vec3( 0.25, -0.25,  0.25)
    );

    vec3 left[4] = vec3[4](
    vec3(-0.25,  0.25,  0.25),
    vec3(-0.25,  0.25, -0.25),
    vec3(-0.25, -0.25, -0.25),
    vec3(-0.25, -0.25,  0.25)
    );

    vec3 top[4] = vec3[4](
    vec3(-0.25,  0.25,  0.25),
    vec3( 0.25,  0.25,  0.25),
    vec3( 0.25,  0.25, -0.25),
    vec3(-0.25,  0.25, -0.25)
    );

    vec3 bottom[4] = vec3[4](
    vec3(-0.25, -0.25,  0.25),
    vec3( 0.25, -0.25,  0.25),
    vec3( 0.25, -0.25, -0.25),
    vec3(-0.25, -0.25, -0.25)
    );


    // rotation and perspective
  for (int i=0; i<4; i++){
    front[i]  = front[i]  * rotationMatrix;
    front[i] *= pFactor(front[i]);
    back[i]   = back[i]   * rotationMatrix;
    back[i] *=pFactor(back[i]);
    right[i]  = right[i]  * rotationMatrix;
    right[i] *=pFactor(right[i]);
    left[i]   = left[i]   * rotationMatrix;
    left[i] *=pFactor(left[i]);
    top[i]    = top[i]    * rotationMatrix;
    top[i] *= pFactor(top[i]);
    bottom[i] = bottom[i] * rotationMatrix;
    bottom[i] *= pFactor(bottom[i]);
    }

  // fragment's position on screen
  vec2 pos;
  pos[0] = 2.0*gl_FragCoord.x/resolution.x -1.0;
  pos[1] = (2.0*gl_FragCoord.y/resolution.y -1.0)/ratio;


  if (!(check(pos, front) || check(pos, back) || check(pos, right) ||
    check(pos, left) || check(pos, top) || check(pos, bottom))) {
    FragColor = vec4(0.0,0.0,0.0,1.0);
    return;
    

  float l1;
  float l2;
  float l3;
  float z = -2.0;


//z check + light value
if (check(pos, front)) {
    if (z < getZ(pos, front)) {
        z = getZ(pos, front);
        vec3 normal = getNormal(front);
        l1 = getLight(light1, normal);
        l2 = getLight(light2, normal);
        l3 = getLight(light3, normal);
    }
}

if (check(pos, back)) {
    if (z < getZ(pos, back)) {
        z = getZ(pos, back);
        vec3 normal = getNormal(back);
        l1 = getLight(light1, normal);
        l2 = getLight(light2, normal);
        l3 = getLight(light3, normal);
    }
}

if (check(pos, right)) {
    if (z < getZ(pos, right)) {
        z = getZ(pos, right);
        vec3 normal = getNormal(right);
        l1 = getLight(light1,normal);
        l2 = getLight(light2, normal);
        l3 = getLight(light3, normal);
    }
}

if (check(pos, left)) {
    if (z < getZ(pos, left)) {
        z = getZ(pos, left);
        vec3 normal = getNormal(left);
        l1 = getLight(light1, normal);
        l2 = getLight(light2, normal);
        l3 = getLight(light3, normal);
    }
}

if (check(pos, top)) {
    if (z < getZ(pos, top)) {
        z = getZ(pos, top);
        vec3 normal = getNormal(top);
        l1 = getLight(light1, normal);
        l2 = getLight(light2, normal);
        l3 = getLight(light3, normal);
    }
}

if (check(pos, bottom)) {
    if (z < getZ(pos, bottom)) {
        z = getZ(pos, bottom);
        vec3 normal = getNormal(bottom);
        l1 = getLight(light1, normal);
        l2 = getLight(light2, normal);
        l3 = getLight(light3, normal);
    }
}

	float depth = (l1+l2+l3);

	FragColor = vec4(color.x*depth, color.y*depth, color.z*depth, 1.0);
}