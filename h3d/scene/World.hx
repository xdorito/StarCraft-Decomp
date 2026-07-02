// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$WorldMaterial extends hl.Class {

  dynamic function __constructor__() {
    this.lights = true;
    this.shadows = true;
    // alloc_array@333
    // <none>@334
    this.shaders = <none>(alloc_array([missing expr], 0));
  }
}

class h3d.scene.$WorldModelGeometry extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.WorldMaterial) {
    this.m = m;
  }
}

class h3d.scene.$WorldModel extends hl.Class {

  dynamic function __constructor__(_: hxd.res.Model) {
    this.r = r;
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
      }
    }
    this.buf = new hl.types.ArrayBytes_hl_F32@34();
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    this.idx = new hl.types.ArrayBytes_hl_UI16@32();
    // alloc_array@333
    // <none>@334
    this.geometries = <none>(alloc_array([missing expr], 0));
    this.bounds = new h3d.col.Bounds@672();
  }
}

class h3d.scene.$WorldElement extends hl.Class {

  dynamic function __constructor__(mat: h3d.scene.WorldModel, optimized: h3d.MatrixImpl, _: Bool) {
    this.model = model;
    this.transform = mat;
    this.optimized = optimized;
  }
}

class h3d.scene.$WorldChunk extends hl.Class {

  dynamic function __constructor__(cy: Int, _: Int) {
    this.initialized = false;
    this.cx = cx;
    this.cy = cy;
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    this.root = new h3d.scene.Object@653(null);
    this.buffers = new haxe.ds.IntMap@344();
    this.bounds = new h3d.col.Bounds@672();
    this.root.flags = this.root.flags || 128;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    this.root.name = "chunk[" + cx + "-" + cy + "]";
  }
}

class h3d.scene.$World extends hl.Class {

  dynamic function noGarbage() {}

  dynamic function __constructor__(parent: Int, autoCollect: h3d.scene.Object, _: other) {
    if (autoCollect == null) {
    }
    this.defaultSpecularBG = 0;
    this.defaultNormalBG = 8421631;
    this.defaultDiffuseBG = 0;
    this.bigTextureSize = 2048;
    this.wrap = [unknown enum variant];
    this.specularInAlpha = false;
    this.enableNormalMaps = false;
    this.enableSpecular = false;
    // __constructor__@3962
    __constructor__(this, parent);
    this.chunks = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.bigTextures = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allChunks = <none>(alloc_array([missing expr], 0));
    this.chunksBounds = {xMax: -2147483648, xMin: 2147483647, yMax: -2147483648, yMin: 2147483647};
    this.textures = new haxe.ds.StringMap@137();
    this.chunkSize = chunkSize;
    this.autoCollect = true;
    if (true) {
      // closure : garbage@30582
      h3d.$Engine.CURRENT.mem.garbage = this.garbage;
    }
  }
}

class h3d.scene.WorldModel {
  var r: hxd.res.Model;
  var format: hxd.BufferFormat;
  var buf: hl.types.ArrayBytes_hl_F32;
  var idx: hl.types.ArrayBytes_hl_UI16;
  var geometries: hl.types.ArrayObj;
  var bounds: h3d.col.Bounds;

