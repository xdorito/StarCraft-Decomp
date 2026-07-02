// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.Buffers {
  var vertex: h3d.shader.ShaderBuffers;
  var fragment: h3d.shader.ShaderBuffers;

  static function __constructor__(_: h3d.shader.Buffers) {
    this.vertex = new h3d.shader.ShaderBuffers@457();
    this.fragment = new h3d.shader.ShaderBuffers@457();
  }

  function grow(_: hxsl.RuntimeShader) {
    // grow@3722
    this.vertex.grow(s.vertex);
    if (s.fragment != null) {
      // grow@3722
      this.fragment.grow(s.fragment);
    }
  }
}

class h3d.shader.ShaderBuffers {
  var globals: hl.types.ArrayBytes_hl_F32;
  var params: hl.types.ArrayBytes_hl_F32;
  var tex: hl.types.ArrayObj;
  var buffers: hl.types.ArrayObj;
  var texHandles: hl.types.ArrayObj;
  var bufHandles: hl.types.ArrayObj;

  static function __constructor__(_: h3d.shader.ShaderBuffers) {
    // alloc_bytes@14396
    // allocF32@56
    this.globals = allocF32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF32@56
    this.params = allocF32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.tex = <none>(alloc_array([missing expr], 0));
  }

  function grow(_: hxsl.RuntimeShaderData) {
    var ng = s.globalsSize << 2;
    var np = s.paramsSize << 2;
    var nt = s.texturesCount;
    var nb = s.bufferCount;
    var nth = s.globalsTexHandleCount + s.paramsTexHandleCount;
    var nbh = s.globalsBufHandleCount + s.paramsBufHandleCount;
    if (ng > this.globals.length) {
      // alloc_bytes@14396
      // allocF32@56
      if (ng > 0) {
        if (allocF32(alloc_bytes(0), 0).length <= ng - 1) {
          // __expand@230
          allocF32(alloc_bytes(0), 0).__expand(ng - 1);
        }
        allocF32(alloc_bytes(0), 0).bytes[ng - 1 << 2] = null;
      }
      this.globals = allocF32(alloc_bytes(0), 0);
    }
    if (np > this.params.length) {
      // alloc_bytes@14396
      // allocF32@56
      if (np > 0) {
        if (allocF32(alloc_bytes(0), 0).length <= np - 1) {
          // __expand@230
          allocF32(alloc_bytes(0), 0).__expand(np - 1);
        }
        allocF32(alloc_bytes(0), 0).bytes[np - 1 << 2] = null;
      }
      this.params = allocF32(alloc_bytes(0), 0);
    }
    if (nt > this.tex.length) {
      // alloc_array@333
      // <none>@334
      if (nt > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= nt - 1) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(nt - 1);
        }
        <none>(alloc_array([missing expr], 0)).array[nt - 1] = null;
      }
      this.tex = <none>(alloc_array([missing expr], 0));
    }
    if (nb > 0) {
      if (this.buffers != null) {
      }
      if (nb > this.buffers.length) {
        // alloc_array@333
        // <none>@334
        if (nb > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= nb - 1) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(nb - 1);
          }
          <none>(alloc_array([missing expr], 0)).array[nb - 1] = null;
        }
        this.buffers = <none>(alloc_array([missing expr], 0));
      }
    }
    if (nth > 0) {
      if (this.texHandles != null) {
      }
      if (nth > this.texHandles.length) {
        // alloc_array@333
        // <none>@334
        if (nth > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= nth - 1) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(nth - 1);
          }
          <none>(alloc_array([missing expr], 0)).array[nth - 1] = null;
        }
        this.texHandles = <none>(alloc_array([missing expr], 0));
      }
    }
    if (nbh > 0) {
      if (this.bufHandles != null) {
      }
      if (nbh > this.bufHandles.length) {
        // alloc_array@333
        // <none>@334
        if (nbh > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= nbh - 1) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(nbh - 1);
          }
          <none>(alloc_array([missing expr], 0)).array[nbh - 1] = null;
        }
        this.bufHandles = <none>(alloc_array([missing expr], 0));
      }
    }
  }
}

class h3d.shader.$ShaderBuffers extends hl.Class {

  dynamic function __constructor__() {
    // alloc_bytes@14396
    // allocF32@56
    this.globals = allocF32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF32@56
    this.params = allocF32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.tex = <none>(alloc_array([missing expr], 0));
  }
}

class h3d.shader.$Buffers extends hl.Class {

  dynamic function __constructor__() {
    this.vertex = new h3d.shader.ShaderBuffers@457();
    this.fragment = new h3d.shader.ShaderBuffers@457();
  }
}

