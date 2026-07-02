// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$MeshPrimitive extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@4485
    __constructor__(this);
  }
}

class h3d.prim.MeshPrimitive extends h3d.prim.Primitive {
  var buffers: hl.types.ArrayObj;
  var formats: hxd.MultiFormat;

  static function __constructor__(_: h3d.prim.MeshPrimitive) {
    // __constructor__@4485
    __constructor__(this);
  }

  function hasInput(_: <none>): Bool {
    // resolveBuffer@4679
    if (this.resolveBuffer(name) != null) {
    }
    return false;
  }

  function resolveBuffer(_: <none>): h3d.Buffer {
    if (this.buffers != null) {
      while (this.buffers.length > 0) {
        if (this.buffers.length <= 0) {
          var b = null;
        }
        b = this.buffers.array[0];
        0++;
        // hasInput@2700
        if (b.format.hasInput(name, null)) {
          return b;
        }
      }
      return null;
    }
    if (this.buffer != null) {
      // hasInput@2700
      if (this.buffer.format.hasInput(name, null)) {
        return this.buffer;
      }
    }
    return null;
  }

  function removeBuffer(_: h3d.Buffer) {
    if (this.buffers != null) {
      // remove@74
      if (buf == this.buffer) {
        if (this.buffers.length <= this.buffers.length - 1) {
        }
        this.buffer = this.buffers.array[this.buffers.length - 1];
      }
      if (this.buffers.length == 1) {
        this.buffers = null;
        this.formats = null;
      }
    } else {
      if (this.buffer == buf) {
        this.buffer = null;
      }
    }
  }

  function addBuffer(_: h3d.Buffer) {
    if (this.buffer == null) {
      this.buffer = buf;
    } else {
      if (this.buffers == null) {
        if (buf == this.buffer) {
          // thrown@23
          throw thrown("Duplicate addBuffer()")
        }
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = this.buffer;
        // <none>@334
        this.buffers = <none>(alloc_array([missing expr], 1));
      } else {
        // indexOf@75
        if (0 <= this.buffers.indexOf(buf, null)) {
          // thrown@23
          throw thrown("Duplicate addBuffer()")
        }
      }
      // unshift@71
      this.buffers.unshift(buf);
      // alloc_array@333
      // <none>@334
      while (this.buffers.length > 0) {
        if (this.buffers.length <= 0) {
          var b = null;
        }
        b = this.buffers.array[0];
        0++;
        // push@64
      }
      // make@4889
      this.formats = make(<none>(alloc_array([missing expr], 0)));
    }
  }

  function dispose() {
    // dispose@4480
    this.dispose();
    if (this.buffers != null) {
      while (this.buffers.length > 0) {
        if (this.buffers.length <= 0) {
          var b = null;
        }
        b = this.buffers.array[0];
        0++;
        // dispose@2691
        b.dispose();
      }
      this.buffers = null;
      this.formats = null;
    }
  }

  function render(_: h3d.Engine) {
    if (this.indexes != null) {
      if (this.indexes.vbuf != null) {
        if (this.buffer != null) {
        }
      }
    }
    if (this.buffer.vbuf == null) {
      this.alloc(engine);
    }
    if (this.buffers != null) {
      // renderMultiBuffers@2538
      renderMultiBuffers(engine, this.formats, this.buffers, this.indexes, null, null);
    } else {
      // renderIndexed@2537
      renderIndexed(engine, this.buffer, this.indexes, null, null);
    }
  }
}