  static function __constructor__(r: h3d.scene.WorldModel, _: hxd.res.Model) {
    this.r = r;
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
      }
    }
    this.buf = new hl.types.ArrayBytes_hl_F32@34();
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    this.idx = new hl.types.ArrayBytes_hl_UI16@32();
    // alloc_array@333
    // <none>@334
    this.geometries = <none>(alloc_array([missing expr], 0));
    this.bounds = new h3d.col.Bounds@672();
  }

  function optimize(_: other) {
    switch (algo.constructorIndex) {
      case 0:
      case 1:
        var stride = this.format.stride;
        var vertexCount = this.buf.length / stride;
        // alloc_bytes@14396
        // allocI32@53
        if (vertexCount > 0) {
          if (allocI32(alloc_bytes(0), 0).length <= vertexCount - 1) {
            // __expand@332
            allocI32(alloc_bytes(0), 0).__expand(vertexCount - 1);
          }
          allocI32(alloc_bytes(0), 0).bytes[vertexCount - 1 << 2] = null;
        }
        var vertexRemap = allocI32(alloc_bytes(0), 0);
        if (this.idx.length > 0) {
          if (this.idx.length > new hl.types.ArrayBytes_hl_UI16@32().length) {
            if (new hl.types.ArrayBytes_hl_UI16@32().length <= this.idx.length - 1) {
              // __expand@264
              new hl.types.ArrayBytes_hl_UI16@32().__expand(this.idx.length - 1);
            }
          }
        }
        var indexRemap = new hl.types.ArrayBytes_hl_UI16@32();
        var vidx = 0;
        var iidx = 0;
        while (vertexCount > 0) {
          var i = 0;
          i++;
          if (vertexRemap.length <= i) {
            // __expand@332
            vertexRemap.__expand(i);
          }
          vertexRemap.bytes[i << 2] = -1;
        }
        while (this.geometries.length > 0) {
          if (this.geometries.length <= 0) {
            var g = null;
          }
          g = this.geometries.array[0];
          0++;
          var triCount = g.indexCount / 3;
          var triZ = new hl.types.ArrayBytes_Float@36();
          var triIndexes = new hl.types.ArrayBytes_Int@28();
          if (g.startIndex != iidx) {
            // thrown@23
            throw thrown("assert")
          }
          if (triZ.length <= triCount - 1) {
            // __expand@196
            triZ.__expand(triCount - 1);
          }
          triZ.bytes[triCount - 1 << 3] = 0;
          if (triIndexes.length <= triCount - 1) {
            // __expand@332
            triIndexes.__expand(triCount - 1);
          }
          triIndexes.bytes[triCount - 1 << 2] = 0;
          while (triCount > 0) {
            i = 0;
            i++;
            var base = g.startIndex + i * 3;
            reg32++;
            if (this.idx.length <= base) {
            }
            if (this.buf.length <= 0 * stride + 2) {
              var z1 = 0;
            }
            z1 = this.buf.bytes[0 * stride + 2 << 2];
            reg32++;
            if (this.idx.length <= reg32) {
            }
            if (this.buf.length <= 0 * stride + 2) {
              var z2 = 0;
            }
            z2 = this.buf.bytes[0 * stride + 2 << 2];
            reg32++;
            if (this.idx.length <= reg32) {
            }
            if (this.buf.length <= 0 * stride + 2) {
              var z3 = 0;
            }
            z3 = this.buf.bytes[0 * stride + 2 << 2];
            var zmin = z1;
            zmin = z2;
            zmin = z3;
            if (triIndexes.length <= i) {
              // __expand@332
              triIndexes.__expand(i);
            }
            triIndexes.bytes[i << 2] = i;
            if (triZ.length <= i) {
              // __expand@196
              triZ.__expand(i);
            }
            triZ.bytes[i << 3] = zmin;
          }
          // closure : <none>@30577
          if (triZ.<none> == null) {
          }
          // closure : <none>@30578
          // sort@24926
          sort(triIndexes, triZ.<none>.<none>);
          while (reg22 > 0) {
            i = 0;
            i++;
            if (triIndexes.length <= i) {
              var i2 = 0;
            }
            i2 = triIndexes.bytes[i << 2];
            base = g.startIndex + i2 * 3;
            reg33++;
            if (this.idx.length <= base) {
            }
            var v = 0;
            if (vertexRemap.length <= v) {
              var nv = 0;
            }
            nv = vertexRemap.bytes[v << 2];
            if (0 > nv) {
              vidx++;
              nv = vidx - 1;
              if (vertexRemap.length <= v) {
                // __expand@332
                vertexRemap.__expand(v);
              }
              vertexRemap.bytes[v << 2] = nv;
            }
            reg43++;
            if (indexRemap.length <= iidx) {
              // __expand@264
              indexRemap.__expand(iidx);
            }
            reg33++;
            if (this.idx.length <= reg33) {
            }
            v = 0;
            if (vertexRemap.length <= v) {
              nv = 0;
            }
            nv = vertexRemap.bytes[v << 2];
            if (0 > nv) {
              vidx++;
              nv = vidx - 1;
              if (vertexRemap.length <= v) {
                // __expand@332
                vertexRemap.__expand(v);
              }
              vertexRemap.bytes[v << 2] = nv;
            }
            reg43++;
            if (indexRemap.length <= reg43) {
              // __expand@264
              indexRemap.__expand(reg43);
            }
            reg33++;
            if (this.idx.length <= reg33) {
            }
            v = 0;
            if (vertexRemap.length <= v) {
              nv = 0;
            }
            nv = vertexRemap.bytes[v << 2];
            if (0 > nv) {
              vidx++;
              nv = vidx - 1;
              if (vertexRemap.length <= v) {
                // __expand@332
                vertexRemap.__expand(v);
              }
              vertexRemap.bytes[v << 2] = nv;
            }
            reg43++;
            if (indexRemap.length <= reg43) {
              // __expand@264
              indexRemap.__expand(reg43);
            }
          }
        }
        if (reg20 * stride > 0) {
          if (reg20 * stride > new hl.types.ArrayBytes_hl_F32@34().length) {
            if (new hl.types.ArrayBytes_hl_F32@34().length <= reg20 * stride - 1) {
              // __expand@230
              new hl.types.ArrayBytes_hl_F32@34().__expand(reg20 * stride - 1);
            }
            new hl.types.ArrayBytes_hl_F32@34().bytes[reg20 * stride - 1 << 2] = 0;
          }
        }
        var bufRemap = new hl.types.ArrayBytes_hl_F32@34();
        while (reg20 > 0) {
          v = 0;
          v++;
          if (vertexRemap.length <= v) {
            nv = 0;
          }
          nv = vertexRemap.bytes[v << 2];
          var readPos = v * stride;
          var writePos = nv * stride;
          i = 0;
          while (stride > i) {
            i++;
            reg44++;
            reg45++;
            if (this.buf.length <= readPos) {
            }
            if (bufRemap.length <= writePos) {
              // __expand@230
              bufRemap.__expand(writePos);
            }
            bufRemap.bytes[writePos << 2] = this.buf.bytes[readPos << 2];
          }
        }
        this.idx = indexRemap;
        this.buf = bufRemap;
    }
  }
}

