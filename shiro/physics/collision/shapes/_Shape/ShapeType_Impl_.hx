// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes._Shape.ShapeType_Impl_ {
  static var Sphere: Int;
  static var Box: Int;
  static var Capsule: Int;
  static var Cylinder: Int;
  static var ConvexHull: Int;
  static var Triangle: Int;
  static var Mesh: Int;
  static var Compound: Int;
  static var Scaled: Int;
  static var Empty: Int;
  static var ShapeCount: Int;

  static function isConvex(this: Int): Bool {
    if (6 > this) {
    }
    return false;
  }

  static function toString(this: Int): <none> {
    switch (this) {
      default:
        return "Unknown";
        return "Sphere";
        return "Box";
        return "Capsule";
        return "Cylinder";
        return "ConvexHull";
        return "Triangle";
        return "Mesh";
        return "Compound";
        return "Scaled";
        return "Empty";
    }
  }
}

