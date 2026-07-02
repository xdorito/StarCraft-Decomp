// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.debug.$DShapeType extends hl.Enum {

  dynamic function TransformedBounds(_: h3d.MatrixImpl): other {
    return TransformedBounds(reg0, reg1);
  }

  dynamic function Bounds(): other {
    return Bounds(reg0);
  }

  dynamic function Vector(_: h3d.VectorImpl, _: other): other {
    return Vector(reg0, reg1, reg2);
  }

  dynamic function Sphere(_: Float, _: other): other {
    return Sphere(reg0, reg1, reg2);
  }

  dynamic function Line(_: h3d.VectorImpl): other {
    return Line(reg0, reg1);
  }

  dynamic function Circle(_: Float): other {
    return Circle(reg0, reg1);
  }

  dynamic function CircleUp(_: h3d.VectorImpl, _: Float): other {
    return CircleUp(reg0, reg1, reg2);
  }

  dynamic function FlightPath(_: other): other {
    return FlightPath(reg0, reg1);
  }

  dynamic function Box(_: Float): other {
    return Box(reg0, reg1);
  }
}

