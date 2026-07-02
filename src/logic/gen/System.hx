// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.$System extends hl.Class {

  dynamic function randomPointOnDisk(rng: hxd.Rand): h2d.col.PointImpl {
    // math_sqrt@15808
    var r = math_sqrt(random()) * maxR;
    var t = random() * 6.283185307179586;
    // math_cos@16700
    var x = math_cos(t) * r;
    // math_sin@16701
    var y = math_sin(t) * r;
    return new h2d.col.PointImpl@447(x, y);
  }

  dynamic function __constructor__() {}
}

// <failed to decompile class logic.gen.System>