class h3d.scene.WorldChunk {
  var cx: Int;
  var cy: Int;
  var x: Float;
  var y: Float;
  var root: h3d.scene.Object;
  var buffers: haxe.ds.IntMap;
  var bounds: h3d.col.Bounds;
  var initialized: Bool;
  var lastFrame: Int;
  var elements: hl.types.ArrayObj;

  static function __constructor__(cx: h3d.scene.WorldChunk, cy: Int, _: Int) {
    this.initialized = false;
    this.cx = cx;
    this.cy = cy;
    // alloc_array@333
    // <none>@334
    this.elements = <none>(alloc_array([missing expr], 0));
    this.root = new h3d.scene.Object@653(null);
    this.buffers = new haxe.ds.IntMap@344();
    this.bounds = new h3d.col.Bounds@672();
    this.root.flags = this.root.flags || 128;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    this.root.name = "chunk[" + cx + "-" + cy + "]";
  }

  function dispose() {
    if (this.root != null) {
      if (this.root.parent != null) {
        // removeChild@3915
        this.root.parent.removeChild(this.root);
      }
    }
  }
}

class h3d.scene.WorldMaterial {
  var bits: Int;
  var t: h3d.mat.BigTextureElement;
  var spec: h3d.mat.BigTextureElement;
  var normal: h3d.mat.BigTextureElement;
  var mat: hxd.fmt.hmd.Material;
  var culling: Bool;
  var blend: other;
  var killAlpha: other;
  var emissive: other;
  var stencil: other;
  var lights: Bool;
  var shadows: Bool;
  var shaders: hl.types.ArrayObj;
  var name: <none>;

  static function __constructor__(_: h3d.scene.WorldMaterial) {
    this.lights = true;
    this.shadows = true;
    // alloc_array@333
    // <none>@334
    this.shaders = <none>(alloc_array([missing expr], 0));
  }

  function clone(): h3d.scene.WorldMaterial {
    var wm = new h3d.scene.WorldMaterial@23586();
    wm.bits = this.bits;
    wm.t = this.t;
    wm.spec = this.spec;
    wm.normal = this.normal;
    wm.mat = this.mat;
    wm.culling = this.culling;
    wm.blend = this.blend;
    wm.killAlpha = this.killAlpha;
    wm.emissive = this.emissive;
    wm.stencil = this.stencil;
    wm.lights = this.lights;
    wm.shadows = this.shadows;
    // copy@78
    wm.shaders = this.shaders.copy();
    wm.name = this.name;
    return wm;
  }

  function updateBits() {
    if (this.t.t == null) {
    }
    if (this.stencil == null) {
    }
    if (this.normal == null) {
    }
    if (this.killAlpha == null) {
    }
    if (this.emissive == null) {
    }
    if (this.lights) {
    }
    if (this.shadows) {
    }
    if (this.spec == null) {
    }
    if (this.culling) {
    }
    this.bits = this.t.t.id << 18 || this.stencil << 10 || 1 << 9 || this.blend.constructorIndex << 6 || 1 << 5 || 1 << 4 || 0 << 3 || 0 << 2 || 1 << 1 || 0;
  }
}

class h3d.scene.World extends h3d.scene.Object {
  var chunkSize: Int;
  var enableSpecular: Bool;
  var enableNormalMaps: Bool;
  var specularInAlpha: Bool;
  var wrap: other;
  var bigTextureSize: Int;
  var defaultDiffuseBG: Int;
  var defaultNormalBG: Int;
  var defaultSpecularBG: Int;
  var chunks: haxe.ds.IntMap;
  var allChunks: hl.types.ArrayObj;
  var chunksBounds: other;
  var bigTextures: hl.types.ArrayObj;
  var textures: haxe.ds.StringMap;
  var autoCollect: Bool;

  static function noGarbage() {}

