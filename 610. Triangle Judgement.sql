select x, y, z, if(x+y>z, if(y+z>x, if(x+z>y,'Yes', 'No'), 'No'), 'No') as triangle
from triangle