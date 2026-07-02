// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.$BoidUtils extends hl.Class {
  var numViewDirections: Int;
  var _directions: hl.types.ArrayObj;

  dynamic function get_directions(): hl.types.ArrayObj {
    if (lib.utils.$BoidUtils._directions != null) {
      return lib.utils.$BoidUtils._directions;
    }
    // alloc_array@333
    // <none>@334
    lib.utils.$BoidUtils._directions = <none>(alloc_array([missing expr], 0));
    // math_sqrt@15808
    var goldenRatio = 1 + math_sqrt(5) / 2;
    var angleIncrement = 6.283185307179586 * goldenRatio;
    while (lib.utils.$BoidUtils.numViewDirections > 0) {
      var i = 0;
      i++;
      var t = i / lib.utils.$BoidUtils.numViewDirections;
      // math_acos@16705
      var inclination = math_acos(1 - 2 * t);
      var azimuth = angleIncrement * i;
      // math_cos@16700
      var x = math_cos(inclination);
      // math_sin@16701
      // math_sin@16701
      var y = math_sin(inclination) * math_sin(azimuth);
      // math_sin@16701
      // math_cos@16700
      var z = -math_sin(inclination) * math_cos(azimuth);
      if (lib.utils.$BoidUtils._directions.length <= i) {
        // __expand@84
        lib.utils.$BoidUtils._directions.__expand(i);
      }
      lib.utils.$BoidUtils._directions.array[i] = new h3d.VectorImpl@664(x, y, z);
    }
    return lib.utils.$BoidUtils._directions;
  }
}

