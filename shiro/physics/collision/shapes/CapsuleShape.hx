// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$CapsuleShape extends hl.Class {

  dynamic function fromHeaps(position: other, rotation: other): shiro.physics.collision.shapes.CapsuleShape {
    var _this.x = capsule.a.x - capsule.b.x;
    var _this.y = capsule.a.y - capsule.b.y;
    var _this.z = capsule.a.z - capsule.b.z;
    // math_sqrt@15808
    var halfHeight = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z) * 0.5;
    var shape = new shiro.physics.collision.shapes.CapsuleShape@5683(capsule.r, halfHeight);
    var pos.x = capsule.a.x + capsule.b.x * 0.5;
    var pos.y = capsule.a.y + capsule.b.y * 0.5;
    var pos.z = capsule.a.z + capsule.b.z * 0.5;
    // math_sqrt@15808
    // math_sqrt@15808
    if (math_sqrt(0 * 0 + 0 * 0 + 1 * 1 * _this.x * 1 / math_sqrt(0) * _this.x * 1 / math_sqrt(0) + _this.y * 1 / math_sqrt(0) * _this.y * 1 / math_sqrt(0) + _this.z * 1 / math_sqrt(0) * _this.z * 1 / math_sqrt(0)) + 0 * _this.x * 1 / math_sqrt(0) + 0 * _this.y * 1 / math_sqrt(0) + 1 * _this.z * 1 / math_sqrt(0) == 0) {
      if (math_sqrt(0 * 0 + 0 * 0 + 1 * 1 * _this.x * 1 / math_sqrt(0) * _this.x * 1 / math_sqrt(0) + _this.y * 1 / math_sqrt(0) * _this.y * 1 / math_sqrt(0) + _this.z * 1 / math_sqrt(0) * _this.z * 1 / math_sqrt(0)) == 0) {
      } else {
        // math_sqrt@15808
        // math_sqrt@15808
      }
    } else {
      // math_sqrt@15808
    }
    // math_atan2@16707
    var rot.x = math_atan2(2 * reg31 * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31), 1 - 2 * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31));
    // math_asin@16706
    var rot.y = math_asin(-1);
    // math_atan2@16707
    var rot.z = math_atan2(2 * reg31 * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) + reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31), 1 - 2 * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31));
    position.x = pos.x;
    position.y = pos.y;
    position.z = pos.z;
    rotation.x = rot.x;
    rotation.y = rot.y;
    rotation.z = rot.z;
    return shape;
  }

  dynamic function __constructor__(halfHeight: Float, _: Float) {
    this.shapeType = 2;
    this.radius = radius;
    this.halfHeight = halfHeight;
  }
}

class shiro.physics.collision.shapes.CapsuleShape extends shiro.physics.collision.shapes.ConvexShape {
  var radius: Float;
  var halfHeight: Float;

