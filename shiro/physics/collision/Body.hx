// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.$Body extends hl.Class {

  dynamic function __constructor__(_: shiro.physics.collision.shapes.Shape) {
    this.shape = shape;
    this.position.x = 0;
    this.position.y = 0;
    this.position.z = 0;
    this.rotation.value.x = 0;
    this.rotation.value.y = 0;
    this.rotation.value.z = 0;
    this.rotation.value.w = 1;
    this.scale.x = 1;
    this.scale.y = 1;
    this.scale.z = 1;
    if (this.transformChanged) {
      this.transform._11 = 1 - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z;
      this.transform._12 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y + this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
      this.transform._13 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z - this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
      this.transform._14 = 0;
      this.transform._21 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
      this.transform._22 = 1 - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x;
      this.transform._23 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z + this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
      this.transform._24 = 0;
      this.transform._31 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z + this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
      this.transform._32 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
      this.transform._33 = 1 - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y;
      this.transform._34 = 0;
      this.transform._41 = 0;
      this.transform._42 = 0;
      this.transform._43 = 0;
      this.transform._44 = 1;
      this.transform._11 = this.transform._11 + this.position.x * this.transform._14;
      this.transform._12 = this.transform._12 + this.position.y * this.transform._14;
      this.transform._13 = this.transform._13 + this.position.z * this.transform._14;
      this.transform._21 = this.transform._21 + this.position.x * this.transform._24;
      this.transform._22 = this.transform._22 + this.position.y * this.transform._24;
      this.transform._23 = this.transform._23 + this.position.z * this.transform._24;
      this.transform._31 = this.transform._31 + this.position.x * this.transform._34;
      this.transform._32 = this.transform._32 + this.position.y * this.transform._34;
      this.transform._33 = this.transform._33 + this.position.z * this.transform._34;
      this.transform._41 = this.transform._41 + this.position.x * this.transform._44;
      this.transform._42 = this.transform._42 + this.position.y * this.transform._44;
      this.transform._43 = this.transform._43 + this.position.z * this.transform._44;
    }
    this.transform._11 = 1;
    this.transform._12 = 0;
    this.transform._13 = 0;
    this.transform._14 = 0;
    this.transform._21 = 0;
    this.transform._22 = 1;
    this.transform._23 = 0;
    this.transform._24 = 0;
    this.transform._31 = 0;
    this.transform._32 = 0;
    this.transform._33 = 1;
    this.transform._34 = 0;
    this.transform._41 = 0;
    this.transform._42 = 0;
    this.transform._43 = 0;
    this.transform._44 = 1;
    this.motionType = [unknown enum variant];
    this.collisionGroup = 1;
    this.collisionMask = -1;
    this.transformChanged = false;
  }
}

class shiro.physics.collision.Body {
  var position: other;
  var rotation: other;
  var transform: other;
  var scale: other;
  var nodeID: Int;
  var motionType: other;
  var collisionGroup: Int;
  var collisionMask: Int;
  var shape: shiro.physics.collision.shapes.Shape;
  var userData: Dynamic;
  var transformChanged: Bool;

  static function __constructor__(shape: shiro.physics.collision.Body, _: shiro.physics.collision.shapes.Shape) {
    this.shape = shape;
    this.position.x = 0;
    this.position.y = 0;
    this.position.z = 0;
    this.rotation.value.x = 0;
    this.rotation.value.y = 0;
    this.rotation.value.z = 0;
    this.rotation.value.w = 1;
    this.scale.x = 1;
    this.scale.y = 1;
    this.scale.z = 1;
    if (this.transformChanged) {
      this.transform._11 = 1 - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z;
      this.transform._12 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y + this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
      this.transform._13 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z - this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
      this.transform._14 = 0;
      this.transform._21 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
      this.transform._22 = 1 - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x;
      this.transform._23 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z + this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
      this.transform._24 = 0;
      this.transform._31 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z + this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
      this.transform._32 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
      this.transform._33 = 1 - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y;
      this.transform._34 = 0;
      this.transform._41 = 0;
      this.transform._42 = 0;
      this.transform._43 = 0;
      this.transform._44 = 1;
      this.transform._11 = this.transform._11 + this.position.x * this.transform._14;
      this.transform._12 = this.transform._12 + this.position.y * this.transform._14;
      this.transform._13 = this.transform._13 + this.position.z * this.transform._14;
      this.transform._21 = this.transform._21 + this.position.x * this.transform._24;
      this.transform._22 = this.transform._22 + this.position.y * this.transform._24;
      this.transform._23 = this.transform._23 + this.position.z * this.transform._24;
      this.transform._31 = this.transform._31 + this.position.x * this.transform._34;
      this.transform._32 = this.transform._32 + this.position.y * this.transform._34;
      this.transform._33 = this.transform._33 + this.position.z * this.transform._34;
      this.transform._41 = this.transform._41 + this.position.x * this.transform._44;
      this.transform._42 = this.transform._42 + this.position.y * this.transform._44;
      this.transform._43 = this.transform._43 + this.position.z * this.transform._44;
    }
    this.transform._11 = 1;
    this.transform._12 = 0;
    this.transform._13 = 0;
    this.transform._14 = 0;
    this.transform._21 = 0;
    this.transform._22 = 1;
    this.transform._23 = 0;
    this.transform._24 = 0;
    this.transform._31 = 0;
    this.transform._32 = 0;
    this.transform._33 = 1;
    this.transform._34 = 0;
    this.transform._41 = 0;
    this.transform._42 = 0;
    this.transform._43 = 0;
    this.transform._44 = 1;
    this.motionType = [unknown enum variant];
    this.collisionGroup = 1;
    this.collisionMask = -1;
    this.transformChanged = false;
  }

