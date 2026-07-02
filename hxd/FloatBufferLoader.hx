// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$FloatBufferLoader extends hl.Class {

  dynamic function __constructor__(p: hl.types.ArrayBytes_hl_F32, _: Int) {
    this.buf = b;
    this.pos = p;
  }
}

class hxd.FloatBufferLoader {
  var buf: hl.types.ArrayBytes_hl_F32;
  var pos: Int;

  static function __constructor__(b: hxd.FloatBufferLoader, p: hl.types.ArrayBytes_hl_F32, _: Int) {
    this.buf = b;
    this.pos = p;
  }

  function loadMatrix(_: h3d.MatrixImpl) {
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._11;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._21;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._31;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._41;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._12;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._22;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._32;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._42;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._13;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._23;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._33;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._43;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._14;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._24;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._34;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._44;
  }

  function loadMatrix3x4(_: h3d.MatrixImpl) {
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._11;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._21;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._31;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._41;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._12;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._22;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._32;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._42;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._13;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._23;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._33;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = m._43;
  }

  function loadFloat(_: Float) {
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v;
  }

  function loadInt(_: Int) {
    reg4++;
    this.pos = reg4;
    // i32ToFloat@22700
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = i32ToFloat(v);
  }

  function loadVec2(_: h3d.VectorImpl) {
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.x;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.y;
  }

  function loadVec3(_: h3d.VectorImpl) {
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.x;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.y;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.z;
  }

  function loadVec4(_: h3d.Vector4Impl) {
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.x;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.y;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.z;
    reg4++;
    this.pos = reg4;
    if (this.buf.length <= this.pos) {
      // __expand@230
      this.buf.__expand(this.pos);
    }
    this.buf.bytes[this.pos << 2] = v.w;
  }
}