  static function __constructor__(chunkSize: h3d.scene.World, parent: Int, autoCollect: h3d.scene.Object, _: other) {
    if (autoCollect == null) {
    }
    this.defaultSpecularBG = 0;
    this.defaultNormalBG = 8421631;
    this.defaultDiffuseBG = 0;
    this.bigTextureSize = 2048;
    this.wrap = [unknown enum variant];
    this.specularInAlpha = false;
    this.enableNormalMaps = false;
    this.enableSpecular = false;
    // __constructor__@3962
    __constructor__(this, parent);
    this.chunks = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.bigTextures = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allChunks = <none>(alloc_array([missing expr], 0));
    this.chunksBounds = {xMax: -2147483648, xMin: 2147483647, yMax: -2147483648, yMin: 2147483647};
    this.textures = new haxe.ds.StringMap@137();
    this.chunkSize = chunkSize;
    this.autoCollect = true;
    if (true) {
      // closure : garbage@30582
      h3d.$Engine.CURRENT.mem.garbage = this.garbage;
    }
  }

  function set_wrap(_: other): other {
    this.wrap = v;
    while (this.bigTextures.length > 0) {
      if (this.bigTextures.length <= 0) {
        var b = null;
      }
      b = this.bigTextures.array[0];
      0++;
      if (b.diffuse != null) {
        if (b.diffuse.tex != null) {
          // set_wrap@2624
        }
      }
      if (b.normal != null) {
        if (b.normal.tex != null) {
          // set_wrap@2624
        }
      }
      if (b.spec != null) {
        if (b.spec.tex != null) {
          // set_wrap@2624
        }
      }
    }
    return this.wrap;
  }

  function garbage() {
    var last = null;
    while (this.allChunks.length > 0) {
      if (this.allChunks.length <= 0) {
        var c = null;
      }
      c = this.allChunks.array[0];
      0++;
      if (c.initialized) {
        if (c.root.flags && 2 == 0) {
          if (last != null) {
          }
          if (last.lastFrame > c.lastFrame) {
            last = c;
          }
        }
      }
    }
    if (last != null) {
      // cleanChunk@30595
      this.cleanChunk(last);
    }
  }

  function buildFormat(): other {
    // alloc_array@333
    // <none>@334
    var r = {defaults: <none>(alloc_array([missing expr], 0)), fmt: get_POS3D_NORMAL()};
    if (this.enableNormalMaps) {
      if (r.defaults.length <= 2) {
      }
      r.defaults.array[2] = new h3d.Vector4Impl@323(1, 0, 0, 1);
    }
    return r;
  }

  function getBlend(_: hxd.res.Image): other {
    // get_extension@3432
    if (r.entry.get_extension() == "jpg") {
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function resolveTexturePath(mat: hxd.res.Model, _: hxd.fmt.hmd.Material): <none> {
    var path = mat.diffuseTexture;
    // exists@11796
    if (hxd.res.$Loader.currentInstance.exists(path)) {
      return path;
    }
    // get_directory@3431
    var dir = r.entry.get_directory();
    if (dir != "") {
      // __add__@21
      dir = dir + "/";
    }
    // split@7
    // pop@63
    // __add__@21
    return dir + path.split("/").pop();
  }

  function resolveSpecularTexture(mat: <none>, _: hxd.fmt.hmd.Material): hxd.res.Image {
    if (mat.specularTexture == null) {
      return null;
    }
    try {
      // load@11797
      // toImage@11788
      return hxd.res.$Loader.currentInstance.load(mat.specularTexture).toImage();
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      try {
        // split@7
        path = path.split("/");
        // pop@63
        // split@7
        // pop@63
        // push@64
        // join@61
        // load@11797
        // toImage@11788
        return hxd.res.$Loader.currentInstance.load(path.join("/")).toImage();
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(mat.specularTexture.split("/").pop()).__exceptionMessage(), hxd.fs.$NotFound)) {
        return null;
      }
      throw mat.specularTexture.split("/").pop()
    }
    throw [missing expr]
  }

  function resolveNormalMap(mat: <none>, _: hxd.fmt.hmd.Material): hxd.res.Image {
    if (mat.normalMap == null) {
      return null;
    }
    try {
      // load@11797
      // toImage@11788
      return hxd.res.$Loader.currentInstance.load(mat.normalMap).toImage();
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
      try {
        // split@7
        path = path.split("/");
        // pop@63
        // split@7
        // pop@63
        // push@64
        // join@61
        // load@11797
        // toImage@11788
        return hxd.res.$Loader.currentInstance.load(path.join("/")).toImage();
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(mat.normalMap.split("/").pop()).__exceptionMessage(), hxd.fs.$NotFound)) {
        return null;
      }
      throw mat.normalMap.split("/").pop()
    }
    throw [missing expr]
  }