  static function fromHeaps(capsule: h3d.col.Capsule, position: other, rotation: other): shiro.physics.collision.shapes.CapsuleShape {
    var _this.x = capsule.a.x - capsule.b.x;
    var _this.y = capsule.a.y - capsule.b.y;
    var _this.z = capsule.a.z - capsule.b.z;
    // math_sqrt@15808
    var halfHeight = math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z) * 0.5;
    var shape = new shiro.physics.collision.shapes.CapsuleShape@5683(capsule.r, halfHeight);
    var pos.x = capsule.a.x + capsule.b.x * 0.5;
    var pos.y = capsule.a.y + capsule.b.y * 0.5;
    var pos.z = capsule.a.z + capsule.b.z * 0.5;
    // math_sqrt@15808
    // math_sqrt@15808
    if (math_sqrt(0 * 0 + 0 * 0 + 1 * 1 * _this.x * 1 / math_sqrt(0) * _this.x * 1 / math_sqrt(0) + _this.y * 1 / math_sqrt(0) * _this.y * 1 / math_sqrt(0) + _this.z * 1 / math_sqrt(0) * _this.z * 1 / math_sqrt(0)) + 0 * _this.x * 1 / math_sqrt(0) + 0 * _this.y * 1 / math_sqrt(0) + 1 * _this.z * 1 / math_sqrt(0) == 0) {
      if (math_sqrt(0 * 0 + 0 * 0 + 1 * 1 * _this.x * 1 / math_sqrt(0) * _this.x * 1 / math_sqrt(0) + _this.y * 1 / math_sqrt(0) * _this.y * 1 / math_sqrt(0) + _this.z * 1 / math_sqrt(0) * _this.z * 1 / math_sqrt(0)) == 0) {
      } else {
        // math_sqrt@15808
        // math_sqrt@15808
      }
    } else {
      // math_sqrt@15808
    }
    // math_atan2@16707
    var rot.x = math_atan2(2 * reg31 * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31), 1 - 2 * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31));
    // math_asin@16706
    var rot.y = math_asin(-1);
    // math_atan2@16707
    var rot.z = math_atan2(2 * reg31 * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) + reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31), 1 - 2 * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * 1 / math_sqrt(reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) * reg39 * _this.z * 1 / math_sqrt(0) - 1 * _this.y * 1 / math_sqrt(0) + 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) * 1 * _this.x * 1 / math_sqrt(0) - reg37 * _this.z * 1 / math_sqrt(0) + reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) * reg37 * _this.y * 1 / math_sqrt(0) - reg39 * _this.x * 1 / math_sqrt(0) + reg31 * reg31));
    position.x = pos.x;
    position.y = pos.y;
    position.z = pos.z;
    rotation.x = rot.x;
    rotation.y = rot.y;
    rotation.z = rot.z;
    return shape;
  }

  static function __constructor__(radius: shiro.physics.collision.shapes.CapsuleShape, halfHeight: Float, _: Float) {
    this.shapeType = 2;
    this.radius = radius;
    this.halfHeight = halfHeight;
  }

  function toString(): <none> {
    return "Capsule";
  }

  function getLocalBounds(): other {
    var halfHeightWithRadius = this.halfHeight + this.radius;
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(-this.radius, -this.radius, -halfHeightWithRadius), new shiro.physics.math.Vec3Impl@1637(this.radius, this.radius, halfHeightWithRadius));
  }

  function getLocalBoundsToBuffer(_: other) {
    out.min.x = -this.radius;
    out.min.y = -this.radius;
    out.min.z = -this.halfHeight + this.radius;
    out.max.x = this.radius;
    out.max.y = this.radius;
    out.max.z = this.halfHeight + this.radius;
  }

  function getSurfaceNormal(_: other): other {
    var normal = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    // math_sqrt@15808
    normal.x = localPos.x - 0 * 1 / math_sqrt(localPos.x - 0 * localPos.x - 0 + localPos.y - 0 * localPos.y - 0 + localPos.z - this.halfHeight * localPos.z - this.halfHeight);
    normal.y = localPos.y - 0 * 1 / math_sqrt(localPos.x - 0 * localPos.x - 0 + localPos.y - 0 * localPos.y - 0 + localPos.z - this.halfHeight * localPos.z - this.halfHeight);
    normal.z = localPos.z - this.halfHeight * 1 / math_sqrt(localPos.x - 0 * localPos.x - 0 + localPos.y - 0 * localPos.y - 0 + localPos.z - this.halfHeight * localPos.z - this.halfHeight);
    // math_sqrt@15808
    normal.x = localPos.x - 0 * 1 / math_sqrt(localPos.x - 0 * localPos.x - 0 + localPos.y - 0 * localPos.y - 0 + localPos.z - -this.halfHeight * localPos.z - -this.halfHeight);
    normal.y = localPos.y - 0 * 1 / math_sqrt(localPos.x - 0 * localPos.x - 0 + localPos.y - 0 * localPos.y - 0 + localPos.z - -this.halfHeight * localPos.z - -this.halfHeight);
    normal.z = localPos.z - -this.halfHeight * 1 / math_sqrt(localPos.x - 0 * localPos.x - 0 + localPos.y - 0 * localPos.y - 0 + localPos.z - -this.halfHeight * localPos.z - -this.halfHeight);
    // math_sqrt@15808
    normal.x = localPos.x * 1 / math_sqrt(localPos.x * localPos.x + localPos.y * localPos.y + 0 * 0);
    normal.y = localPos.y * 1 / math_sqrt(localPos.x * localPos.x + localPos.y * localPos.y + 0 * 0);
    normal.z = 0 * 1 / math_sqrt(localPos.x * localPos.x + localPos.y * localPos.y + 0 * 0);
    return normal;
  }

  function raycast(scale: other, transform: other, infos: other, _: other): Bool {
    var invTransform._11 = transform._22 * transform._33 * transform._44 - transform._22 * transform._34 * transform._43 - transform._32 * transform._23 * transform._44 + transform._32 * transform._24 * transform._43 + transform._42 * transform._23 * transform._34 - transform._42 * transform._24 * transform._33;
    var invTransform._12 = -transform._12 * transform._33 * transform._44 + transform._12 * transform._34 * transform._43 + transform._32 * transform._13 * transform._44 - transform._32 * transform._14 * transform._43 - transform._42 * transform._13 * transform._34 + transform._42 * transform._14 * transform._33;
    var invTransform._13 = transform._12 * transform._23 * transform._44 - transform._12 * transform._24 * transform._43 - transform._22 * transform._13 * transform._44 + transform._22 * transform._14 * transform._43 + transform._42 * transform._13 * transform._24 - transform._42 * transform._14 * transform._23;
    var invTransform._14 = -transform._12 * transform._23 * transform._34 + transform._12 * transform._24 * transform._33 + transform._22 * transform._13 * transform._34 - transform._22 * transform._14 * transform._33 - transform._32 * transform._13 * transform._24 + transform._32 * transform._14 * transform._23;
    var invTransform._21 = -transform._21 * transform._33 * transform._44 + transform._21 * transform._34 * transform._43 + transform._31 * transform._23 * transform._44 - transform._31 * transform._24 * transform._43 - transform._41 * transform._23 * transform._34 + transform._41 * transform._24 * transform._33;
    var invTransform._22 = transform._11 * transform._33 * transform._44 - transform._11 * transform._34 * transform._43 - transform._31 * transform._13 * transform._44 + transform._31 * transform._14 * transform._43 + transform._41 * transform._13 * transform._34 - transform._41 * transform._14 * transform._33;
    var invTransform._23 = -transform._11 * transform._23 * transform._44 + transform._11 * transform._24 * transform._43 + transform._21 * transform._13 * transform._44 - transform._21 * transform._14 * transform._43 - transform._41 * transform._13 * transform._24 + transform._41 * transform._14 * transform._23;
    var invTransform._24 = transform._11 * transform._23 * transform._34 - transform._11 * transform._24 * transform._33 - transform._21 * transform._13 * transform._34 + transform._21 * transform._14 * transform._33 + transform._31 * transform._13 * transform._24 - transform._31 * transform._14 * transform._23;
    var invTransform._31 = transform._21 * transform._32 * transform._44 - transform._21 * transform._34 * transform._42 - transform._31 * transform._22 * transform._44 + transform._31 * transform._24 * transform._42 + transform._41 * transform._22 * transform._34 - transform._41 * transform._24 * transform._32;
    var invTransform._32 = -transform._11 * transform._32 * transform._44 + transform._11 * transform._34 * transform._42 + transform._31 * transform._12 * transform._44 - transform._31 * transform._14 * transform._42 - transform._41 * transform._12 * transform._34 + transform._41 * transform._14 * transform._32;
    var invTransform._33 = transform._11 * transform._22 * transform._44 - transform._11 * transform._24 * transform._42 - transform._21 * transform._12 * transform._44 + transform._21 * transform._14 * transform._42 + transform._41 * transform._12 * transform._24 - transform._41 * transform._14 * transform._22;
    var invTransform._34 = -transform._11 * transform._22 * transform._34 + transform._11 * transform._24 * transform._32 + transform._21 * transform._12 * transform._34 - transform._21 * transform._14 * transform._32 - transform._31 * transform._12 * transform._24 + transform._31 * transform._14 * transform._22;
    var invTransform._41 = -transform._21 * transform._32 * transform._43 + transform._21 * transform._33 * transform._42 + transform._31 * transform._22 * transform._43 - transform._31 * transform._23 * transform._42 - transform._41 * transform._22 * transform._33 + transform._41 * transform._23 * transform._32;
    var invTransform._42 = transform._11 * transform._32 * transform._43 - transform._11 * transform._33 * transform._42 - transform._31 * transform._12 * transform._43 + transform._31 * transform._13 * transform._42 + transform._41 * transform._12 * transform._33 - transform._41 * transform._13 * transform._32;
    var invTransform._43 = -transform._11 * transform._22 * transform._43 + transform._11 * transform._23 * transform._42 + transform._21 * transform._12 * transform._43 - transform._21 * transform._13 * transform._42 - transform._41 * transform._12 * transform._23 + transform._41 * transform._13 * transform._22;
    var invTransform._44 = transform._11 * transform._22 * transform._33 - transform._11 * transform._23 * transform._32 - transform._21 * transform._12 * transform._33 + transform._21 * transform._13 * transform._32 + transform._31 * transform._12 * transform._23 - transform._31 * transform._13 * transform._22;
    invTransform._11 = invTransform._11 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._12 = invTransform._12 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._13 = invTransform._13 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._14 = invTransform._14 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._21 = invTransform._21 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._22 = invTransform._22 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._23 = invTransform._23 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._24 = invTransform._24 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._31 = invTransform._31 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._32 = invTransform._32 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._33 = invTransform._33 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._34 = invTransform._34 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._41 = invTransform._41 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._42 = invTransform._42 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._43 = invTransform._43 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._44 = invTransform._44 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    var torigin.x = ray.origin.x * invTransform._11 + ray.origin.y * invTransform._21 + ray.origin.z * invTransform._31 + invTransform._41;
    var torigin.y = ray.origin.x * invTransform._12 + ray.origin.y * invTransform._22 + ray.origin.z * invTransform._32 + invTransform._42;
    var torigin.z = ray.origin.x * invTransform._13 + ray.origin.y * invTransform._23 + ray.origin.z * invTransform._33 + invTransform._43;
    var _this.x = ray.direction.x * invTransform._11 + ray.direction.y * invTransform._21 + ray.direction.z * invTransform._31;
    var _this.y = ray.direction.x * invTransform._12 + ray.direction.y * invTransform._22 + ray.direction.z * invTransform._32;
    var _this.z = ray.direction.x * invTransform._13 + ray.direction.y * invTransform._23 + ray.direction.z * invTransform._33;
    if (_this.x * _this.x + _this.y * _this.y + 0 * 0 == 0) {
    }
    if (2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 != 0) {
    } else {
      // math_sqrt@15808
      if (2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 + -1 * math_sqrt(2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 * 2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 - 4 * _this.x * _this.x + _this.y * _this.y + 0 * 0 * torigin.x * torigin.x + torigin.y * torigin.y + 0 * 0 - this.radius * scale.x * this.radius * scale.x) / -2 != 0) {
        if (torigin.x * torigin.x + torigin.y * torigin.y + 0 * 0 - this.radius * scale.x * this.radius * scale.x / 2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 + -1 * math_sqrt(2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 * 2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 - 4 * _this.x * _this.x + _this.y * _this.y + 0 * 0 * torigin.x * torigin.x + torigin.y * torigin.y + 0 * 0 - this.radius * scale.x * this.radius * scale.x) / -2 <= 2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 + -1 * math_sqrt(2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 * 2 * torigin.x * _this.x + torigin.y * _this.y + 0 * 0 - 4 * _this.x * _this.x + _this.y * _this.y + 0 * 0 * torigin.x * torigin.x + torigin.y * torigin.y + 0 * 0 - this.radius * scale.x * this.radius * scale.x) / -2 / _this.x * _this.x + _this.y * _this.y + 0 * 0) {
        }
      }
    }
    var fraction = if (340282347000000000000000000000000000000 == 340282347000000000000000000000000000000) {
      340282347000000000000000000000000000000;
    } else {
      fraction = 340282347000000000000000000000000000000;
      if (0 <= torigin.x - 0 * _this.x + torigin.y - 0 * _this.y + torigin.z - this.halfHeight * scale.x * _this.z * torigin.x - 0 * _this.x + torigin.y - 0 * _this.y + torigin.z - this.halfHeight * scale.x * _this.z - _this.x * _this.x + _this.y * _this.y + _this.z * _this.z * torigin.x - 0 * torigin.x - 0 + torigin.y - 0 * torigin.y - 0 + torigin.z - this.halfHeight * scale.x * torigin.z - this.halfHeight * scale.x - this.radius * scale.x * this.radius * scale.x) {
      }
      // math_sqrt@15808
      if (0 <= torigin.x + 0 * _this.x + torigin.y + 0 * _this.y + torigin.z + this.halfHeight * scale.x * _this.z * torigin.x + 0 * _this.x + torigin.y + 0 * _this.y + torigin.z + this.halfHeight * scale.x * _this.z - _this.x * _this.x + _this.y * _this.y + _this.z * _this.z * torigin.x + 0 * torigin.x + 0 + torigin.y + 0 * torigin.y + 0 + torigin.z + this.halfHeight * scale.x * torigin.z + this.halfHeight * scale.x - this.radius * scale.x * this.radius * scale.x) {
      }
      // math_sqrt@15808
      -torigin.x + 0 * _this.x + torigin.y + 0 * _this.y + torigin.z + this.halfHeight * scale.x * _this.z - math_sqrt(torigin.x + 0 * _this.x + torigin.y + 0 * _this.y + torigin.z + this.halfHeight * scale.x * _this.z * torigin.x + 0 * _this.x + torigin.y + 0 * _this.y + torigin.z + this.halfHeight * scale.x * _this.z - _this.x * _this.x + _this.y * _this.y + _this.z * _this.z * torigin.x + 0 * torigin.x + 0 + torigin.y + 0 * torigin.y + 0 + torigin.z + this.halfHeight * scale.x * torigin.z + this.halfHeight * scale.x - this.radius * scale.x * this.radius * scale.x) / _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    };
    infos.position.x = ray.origin.x + ray.direction.x * fraction;
    infos.position.y = ray.origin.y + ray.direction.y * fraction;
    infos.position.z = ray.origin.z + ray.direction.z * fraction;
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    infos.normal.x = torigin.x + _this.x * fraction * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._11 + torigin.y + _this.y * fraction * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._21 + 0 * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._31;
    infos.normal.y = torigin.x + _this.x * fraction * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._12 + torigin.y + _this.y * fraction * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._22 + 0 * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._32;
    infos.normal.z = torigin.x + _this.x * fraction * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._13 + torigin.y + _this.y * fraction * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._23 + 0 * 1 / math_sqrt(torigin.x + _this.x * fraction * torigin.x + _this.x * fraction + torigin.y + _this.y * fraction * torigin.y + _this.y * fraction + 0 * 0) * transform._33;
    infos.fraction = fraction;
    return true;
    return false;
  }

  function isScaleValid(_: other): Bool {
    if (0.000001 <= scale.x) {
      if (0.000001 <= scale.y) {
        if (0.000001 <= scale.z) {
        }
        return false;
      }
    }
    return false;
  }

  function makeScaleValid(_: other) {
    scale.x = -0.000001;
    scale.y = -0.000001;
    scale.z = -0.000001;
    scale.x = scale.x + scale.y + scale.z / 3;
    scale.y = scale.x + scale.y + scale.z / 3;
    scale.z = scale.x + scale.y + scale.z / 3;
  }

  function getSupportClass(): hl.Class {
    return shiro.physics.collision.shapes.$CapsuleSupport;
  }
}