  function load(_: shiro.physics.collision.Body) {
    this.shape = b.shape;
    this.position.x = b.position.x;
    this.position.y = b.position.y;
    this.position.z = b.position.z;
    this.rotation.value.x = b.rotation.value.x;
    this.rotation.value.y = b.rotation.value.y;
    this.rotation.value.z = b.rotation.value.z;
    this.rotation.value.w = b.rotation.value.w;
    this.scale.x = b.scale.x;
    this.scale.y = b.scale.y;
    this.scale.z = b.scale.z;
    this.nodeID = b.nodeID;
    this.motionType = b.motionType;
    this.collisionGroup = b.collisionGroup;
    this.collisionMask = b.collisionMask;
    this.userData = b.userData;
    this.transformChanged = true;
  }

  function getWorldBounds(): other {
    if (this.transformChanged) {
      this.transform._11 = 1 - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z;
      this.transform._12 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y + this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
      this.transform._13 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z - this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
      this.transform._14 = 0;
      this.transform._21 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
      this.transform._22 = 1 - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x;
      this.transform._23 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z + this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
      this.transform._24 = 0;
      this.transform._31 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z + this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
      this.transform._32 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
      this.transform._33 = 1 - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y;
      this.transform._34 = 0;
      this.transform._41 = 0;
      this.transform._42 = 0;
      this.transform._43 = 0;
      this.transform._44 = 1;
      this.transform._11 = this.transform._11 + this.position.x * this.transform._14;
      this.transform._12 = this.transform._12 + this.position.y * this.transform._14;
      this.transform._13 = this.transform._13 + this.position.z * this.transform._14;
      this.transform._21 = this.transform._21 + this.position.x * this.transform._24;
      this.transform._22 = this.transform._22 + this.position.y * this.transform._24;
      this.transform._23 = this.transform._23 + this.position.z * this.transform._24;
      this.transform._31 = this.transform._31 + this.position.x * this.transform._34;
      this.transform._32 = this.transform._32 + this.position.y * this.transform._34;
      this.transform._33 = this.transform._33 + this.position.z * this.transform._34;
      this.transform._41 = this.transform._41 + this.position.x * this.transform._44;
      this.transform._42 = this.transform._42 + this.position.y * this.transform._44;
      this.transform._43 = this.transform._43 + this.position.z * this.transform._44;
    }
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.x = this.transform._41;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.y = this.transform._42;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.z = this.transform._43;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x = this.transform._41;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y = this.transform._42;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z = this.transform._43;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.x = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.x + this.transform._11 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.y = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.y + this.transform._12 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.z = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.z + this.transform._13 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x + reg46;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y + reg47;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z + reg48;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.x = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.x + this.transform._21 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.y = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.y + this.transform._22 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.z = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.z + this.transform._23 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x + reg53;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y + reg54;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z + reg55;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.x = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.x + this.transform._31 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.y = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.y + this.transform._32 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.z = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).min.z + this.transform._33 * new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.x + reg57;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.y + reg58;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z)).max.z + reg59;
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x * this.scale.x, this.shape.<field2>().min.y * this.scale.y, this.shape.<field2>().min.z * this.scale.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x * this.scale.x, this.shape.<field2>().max.y * this.scale.y, this.shape.<field2>().max.z * this.scale.z));
  }

  function setMotionType(_: other) {
    if (motionType != [unknown enum variant]) {
      if (this.shape.<field1>()) {
        // string@388
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Can't set MotionType " + string(motionType) + " for " + string(this.shape))
      }
    }
    this.motionType = motionType;
  }

  function setPosition(y: Float, z: Float, _: Float) {
    this.position.x = x;
    this.position.y = y;
    this.position.z = z;
    this.transformChanged = true;
  }

  function setRotation(ay: Float, az: Float, _: Float) {
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_cos@16700
    this.rotation.value.x = math_sin(ax * 0.5) * math_cos(ay * 0.5) * math_cos(az * 0.5) - math_cos(ax * 0.5) * math_sin(ay * 0.5) * math_sin(az * 0.5);
    this.rotation.value.y = math_cos(ax * 0.5) * math_sin(ay * 0.5) * math_cos(az * 0.5) + math_sin(ax * 0.5) * math_cos(ay * 0.5) * math_sin(az * 0.5);
    this.rotation.value.z = math_cos(ax * 0.5) * math_cos(ay * 0.5) * math_sin(az * 0.5) - math_sin(ax * 0.5) * math_sin(ay * 0.5) * math_cos(az * 0.5);
    this.rotation.value.w = math_cos(ax * 0.5) * math_cos(ay * 0.5) * math_cos(az * 0.5) + math_sin(ax * 0.5) * math_sin(ay * 0.5) * math_sin(az * 0.5);
    this.transformChanged = true;
  }

  function setScale(sy: Float, sz: Float, _: Float) {
    this.scale.x = sx;
    this.scale.y = sy;
    this.scale.z = sz;
    // string@388
    // __add__@21
    // __add__@21
    // __add__@21
  }

  function set_scale(_: other): other {
    this.scale.x = s.x;
    this.scale.y = s.y;
    this.scale.z = s.z;
    // string@388
    // __add__@21
    // __add__@21
    // __add__@21
    return this.scale;
  }

  function get_transform(): other {
    if (this.transformChanged) {
      this.transform._11 = 1 - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z;
      this.transform._12 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y + this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
      this.transform._13 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z - this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
      this.transform._14 = 0;
      this.transform._21 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.y - this.rotation.value.z + this.rotation.value.z * this.rotation.value.w;
      this.transform._22 = 1 - this.rotation.value.z + this.rotation.value.z * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x;
      this.transform._23 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z + this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
      this.transform._24 = 0;
      this.transform._31 = this.rotation.value.x + this.rotation.value.x * this.rotation.value.z + this.rotation.value.y + this.rotation.value.y * this.rotation.value.w;
      this.transform._32 = this.rotation.value.y + this.rotation.value.y * this.rotation.value.z - this.rotation.value.x + this.rotation.value.x * this.rotation.value.w;
      this.transform._33 = 1 - this.rotation.value.x + this.rotation.value.x * this.rotation.value.x - this.rotation.value.y + this.rotation.value.y * this.rotation.value.y;
      this.transform._34 = 0;
      this.transform._41 = 0;
      this.transform._42 = 0;
      this.transform._43 = 0;
      this.transform._44 = 1;
      this.transform._11 = this.transform._11 + this.position.x * this.transform._14;
      this.transform._12 = this.transform._12 + this.position.y * this.transform._14;
      this.transform._13 = this.transform._13 + this.position.z * this.transform._14;
      this.transform._21 = this.transform._21 + this.position.x * this.transform._24;
      this.transform._22 = this.transform._22 + this.position.y * this.transform._24;
      this.transform._23 = this.transform._23 + this.position.z * this.transform._24;
      this.transform._31 = this.transform._31 + this.position.x * this.transform._34;
      this.transform._32 = this.transform._32 + this.position.y * this.transform._34;
      this.transform._33 = this.transform._33 + this.position.z * this.transform._34;
      this.transform._41 = this.transform._41 + this.position.x * this.transform._44;
      this.transform._42 = this.transform._42 + this.position.y * this.transform._44;
      this.transform._43 = this.transform._43 + this.position.z * this.transform._44;
    }
    return this.transform;
  }

  function filter(_: Int): Bool {
    if (this.collisionGroup && mask != 0) {
    }
    return false;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    return "{position:" + string(this.position) + ",rotation:" + string(this.rotation) + ",nodeID:" + this.nodeID + ",collisionGroup:" + this.collisionGroup + ",collisionMask:" + this.collisionMask + ",shape:" + string(this.shape) + "}";
  }

  function __string(): hl.Bytes {
    // toString@11813
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