  function loadMaterialTexture(mat: hxd.res.Model, modelName: hxd.fmt.hmd.Material, _: <none>): h3d.scene.WorldMaterial {
    // resolveTexturePath@30585
    var texturePath = this.resolveTexturePath(r, mat);
    // get@532
    var m = this.textures.get(texturePath);
    if (m != null) {
      return m;
    }
    // load@11797
    // toImage@11788
    var rt = hxd.res.$Loader.currentInstance.load(texturePath).toImage();
    var t = null;
    var btex = null;
    while (this.bigTextures.length > 0) {
      if (this.bigTextures.length <= 0) {
        var b = null;
      }
      b = this.bigTextures.array[0];
      0++;
      // add@29942
      t = b.diffuse.add(rt);
      if (t != null) {
        btex = b;
        break;
      }
    }
    if (t == null) {
      b = new h3d.mat.BigTexture@22846(this.bigTextures.length, this.bigTextureSize, this.defaultDiffuseBG);
      // set_wrap@2624
      btex = {diffuse: b, normal: null, spec: null};
      // unshift@71
      this.bigTextures.unshift(btex);
      // add@29942
      t = b.add(rt);
      if (t == null) {
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Texture " + texturePath + " is too big")
      }
    }
    var specTex = null;
    if (this.enableSpecular) {
      // resolveSpecularTexture@30586
      var res = this.resolveSpecularTexture(texturePath, mat);
      if (res != null) {
        // getInfo@7796
        // get_width@29932
        if (res.getInfo().width == t.get_width()) {
          // get_height@29933
        }
        if (res.getInfo().height != t.get_height()) {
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
          // get_width@29932
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // get_height@29933
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Texture " + res.entry.<field10>() + " has different size " + res.getInfo().width + "x" + res.getInfo().height + " from diffuse " + t.get_width() + "x" + t.get_height())
        }
      }
      if (this.specularInAlpha) {
        if (res != null) {
          // setAlpha@29935
          t.setAlpha(res);
          specTex = t;
        }
      } else {
        if (btex.spec == null) {
          btex.spec = new h3d.mat.BigTexture@22846(-1, this.bigTextureSize, this.defaultSpecularBG);
          // set_wrap@2624
        }
        specTex = if (res != null) {
          // add@29942
          btex.spec.add(res);
        } else {
          // get_width@29932
          // get_height@29933
          // addEmpty@29943
          btex.spec.addEmpty(specTex.get_width(), specTex.get_height());
        };
      }
    }
    var normalMap = null;
    if (this.enableNormalMaps) {
      // resolveNormalMap@30587
      res = this.resolveNormalMap(texturePath, mat);
      if (res != null) {
        // getInfo@7796
        // get_width@29932
        if (res.getInfo().width == specTex.get_width()) {
          // get_height@29933
        }
        if (res.getInfo().height != specTex.get_height()) {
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
          // get_width@29932
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // get_height@29933
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Texture " + res.entry.<field10>() + " has different size " + res.getInfo().width + "x" + res.getInfo().height + " from diffuse " + specTex.get_width() + "x" + specTex.get_height())
        }
      }
      if (btex.normal == null) {
        btex.normal = new h3d.mat.BigTexture@22846(-1, this.bigTextureSize, this.defaultNormalBG);
        // set_wrap@2624
      }
      normalMap = if (res != null) {
        // add@29942
        btex.normal.add(res);
      } else {
        // get_width@29932
        // get_height@29933
        // addEmpty@29943
        btex.normal.addEmpty(specTex.get_width(), specTex.get_height());
      };
    }
    m = new h3d.scene.WorldMaterial@23586();
    m.t = specTex;
    m.spec = specTex;
    m.normal = normalMap;
    // getBlend@30584
    m.blend = this.getBlend(rt);
    m.killAlpha = null;
    m.emissive = null;
    m.mat = mat;
    m.culling = true;
    m.stencil = null;
    // updateBits@30571
    m.updateBits();
    // set@533
    this.textures.set(texturePath, m);
    return m;
  }

  function done() {
    while (this.bigTextures.length > 0) {
      if (this.bigTextures.length <= 0) {
        var b = null;
      }
      b = this.bigTextures.array[0];
      0++;
      // done@29949
      b.diffuse.done();
      if (b.spec != null) {
        // done@29949
        b.spec.done();
      }
      if (b.normal != null) {
        // done@29949
        b.normal.done();
      }
    }
  }

