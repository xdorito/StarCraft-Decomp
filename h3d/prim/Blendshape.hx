// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.Blendshape {
  var refCount: Int;
  var hmdModel: h3d.prim.HMDModel;
  var shapes: hl.types.ArrayObj;
  var inputMapping: hl.types.ArrayObj;
  var shapesBytes: hl.types.ArrayObj;
  var offsetsBuffer: hl.types.ArrayBytes_hl_F32;
  var gpuOffsets: h3d.Buffer;

  static function __constructor__(hmdModel: h3d.prim.Blendshape, _: h3d.prim.HMDModel) {
    // alloc_array@333
    // <none>@334
    this.shapesBytes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.inputMapping = <none>(alloc_array([missing expr], 0));
    this.refCount = 0;
    this.hmdModel = hmdModel;
    // get_data@4685
    if (hmdModel.get_data().vertexFormat.hasLowPrecision) {
      // thrown@23
      throw thrown("Blend shape doesn't support low precision")
    }
    // get_data@4685
    var vertexFormat = hmdModel.get_data().vertexFormat;
    var geoId = 0;
    while (hmdModel.lib.header.geometries.length > 0) {
      if (hmdModel.lib.header.geometries.length <= 0) {
        var g = null;
      }
      g = hmdModel.lib.header.geometries.array[0];
      var gIdx = 0;
      gIdx++;
      // get_data@4685
      if (g == hmdModel.get_data()) {
        geoId = gIdx;
      }
    }
    // alloc_array@333
    // <none>@334
    while (hmdModel.lib.header.shapes.length > 0) {
      if (hmdModel.lib.header.shapes.length <= 0) {
        var s = null;
      }
      s = hmdModel.lib.header.shapes.array[0];
      0++;
      if (s.geom == geoId) {
        // push@64
      }
    }
    this.shapes = <none>(alloc_array([missing expr], 0));
    while (this.shapes.length > 0) {
      s = 0;
      s++;
      if (this.shapes.length <= s) {
        var s1 = null;
      }
      s1 = this.shapes.array[s];
      var size = s1.vertexCount * s1.vertexFormat.strideBytes;
      // alloc@350
      var vertexBytes = alloc(size);
      // get_data@4685
      size = hmdModel.get_data().vertexCount << 2;
      // alloc@350
      var remapBytes = alloc(size);
      // push@64
      // push@64
    }
    var input = new haxe.iterators.ArrayIterator@8845(vertexFormat.inputs);
    while (input.hasNext()) {
      var input1 = input.next();
      while (this.shapes.length > 0) {
        s = 0;
        s++;
        var offset = 0;
        if (this.shapes.length <= s) {
        }
        var i = new haxe.iterators.ArrayIterator@8845(this.shapes.array[s].vertexFormat.inputs);
        while (i.hasNext()) {
          var i1 = i.next();
          if (i1.name == input1.name) {
            if (this.inputMapping.length <= s) {
            }
            // set@533
            this.inputMapping.array[s].set(i1.name, offset);
          }
          if (i1.type == 9) {
          }
          offset = offset + i1.type;
        }
      }
    }
  }

  function incref() {
    this.refCount++;
    this.refCount = this.refCount;
    if (this.refCount == 1) {
      // alloc@4672
      this.alloc();
    }
  }

  function decref() {
    this.refCount--;
    this.refCount = this.refCount;
    if (this.refCount <= 0) {
      this.refCount = 0;
      // dispose@4671
      this.dispose();
    }
  }

  function dispose() {
    // disposeFloats@4511
    get().disposeFloats(this.offsetsBuffer);
    get().<field1>(this.gpuOffsets);
  }

  function alloc() {
    // get_data@4685
    // allocFloats@4510
    this.offsetsBuffer = get().allocFloats(3 * this.hmdModel.get_data().vertexCount * this.shapes.length);
    var flagOffset = 31;
    var pos = 0;
    while (this.shapes.length > 0) {
      var sIdx = 0;
      sIdx++;
      if (this.shapesBytes.length <= sIdx) {
        var sp = null;
      }
      sp = this.shapesBytes.array[sIdx];
      var offsetIdx = 0;
      var idx = 0;
      while (this.shapes.array[sIdx].indexCount > offsetIdx) {
        if (this.shapes.length <= sIdx) {
        }
        // getInt32@361
        var affectedVId = sp.remapBytes.getInt32(idx << 2);
        var reachEnd = false;
        while (!reachEnd) {
          if (affectedVId >> flagOffset != 0) {
          }
          reachEnd = false;
          if (reachEnd) {
            affectedVId = affectedVId ^ 1 << flagOffset;
          }
          var inputIdx = 0;
          var offsetInput = 0;
          if (this.shapes.length <= sIdx) {
          }
          var input = new haxe.iterators.ArrayIterator@8845(this.shapes.array[sIdx].vertexFormat.inputs);
          while (input.hasNext()) {
            input = input.next();
            if (input.type == 9) {
            }
            while (input.type > 0) {
              var sizeIdx = 0;
              sizeIdx++;
              if (input.name != "position") {
                continue;
              }
              if (this.shapes.length <= sIdx) {
              }
              // getFloat@358
              var offset = sp.vertexBytes.getFloat(offsetIdx * this.shapes.array[sIdx].vertexFormat.stride + offsetInput + sizeIdx << 2);
              // get_data@4685
              pos = sIdx * this.hmdModel.get_data().vertexCount * 3 + affectedVId * 3 + sizeIdx;
              if (this.offsetsBuffer.length <= pos) {
                // __expand@230
                this.offsetsBuffer.__expand(pos);
              }
              this.offsetsBuffer.bytes[pos << 2] = offset;
            }
            if (input.type == 9) {
            }
            offsetInput = offsetInput + input.type;
            inputIdx++;
          }
          idx++;
          // get_data@4685
          if (this.hmdModel.get_data().vertexCount > idx) {
            // getInt32@361
            affectedVId = sp.remapBytes.getInt32(idx << 2);
          }
        }
        offsetIdx++;
      }
    }
    // ofFloats@4503
    this.gpuOffsets = get().ofFloats(this.offsetsBuffer, get_POS3D(), 3);
  }

  function getBlendShapeIndex(_: <none>): Int {
    while (this.shapes.length > 0) {
      if (this.shapes.length <= 0) {
        var s = null;
      }
      s = this.shapes.array[0];
      var idx = 0;
      idx++;
      if (s.name == name) {
        return idx;
      }
    }
    return -1;
  }

  function getBlendshapeName(_: Int): <none> {
    if (this.shapes.length <= idx) {
    }
    return this.shapes.array[idx].name;
  }

  function getBlendshapeCount(): Int {
    if (this.hmdModel.lib.header.shapes == null) {
      return 0;
    }
    return this.shapes.length;
  }

  function getBlendshapeInstance(_: h3d.scene.Mesh): h3d.prim.BlendshapeInstance {
    return new h3d.prim.BlendshapeInstance@795(this, mesh);
  }
}

