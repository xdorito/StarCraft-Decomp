// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class fmod.F3DAttributes {
  var position: other;
  var velocity: other;
  var forward: other;
  var up: other;

  static function __constructor__(_: other) {}

  function set_position(_: other): other {
    this.position.x = p.x;
    this.position.y = p.y;
    this.position.z = p.z;
    return this.position;
  }

  function set_velocity(_: other): other {
    this.velocity.x = p.x;
    this.velocity.y = p.y;
    this.velocity.z = p.z;
    return this.velocity;
  }

  function set_forward(_: other): other {
    this.forward.x = p.x;
    this.forward.y = p.y;
    this.forward.z = p.z;
    return this.forward;
  }

  function set_up(_: other): other {
    this.up.x = p.x;
    this.up.y = p.y;
    this.up.z = p.z;
    return this.up;
  }
}

class fmod.$ProgrammerSoundContext extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.studioSystem = system;
    // studio_system_get_core_system@28577
    this.coreSystem = studio_system_get_core_system(system);
    this.dialogueKey = null;
  }
}

class fmod.$FVectorImpl extends hl.Class {

  dynamic function __constructor__(y: other, z: other, _: other) {
    this.x = x;
    this.y = y;
    this.z = z;
  }
}

class fmod.$F3DAttributes extends hl.Class {

  dynamic function __constructor__() {}
}

class fmod._Native.$FVector_Impl_ extends hl.Class {

  dynamic function toVector(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, -this.z, this.y);
  }

  dynamic function _hx_new(y: other, z: other): other {
    return new fmod.FVectorImpl@8955(x, y, z);
  }

  dynamic function fromVector(): other {
    return new fmod.FVectorImpl@8955(vector.x, vector.z, -vector.y);
  }
}

class fmod.Native {
}