  function loadModel(filter: hxd.res.Model, _: Function): h3d.scene.WorldModel {
    // toHmd@20306
    var lib = r.toHmd();
    var models = lib.header.models;
    // buildFormat@30583
    var format = this.buildFormat();
    var model = new h3d.scene.WorldModel@23580(r);
    model.format = format.fmt;
    var startVertex = 0;
    var startIndex = 0;
    while (models.length > 0) {
      if (models.length <= 0) {
        var m = null;
      }
      m = models.array[0];
      0++;
      if (filter != null) {
        if (!filter(m)) {
          continue;
        }
      }
      if (lib.header.geometries.length <= m.geometry) {
        var geom = null;
      }
      geom = lib.header.geometries.array[m.geometry];
      if (geom == null) {
        continue;
      }
      // toMatrix@4721
      var pos = m.position.toMatrix(null);
      var parentIdx = m.parent;
      while (0 <= parentIdx) {
        if (models.length <= parentIdx) {
          var parent = null;
        }
        parent = models.array[parentIdx];
        // toMatrix@4721
        // multiply@4170
        pos.multiply(parent.position.toMatrix(null), pos);
        parentIdx = parent.parent;
      }
      while (m.materials.length > 0) {
        var mid = 0;
        mid++;
        if (m.materials.length <= mid) {
        }
        if (lib.header.materials.length <= m.materials.bytes[mid << 2]) {
          var mat = null;
        }
        mat = lib.header.materials.array[m.materials.bytes[mid << 2]];
        if (mat != null) {
        }
        if (mat.diffuseTexture == null) {
          continue;
        }
        // loadMaterialTexture@30588
        var wmat = this.loadMaterialTexture(r, mat, m.name);
        if (wmat == null) {
          continue;
        }
        // getBuffers@4742
        var data = getBuffers(lib, geom, format.fmt, format.defaults, mid);
        m = new h3d.scene.WorldModelGeometry@23589(wmat);
        m.vertexCount = data.vertexes.length / model.format.stride;
        m.indexCount = data.indexes.length;
        m.startVertex = startVertex;
        m.startIndex = startIndex;
        // push@64
        var vl = data.vertexes;
        var p = 0;
        var extra = model.format.stride - 8;
        if (this.enableNormalMaps) {
          extra = extra - 3;
        }
        var i = 0;
        while (m.vertexCount > i) {
          i++;
          reg46++;
          if (vl.length <= p) {
            var x = 0;
          }
          x = vl.bytes[p << 2];
          reg46++;
          if (vl.length <= reg46) {
            var y = 0;
          }
          y = vl.bytes[reg46 << 2];
          reg46++;
          if (vl.length <= reg46) {
            var z = 0;
          }
          z = vl.bytes[reg46 << 2];
          reg46++;
          if (vl.length <= reg46) {
            var nx = 0;
          }
          nx = vl.bytes[reg46 << 2];
          reg46++;
          if (vl.length <= reg46) {
            var ny = 0;
          }
          ny = vl.bytes[reg46 << 2];
          reg46++;
          if (vl.length <= reg46) {
            var nz = 0;
          }
          nz = vl.bytes[reg46 << 2];
          var tx = 1;
          var ty = 0;
          var tz = 0;
          if (this.enableNormalMaps) {
            reg46++;
            if (vl.length <= reg46) {
            }
            tx = vl.bytes[reg46 << 2];
            reg46++;
            if (vl.length <= reg46) {
            }
            ty = vl.bytes[reg46 << 2];
            reg46++;
            if (vl.length <= reg46) {
            }
            tz = vl.bytes[reg46 << 2];
          }
          reg46++;
          if (vl.length <= reg46) {
            var u = 0;
          }
          u = vl.bytes[reg46 << 2];
          reg46++;
          if (vl.length <= reg46) {
            var v = 0;
          }
          v = vl.bytes[reg46 << 2];
          var pt.x = x;
          var pt.y = y;
          var pt.z = z;
          pt.y = pt.x * pos._12 + pt.y * pos._22 + pt.z * pos._32 + pos._42;
          pt.z = pt.x * pos._13 + pt.y * pos._23 + pt.z * pos._33 + pos._43;
          pt.x = pt.x * pos._11 + pt.y * pos._21 + pt.z * pos._31 + pos._41;
          // push@200
          // push@200
          // push@200
          model.bounds.xMin = pt.x;
          model.bounds.xMax = pt.x;
          model.bounds.yMin = pt.y;
          model.bounds.yMax = pt.y;
          model.bounds.zMin = pt.z;
          model.bounds.zMax = pt.z;
          var _this.x = nx;
          var _this.y = ny;
          var _this.z = nz;
          _this.x = _this.x * pos._11 + _this.y * pos._21 + _this.z * pos._31;
          _this.y = _this.x * pos._12 + _this.y * pos._22 + _this.z * pos._32;
          _this.z = _this.x * pos._13 + _this.y * pos._23 + _this.z * pos._33;
          // math_sqrt@15808
          var len = 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
          // push@200
          // push@200
          // push@200
          if (this.enableNormalMaps) {
            // math_sqrt@15808
            var tlen = math_sqrt(tx * tx + ty * ty + tz * tz);
            _this.x = tx * pos._11 + ty * pos._21 + tz * pos._31;
            _this.y = tx * pos._12 + ty * pos._22 + tz * pos._32;
            _this.z = tx * pos._13 + ty * pos._23 + tz * pos._33;
            // math_sqrt@15808
            len = tlen * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
            // push@200
            // push@200
            // push@200
          }
          // push@200
          // push@200
          var k = 0;
          while (extra > k) {
            k++;
            reg78++;
            if (vl.length <= reg46) {
            }
            // push@200
          }
        }
        while (m.indexCount > 0) {
          i = 0;
          i++;
          if (data.indexes.length <= i) {
          }
          // push@234
        }
        startVertex = startVertex + m.vertexCount;
        startIndex = startIndex + m.indexCount;
      }
    }
    return model;
  }