class h3d.prim.BlendshapeInstance {
  var mesh: h3d.scene.Mesh;
  var blendshape: h3d.prim.Blendshape;
  var shader: h3d.shader.Blendshape;
  var weightsBuffer: hl.types.ArrayBytes_hl_F32;
  var gpuWeights: h3d.Buffer;

  static function __constructor__(blendshape: h3d.prim.BlendshapeInstance, mesh: h3d.prim.Blendshape, _: h3d.scene.Mesh) {
    this.blendshape = blendshape;
    this.mesh = mesh;
    if (blendshape.shapes.length > 0) {
      if (blendshape.shapes.length > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= blendshape.shapes.length - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(blendshape.shapes.length - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[blendshape.shapes.length - 1 << 2] = 0;
      }
    }
    this.weightsBuffer = new hl.types.ArrayBytes_hl_F32@34();
    // alloc@4651
    this.alloc();
  }

  function setBlendshapeWeight(weight: <none>, _: Float) {
    // getBlendShapeIndex@4673
    var idx = this.blendshape.getBlendShapeIndex(name);
    if (idx == -1) {
      return;
    }
    // createShader@4649
    this.createShader();
    // applyShader@4650
    this.applyShader();
    if (this.weightsBuffer.length <= idx) {
      // __expand@230
      this.weightsBuffer.__expand(idx);
    }
    this.weightsBuffer.bytes[idx << 2] = weight;
    // uploadFloats@2692
    uploadFloats(this.gpuWeights, this.weightsBuffer, 0, this.blendshape.shapes.length, 0);
  }

  function setBlendshapeWeights(_: hl.types.ArrayBytes_Float) {
    // createShader@4649
    this.createShader();
    // applyShader@4650
    this.applyShader();
    while (weights.length > 0) {
      if (weights.length <= 0) {
        var w = 0;
      }
      w = weights.bytes[0 << 3];
      var wIdx = 0;
      wIdx++;
      if (this.weightsBuffer.length <= wIdx) {
        // __expand@230
        this.weightsBuffer.__expand(wIdx);
      }
      this.weightsBuffer.bytes[wIdx << 2] = w;
    }
    // uploadFloats@2692
    uploadFloats(this.gpuWeights, this.weightsBuffer, 0, this.blendshape.shapes.length, 0);
  }

  function createShader() {
    if (this.shader == null) {
      this.shader = new h3d.shader.Blendshape@796();
      this.shader.shapeCount__ = this.blendshape.shapes.length;
      // get_data@4685
      this.shader.vcount__ = this.blendshape.hmdModel.get_data().vertexCount;
      this.shader.offsets__ = this.blendshape.gpuOffsets;
      this.shader.weights__ = this.gpuWeights;
    }
  }

  function applyShader() {
    while (this.mesh.children(null, false).length > 0) {
      if (this.mesh.children(null, false).length <= 0) {
        var m = null;
      }
      m = this.mesh.children(null, false).array[0];
      0++;
      // getShader@3478
      if (m.passes.getShader(h3d.shader.$Blendshape) != null) {
        var hasShader = true;
      }
      hasShader = false;
      if (!hasShader) {
        // addShader@3472
      }
    }
  }

  function alloc() {
    // incref@4669
    this.blendshape.incref();
    // ofFloats@4503
    this.gpuWeights = get().ofFloats(this.weightsBuffer, get_INDEX32(), 3);
    // createShader@4649
    this.createShader();
    // applyShader@4650
    this.applyShader();
  }

  function dispose() {
    // decref@4670
    this.blendshape.decref();
    get().<field1>(this.gpuWeights);
  }
}

class h3d.prim.$Blendshape extends hl.Class {

