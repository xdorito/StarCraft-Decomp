// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.CameraInfo {
  var position: h3d.VectorImpl;
  var rotation: h3d.Quat;
  var fov: Float;
  var near: Float;
  var far: Float;

  static function __constructor__(_: ui.input.CameraInfo) {
    this.rotation = new h3d.Quat@656(null, null, null, null);
    this.position = new h3d.VectorImpl@664(0, 0, 0);
  }

  static function centerScenePosition(s3d: h3d.scene.Scene, around: ent.Entity) {
    if (!$Main.PREFS.centerScenePos) {
      if (s3d.x != 0) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.x = 0;
      if (s3d.y != 0) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.y = 0;
      if (s3d.z != 0) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.z = 0;
      return;
    }
    // math_ffloor@625
    var offsetX = -math_ffloor(around.x / 1000) * 1000;
    if (s3d.x != offsetX) {
      if (s3d.x != offsetX) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.x = offsetX;
    }
    // math_ffloor@625
    var offsetY = -math_ffloor(around.y / 1000) * 1000;
    if (s3d.y != offsetY) {
      if (s3d.y != offsetY) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.y = offsetY;
    }
    // math_ffloor@625
    var offsetZ = -math_ffloor(around.z / 1000) * 1000;
    if (s3d.z != offsetZ) {
      if (s3d.z != offsetZ) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.z = offsetZ;
    }
    // onS3dPosUpdate@14516
    s3d.renderer.onS3dPosUpdate();
  }

  function loadFromCamera(useSystemPos: h3d.Camera, _: other) {
    useSystemPos = if (useSystemPos == null) {
      false;
    } else {
      useSystemPos;
    };
    if (useSystemPos) {
    }
    this.position.x = cam.pos.x;
    this.position.y = cam.pos.y;
    this.position.z = cam.pos.z;
    // initDirection@4347
    this.rotation.initDirection(new h3d.VectorImpl@664(cam.target.x - cam.pos.x, cam.target.y - cam.pos.y, cam.target.z - cam.pos.z), cam.up);
    this.fov = cam.fovY;
    this.near = cam.zNear;
    this.far = cam.zFar;
  }

  function lerpToCamera(cam: ui.input.CameraInfo, t: h3d.Camera, tRot: Float, useSystemPos: other, _: other) {
    useSystemPos = if (useSystemPos == null) {
      false;
    } else {
      useSystemPos;
    };
    var pos = new h3d.VectorImpl@664(0, 0, 0);
    var q = new h3d.Quat@656(null, null, null, null);
    if (tRot != null) {
    }
    q = new h3d.Quat@656(this.rotation, other.rotation, t);
    // normalize@4350
    q.normalize();
    if (useSystemPos) {
    }
    cam.pos.x = pos.x;
    cam.pos.y = pos.y;
    cam.pos.z = pos.z;
    cam.up.x = 2 * q.x * q.z + q.y * q.w;
    cam.up.y = 2 * q.y * q.z - q.x * q.w;
    cam.up.z = 1 - 2 * q.x * q.x + q.y * q.y;
    cam.target.x = cam.pos.x + 1 - 2 * q.y * q.y + q.z * q.z;
    cam.target.y = cam.pos.y + 2 * q.x * q.y + q.z * q.w;
    cam.target.z = cam.pos.z + 2 * q.x * q.z - q.y * q.w;
    cam.fovY = this.fov + reg20 * other.fov - this.fov;
    cam.zNear = this.near + reg20 * other.near - this.near;
    cam.zFar = this.far + reg20 * other.far - this.far;
  }

  function toCamera(useSystemPos: h3d.Camera, _: other) {
    useSystemPos = if (useSystemPos == null) {
      false;
    } else {
      useSystemPos;
    };
    if (useSystemPos) {
    }
    cam.pos.x = this.position.x;
    cam.pos.y = this.position.y;
    cam.pos.z = this.position.z;
    cam.up.x = 2 * this.rotation.x * this.rotation.z + this.rotation.y * this.rotation.w;
    cam.up.y = 2 * this.rotation.y * this.rotation.z - this.rotation.x * this.rotation.w;
    cam.up.z = 1 - 2 * this.rotation.x * this.rotation.x + this.rotation.y * this.rotation.y;
    cam.target.x = cam.pos.x + 1 - 2 * this.rotation.y * this.rotation.y + this.rotation.z * this.rotation.z;
    cam.target.y = cam.pos.y + 2 * this.rotation.x * this.rotation.y + this.rotation.z * this.rotation.w;
    cam.target.z = cam.pos.z + 2 * this.rotation.x * this.rotation.z - this.rotation.y * this.rotation.w;
    cam.fovY = this.fov;
    cam.zNear = this.near;
    cam.zFar = this.far;
  }

  function lerp(t: ui.input.CameraInfo, tRot: Float, _: other) {
    this.position.x = this.position.x + t * other.position.x - this.position.x;
    this.position.y = this.position.y + t * other.position.y - this.position.y;
    this.position.z = this.position.z + t * other.position.z - this.position.z;
    if (tRot != null) {
    }
    // slerp@4355
    this.rotation.slerp(this.rotation, other.rotation, t);
    // normalize@4350
    this.rotation.normalize();
    this.fov = this.fov + reg8 * other.fov - this.fov;
    this.near = this.near + reg8 * other.near - this.near;
    this.far = this.far + reg8 * other.far - this.far;
  }

  function lerpTime(dt: ui.input.CameraInfo, k: Float, kRot: Float, _: other) {
    // math_pow@620
    var t = 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS);
    var tRot = if (kRot != null) {
      // math_pow@620
      1 - math_pow(1 - kRot, dt * hxd.$Timer.wantedFPS);
    } else {
      t;
    };
    // lerp@13357
    this.lerp(other, tRot, tRot);
  }

  function clone(): ui.input.CameraInfo {
    var c = new ui.input.CameraInfo@2260();
    c.position = new h3d.VectorImpl@664(this.position.x, this.position.y, this.position.z);
    return c;
  }
}

class ui.input.$CameraInfo extends hl.Class {

  dynamic function __constructor__() {
    this.rotation = new h3d.Quat@656(null, null, null, null);
    this.position = new h3d.VectorImpl@664(0, 0, 0);
  }

  dynamic function centerScenePosition(around: ent.Entity) {
    if (!$Main.PREFS.centerScenePos) {
      if (s3d.x != 0) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.x = 0;
      if (s3d.y != 0) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.y = 0;
      if (s3d.z != 0) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.z = 0;
      return;
    }
    // math_ffloor@625
    var offsetX = -math_ffloor(around.x / 1000) * 1000;
    if (s3d.x != offsetX) {
      if (s3d.x != offsetX) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.x = offsetX;
    }
    // math_ffloor@625
    var offsetY = -math_ffloor(around.y / 1000) * 1000;
    if (s3d.y != offsetY) {
      if (s3d.y != offsetY) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.y = offsetY;
    }
    // math_ffloor@625
    var offsetZ = -math_ffloor(around.z / 1000) * 1000;
    if (s3d.z != offsetZ) {
      if (s3d.z != offsetZ) {
        if (true) {
          s3d.flags = s3d.flags || 1;
        } else {
          s3d.flags = s3d.flags && 1 ^ -1;
        }
        if (true) {
          if (s3d.flags && 131072 != 0) {
            s3d.flags = s3d.flags || 262144;
          }
        }
      }
      s3d.z = offsetZ;
    }
    // onS3dPosUpdate@14516
    s3d.renderer.onS3dPosUpdate();
  }
}