class shiro.physics.collision.shapes.$CapsuleSupport extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@12142
    __constructor__(this);
  }
}

class shiro.physics.collision.shapes.CapsuleSupport extends shiro.physics.collision.shapes.ConvexSupport {
  var radius: Float;
  var halfHeight: Float;

  static function __constructor__(_: shiro.physics.collision.shapes.CapsuleSupport) {
    // __constructor__@12142
    __constructor__(this);
  }

  function init(scale: shiro.physics.collision.shapes.Shape, _: other) {
    var capsule = shape;
    this.radius = capsule.radius * scale.x;
    this.halfHeight = capsule.halfHeight * scale.x;
  }

  function getSupportWithMargin(out: other, _: other) {
    out.x = 0;
    out.y = 0;
    out.z = -this.halfHeight;
    // math_sqrt@15808
    var len = math_sqrt(dir.x * dir.x + dir.y * dir.y + dir.z * dir.z);
    out.x = out.x + dir.x * this.radius / len;
    out.y = out.y + dir.y * this.radius / len;
    out.z = out.z + dir.z * this.radius / len;
  }

  function getSupport(out: other, _: other) {
    out.x = 0;
    out.y = 0;
    out.z = -this.halfHeight;
  }

  function getMargin(): Float {
    return this.radius;
  }
}

