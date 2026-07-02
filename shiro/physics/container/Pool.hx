// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.container.$Pool_shiro_physics_collision_ShapeCast extends hl.Class {

  dynamic function __constructor__(clnew: hl.Class, _: Function) {
    this.count = 0;
    this.clnew = clnew;
    this.v0 = clnew();
    this.v1 = clnew();
    this.v2 = clnew();
    this.v3 = clnew();
  }
}

class shiro.physics.container.$Pool_shiro_physics_math_Vec3Impl extends hl.Class {

  dynamic function __constructor__(clnew: hl.Class, _: Function) {
    this.count = 0;
    this.clnew = clnew;
    this.v0 = clnew();
    this.v1 = clnew();
    this.v2 = clnew();
    this.v3 = clnew();
  }
}

class shiro.physics.container.$Pool_shiro_physics_math_MatImpl extends hl.Class {

  dynamic function __constructor__(clnew: hl.Class, _: Function) {
    this.count = 0;
    this.clnew = clnew;
    this.v0 = clnew();
    this.v1 = clnew();
    this.v2 = clnew();
    this.v3 = clnew();
  }
}

class shiro.physics.container.Pool_shiro_physics_math_Vec3Impl {
  var clnew: Function;
  var v0: other;
  var v1: other;
  var v2: other;
  var v3: other;
  var count: Int;

  static function __constructor__(cl: shiro.physics.container.Pool_shiro_physics_math_Vec3Impl, clnew: hl.Class, _: Function) {
    this.count = 0;
    this.clnew = clnew;
    this.v0 = clnew();
    this.v1 = clnew();
    this.v2 = clnew();
    this.v3 = clnew();
  }

  function get(): other {
    switch (this.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var v = this.v0;
      case 1:
        v = this.v1;
      case 2:
        v = this.v2;
      case 3:
        v = this.v3;
    }
    this.count++;
    this.count = this.count;
    return v;
  }

  function put(_: other) {
    this.count--;
    this.count = this.count;
    switch (this.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.v0 = v;
      case 1:
        this.v1 = v;
      case 2:
        this.v2 = v;
      case 3:
        this.v3 = v;
    }
  }
}

class shiro.physics.container.Pool_shiro_physics_math_MatImpl {
  var clnew: Function;
  var v0: other;
  var v1: other;
  var v2: other;
  var v3: other;
  var count: Int;

  static function __constructor__(cl: shiro.physics.container.Pool_shiro_physics_math_MatImpl, clnew: hl.Class, _: Function) {
    this.count = 0;
    this.clnew = clnew;
    this.v0 = clnew();
    this.v1 = clnew();
    this.v2 = clnew();
    this.v3 = clnew();
  }

  function get(): other {
    switch (this.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var v = this.v0;
      case 1:
        v = this.v1;
      case 2:
        v = this.v2;
      case 3:
        v = this.v3;
    }
    this.count++;
    this.count = this.count;
    return v;
  }

  function put(_: other) {
    this.count--;
    this.count = this.count;
    switch (this.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.v0 = v;
      case 1:
        this.v1 = v;
      case 2:
        this.v2 = v;
      case 3:
        this.v3 = v;
    }
  }
}

class shiro.physics.container.Pool_shiro_physics_collision_ShapeCast {
  var clnew: Function;
  var v0: other;
  var v1: other;
  var v2: other;
  var v3: other;
  var count: Int;

  static function __constructor__(cl: shiro.physics.container.Pool_shiro_physics_collision_ShapeCast, clnew: hl.Class, _: Function) {
    this.count = 0;
    this.clnew = clnew;
    this.v0 = clnew();
    this.v1 = clnew();
    this.v2 = clnew();
    this.v3 = clnew();
  }

  function get(): other {
    switch (this.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var v = this.v0;
      case 1:
        v = this.v1;
      case 2:
        v = this.v2;
      case 3:
        v = this.v3;
    }
    this.count++;
    this.count = this.count;
    return v;
  }

  function put(_: other) {
    this.count--;
    this.count = this.count;
    switch (this.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.v0 = v;
      case 1:
        this.v1 = v;
      case 2:
        this.v2 = v;
      case 3:
        this.v3 = v;
    }
  }
}

class shiro.physics.container.$Pool extends hl.Class {

  dynamic function __constructor__(clnew: hl.Class, _: Function) {
    this.count = 0;
    this.clnew = clnew;
    this.v0 = clnew();
    this.v1 = clnew();
    this.v2 = clnew();
    this.v3 = clnew();
  }
}

class shiro.physics.container.Pool {
  var clnew: Function;
  var v0: Dynamic;
  var v1: Dynamic;
  var v2: Dynamic;
  var v3: Dynamic;
  var count: Int;

  static function __constructor__(cl: shiro.physics.container.Pool, clnew: hl.Class, _: Function) {
    this.count = 0;
    this.clnew = clnew;
    this.v0 = clnew();
    this.v1 = clnew();
    this.v2 = clnew();
    this.v3 = clnew();
  }

  function get(): Dynamic {
    switch (this.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var v = this.v0;
      case 1:
        v = this.v1;
      case 2:
        v = this.v2;
      case 3:
        v = this.v3;
    }
    this.count++;
    this.count = this.count;
    return v;
  }

  function put(_: Dynamic) {
    this.count--;
    this.count = this.count;
    switch (this.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.v0 = v;
      case 1:
        this.v1 = v;
      case 2:
        this.v2 = v;
      case 3:
        this.v3 = v;
    }
  }
}