  dynamic function __constructor__(_: h3d.prim.HMDModel) {
    // alloc_array@333
    // <none>@334
    this.shapesBytes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.inputMapping = <none>(alloc_array([missing expr], 0));
    this.refCount = 0;
    this.hmdModel = hmdModel;
    // get_data@4685
    if (hmdModel.get_data().vertexFormat.hasLowPrecision) {
      // thrown@23
      throw thrown("Blend shape doesn't support low precision")
    }
    // get_data@4685
    var vertexFormat = hmdModel.get_data().vertexFormat;
    var geoId = 0;
    while (hmdModel.lib.header.geometries.length > 0) {
      if (hmdModel.lib.header.geometries.length <= 0) {
        var g = null;
      }
      g = hmdModel.lib.header.geometries.array[0];
      var gIdx = 0;
      gIdx++;
      // get_data@4685
      if (g == hmdModel.get_data()) {
        geoId = gIdx;
      }
    }
    // alloc_array@333
    // <none>@334
    while (hmdModel.lib.header.shapes.length > 0) {
      if (hmdModel.lib.header.shapes.length <= 0) {
        var s = null;
      }
      s = hmdModel.lib.header.shapes.array[0];
      0++;
      if (s.geom == geoId) {
        // push@64
      }
    }
    this.shapes = <none>(alloc_array([missing expr], 0));
    while (this.shapes.length > 0) {
      s = 0;
      s++;
      if (this.shapes.length <= s) {
        var s1 = null;
      }
      s1 = this.shapes.array[s];
      var size = s1.vertexCount * s1.vertexFormat.strideBytes;
      // alloc@350
      var vertexBytes = alloc(size);
      // get_data@4685
      size = hmdModel.get_data().vertexCount << 2;
      // alloc@350
      var remapBytes = alloc(size);
      // push@64
      // push@64
    }
    var input = new haxe.iterators.ArrayIterator@8845(vertexFormat.inputs);
    while (input.hasNext()) {
      var input1 = input.next();
      while (this.shapes.length > 0) {
        s = 0;
        s++;
        var offset = 0;
        if (this.shapes.length <= s) {
        }
        var i = new haxe.iterators.ArrayIterator@8845(this.shapes.array[s].vertexFormat.inputs);
        while (i.hasNext()) {
          var i1 = i.next();
          if (i1.name == input1.name) {
            if (this.inputMapping.length <= s) {
            }
            // set@533
            this.inputMapping.array[s].set(i1.name, offset);
          }
          if (i1.type == 9) {
          }
          offset = offset + i1.type;
        }
      }
    }
  }
}

class h3d.prim.$BlendshapeInstance extends hl.Class {

  dynamic function __constructor__(mesh: h3d.prim.Blendshape, _: h3d.scene.Mesh) {
    this.blendshape = blendshape;
    this.mesh = mesh;
    if (blendshape.shapes.length > 0) {
      if (blendshape.shapes.length > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= blendshape.shapes.length - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(blendshape.shapes.length - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[blendshape.shapes.length - 1 << 2] = 0;
      }
    }
    this.weightsBuffer = new hl.types.ArrayBytes_hl_F32@34();
    // alloc@4651
    this.alloc();
  }
}