  function makeId(cy: Int, _: Int): Int {
    return cx && 65535 || cy && 65535 << 16;
  }

  function getChunk(y: Float, create: Float, _: other): h3d.scene.WorldChunk {
    create = if (create == null) {
      false;
    } else {
      create;
    };
    // math_floor@619
    var ix = math_floor(x / this.chunkSize);
    // math_floor@619
    var iy = math_floor(y / this.chunkSize);
    if (0 > ix) {
      ix = 0;
    }
    if (0 > iy) {
      iy = 0;
    }
    var cid = ix && 65535 || iy && 65535 << 16;
    // get@2580
    var c = this.chunks.get(cid);
    if (c == null) {
      if (create) {
        c = new h3d.scene.WorldChunk@23582(ix, iy);
        c.x = ix * this.chunkSize;
        c.y = iy * this.chunkSize;
        // addChild@3909
        this.addChild(c.root);
        // set@2579
        this.chunks.set(cid, c);
        if (this.chunksBounds.xMin > ix) {
          this.chunksBounds.xMin = ix;
        }
        if (this.chunksBounds.yMin > iy) {
          this.chunksBounds.yMin = iy;
        }
        if (ix > this.chunksBounds.xMax) {
          this.chunksBounds.xMax = ix;
        }
        if (iy > this.chunksBounds.yMax) {
          this.chunksBounds.yMax = iy;
        }
        // push@64
      }
    }
    return c;
  }

  function initChunkSoil(_: h3d.scene.WorldChunk) {}

  function initChunkElements(_: h3d.scene.WorldChunk) {
    while (c.elements.length > 0) {
      if (c.elements.length <= 0) {
        var e = null;
      }
      e = c.elements.array[0];
      0++;
      var model = e.model;
      while (model.geometries.length > 0) {
        if (model.geometries.length <= 0) {
          var g = null;
        }
        g = model.geometries.array[0];
        0++;
        // get@2580
        var b = c.buffers.get(g.m.bits);
        if (b == null) {
          var bp = new h3d.prim.BigPrimitive@2285([missing expr], null);
          bp.hasTangents = this.enableNormalMaps;
          b = new h3d.scene.Mesh@794(bp, null, c.root);
          b.name = g.m.name;
          // set@2579
          c.buffers.set(g.m.bits, b);
          // initMaterial@30597
          this.initMaterial(b, g.m);
        }
        // check@14
        if (h3d.prim.$BigPrimitive.check(b.primitive)) {
          var p = b.primitive;
        }
        p = null;
        if (e.optimized) {
          var m = e.transform;
          var scale = m._33;
          // math_atan2@16707
          var rotZ = math_atan2(m._12 / scale, m._11 / scale);
          // addSub@4499
          addSub(p, model.buf, model.idx, g.startVertex, g.startIndex / 3, g.vertexCount, g.indexCount / 3, m._41, m._42, m._43, rotZ, scale, model.format.stride, 0, 0, 1, null);
        }
        // addSub@4499
        addSub(p, model.buf, model.idx, g.startVertex, g.startIndex / 3, g.vertexCount, g.indexCount / 3, 0, 0, 0, 0, 0, model.format.stride, 0, 0, 1, e.transform);
      }
    }
  }

  function cleanChunk(_: h3d.scene.WorldChunk) {
    if (!c.initialized) {
      return;
    }
    c.initialized = false;
    // iterator@2584
    var b = c.buffers.iterator();
    while (b.hasNext()) {
      b = b.next();
      if (b != null) {
        if (b.parent != null) {
          // removeChild@3915
          b.parent.removeChild(b);
        }
      }
    }
    c.buffers = new haxe.ds.IntMap@344();
  }

  function addChunkBounds(model: h3d.scene.WorldChunk, mat: h3d.scene.WorldModel, _: h3d.MatrixImpl) {
    var b = new h3d.col.Bounds@672();
    b.xMin = model.bounds.xMin;
    b.xMax = model.bounds.xMax;
    b.yMin = model.bounds.yMin;
    b.yMax = model.bounds.yMax;
    b.zMin = model.bounds.zMin;
    b.zMax = model.bounds.zMax;
    // transform@4245
    b.transform(mat);
    c.bounds.xMin = b.xMin;
    c.bounds.xMax = b.xMax;
    c.bounds.yMin = b.yMin;
    c.bounds.yMax = b.yMax;
    c.bounds.zMin = b.zMin;
    c.bounds.zMax = b.zMax;
  }

  function initMaterial(mat: h3d.scene.Mesh, _: h3d.scene.WorldMaterial) {
    // set_texture@4578
    mesh.material.textureShader.constModified = true;
    if (mat.killAlpha != null) {
    }
    mesh.material.textureShader.killAlpha__ = false;
    mesh.material.textureShader.killAlphaThreshold__ = mat.killAlpha;
    // set_enableLights@3489
    // set_castShadows@4571
    if (mat.culling) {
    }
    // set_culling@3494
    // set_depthWrite@3495
    // set_depthTest@3497
    while (mat.shaders.length > 0) {
      if (mat.shaders.length <= 0) {
        var s = null;
      }
      s = mat.shaders.array[0];
      0++;
      // addShader@3472
    }
    if (mat.spec != null) {
      if (this.specularInAlpha) {
        mesh.material.textureShader.constModified = true;
        mesh.material.textureShader.specularAlpha__ = true;
      }
    } else {
      mesh.material.mshader.specularAmount__ = 0;
    }
    if (this.enableNormalMaps) {
    }
  }

  function dispose() {
    while (this.allChunks.length > 0) {
      if (this.allChunks.length <= 0) {
        var c = null;
      }
      c = this.allChunks.array[0];
      0++;
      // dispose@30576
      c.dispose();
    }
    // alloc_array@333
    // <none>@334
    this.allChunks = <none>(alloc_array([missing expr], 0));
    this.chunks = new haxe.ds.IntMap@344();
    while (this.bigTextures.length > 0) {
      if (this.bigTextures.length <= 0) {
        var b = null;
      }
      b = this.bigTextures.array[0];
      0++;
      // dispose@29937
      b.diffuse.dispose();
      if (b.spec != null) {
        // dispose@29937
        b.spec.dispose();
      }
      if (b.normal != null) {
        // dispose@29937
        b.normal.dispose();
      }
    }
    // alloc_array@333
    // <none>@334
    this.bigTextures = <none>(alloc_array([missing expr], 0));
    this.textures = new haxe.ds.StringMap@137();
    if (this.autoCollect) {
      // closure : noGarbage@30579
      h3d.$Engine.CURRENT.mem.garbage = () -> {
      };
    }
  }

  function onContextLost() {
    while (this.allChunks.length > 0) {
      if (this.allChunks.length <= 0) {
        var c = null;
      }
      c = this.allChunks.array[0];
      0++;
      // cleanChunk@30595
      this.cleanChunk(c);
    }
  }

  function getFormat(_: h3d.scene.WorldModel): hxd.BufferFormat {
    return model.format;
  }

  function add(x: h3d.scene.WorldModel, y: Float, z: Float, scale: Float, rotation: other, _: other) {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    rotation = if (rotation == null) {
      0;
    } else {
      rotation;
    };
    // getChunk@30592
    var c = this.getChunk(x, y, true);
    var m = new h3d.MatrixImpl@649();
    // initScale@4154
    m.initScale(scale, reg10, reg11);
    // rotate@4159
    m.rotate(0, 0, rotation);
    // translate@4157
    m.translate(x, y, z);
    // push@64
    // addChunkBounds@30596
    this.addChunkBounds(c, model, m);
  }

  function addTransform(mat: h3d.scene.WorldModel, _: h3d.MatrixImpl) {
    // getChunk@30592
    var c = this.getChunk(mat._41, mat._42, true);
    // push@64
    // addChunkBounds@30596
    this.addChunkBounds(c, model, mat);
  }

  function syncRec(_: h3d.scene.RenderContext) {
    // syncRec@3932
    this.syncRec(ctx);
    while (this.allChunks.length > 0) {
      if (this.allChunks.length <= 0) {
        var c = null;
      }
      c = this.allChunks.array[0];
      0++;
      if (!ctx.computingStatic) {
        // hasBounds@4209
        var visible = ctx.camera.frustum.hasBounds(c.bounds);
      }
      visible = true;
      if (!visible) {
        c.root.flags = c.root.flags || 4;
      }
      c.root.flags = c.root.flags && 4 ^ -1;
      if (visible) {
        c.lastFrame = ctx.frame;
        // initChunk@30604
        this.initChunk(c);
      }
    }
  }

  function initChunk(_: h3d.scene.WorldChunk) {
    if (!c.initialized) {
      c.initialized = true;
      // initChunkSoil@30593
      this.initChunkSoil(c);
      // initChunkElements@30594
      this.initChunkElements(c);
    }
  }

  function getWorldBounds(_: h3d.col.Bounds): h3d.col.Bounds {
    if (b == null) {
      b = new h3d.col.Bounds@672();
    }
    while (this.allChunks.length > 0) {
      if (this.allChunks.length <= 0) {
        var c = null;
      }
      c = this.allChunks.array[0];
      0++;
      b.xMin = c.bounds.xMin;
      b.xMax = c.bounds.xMax;
      b.yMin = c.bounds.yMin;
      b.yMax = c.bounds.yMax;
      b.zMin = c.bounds.zMin;
      b.zMax = c.bounds.zMax;
    }
    return b;
  }
}

static function <none>(i1: hl.types.ArrayBytes_Float, i2: Int, _: Int): Int {
  if (i1.length <= i2) {
  }
  if (i1.length <= reg2) {
  }
  return 1;
  return -1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

