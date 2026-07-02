// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.$NoiseGenerator extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.turbulenceScale = 1;
    this.turbulence = 0;
    this.offset = 0.5;
    this.gain = 2;
    this.lacunarity = 2;
    this.persist = 0.5;
    this.octaves = 1;
    this.size = 512;
    this.repeat = "Both";
    this.brightness = 0;
    this.contrast = 0;
    this.normals = false;
    this.channels = 1;
    this.scale = 1;
    this.mode = "Perlin";
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$NoiseGenerator.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 31)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "seed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "channels", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "normals", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "contrast", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "brightness", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "repeat", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[8] = {defaultValue: 512, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "octaves", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[10] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "persist", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[11] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "lacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[12] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "gain", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[13] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "offset", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "turbulence", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "turbulenceScale", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "inverse", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[22] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[23] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 31)[24] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 31)[25] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[26] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 31)[30] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$NoiseGenerator.serializablePropsFields = <none>(alloc_array([missing expr], 31));
    }
    return hrt.prefab.l2d.$NoiseGenerator.serializablePropsFields;
  }
}

class hrt.prefab.l2d.$NoiseShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.turbulenceScale__ = 0;
    this.turbulence__ = 0;
    this.brightness__ = 0;
    this.contrast__ = 0;
    this.inverse__ = 0;
    this.offset__ = 0;
    this.gain__ = 0;
    this.lacunarity__ = 2;
    this.persist__ = 0.5;
    this.scale__ = 8;
    this.seed__ = 0;
    this.repeat__ = 0;
    this.normals__ = false;
    this.mode__ = 0;
    this.octaves__ = 1;
    this.channels__ = 1;
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.l2d.NoiseGenerator extends hrt.prefab.Object2D {
  var seed: Int;
  var mode: <none>;
  var scale: Float;
  var channels: Int;
  var normals: Bool;
  var contrast: Float;
  var brightness: Float;
  var repeat: <none>;
  var size: Int;
  var octaves: Int;
  var persist: Float;
  var lacunarity: Float;
  var gain: Float;
  var offset: Float;
  var turbulence: Float;
  var turbulenceScale: Float;
  var inverse: Bool;
  var tex: h3d.mat.Texture;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l2d.NoiseGenerator, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.turbulenceScale = 1;
    this.turbulence = 0;
    this.offset = 0.5;
    this.gain = 2;
    this.lacunarity = 2;
    this.persist = 0.5;
    this.octaves = 1;
    this.size = 512;
    this.repeat = "Both";
    this.brightness = 0;
    this.contrast = 0;
    this.normals = false;
    this.channels = 1;
    this.scale = 1;
    this.mode = "Perlin";
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$NoiseGenerator.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 31)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "seed", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "channels", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "normals", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "contrast", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "brightness", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "repeat", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[8] = {defaultValue: 512, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "octaves", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[10] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "persist", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[11] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "lacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[12] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "gain", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[13] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "offset", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "turbulence", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "turbulenceScale", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "inverse", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[22] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[23] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 31)[24] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 31)[25] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[26] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 31)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 31)[30] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$NoiseGenerator.serializablePropsFields = <none>(alloc_array([missing expr], 31));
    }
    return hrt.prefab.l2d.$NoiseGenerator.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    // random@386
    this.seed = random(100);
  }

  function updateTexture(_: h3d.mat.Texture) {
    var e = h3d.$Engine.CURRENT;
    // pushTarget@2552
    pushTarget(e, t, null, null, null);
    if (e.needFlushTarget) {
      // doFlushTarget@2558
      e.doFlushTarget();
    }
    var pass = new h3d.pass.ScreenFx@972(new hrt.prefab.l2d.NoiseShader@26901(), null);
    pass.shader.seed__ = this.seed;
    pass.shader.constModified = true;
    if (this.normals) {
    }
    pass.shader.channels__ = this.channels;
    pass.shader.constModified = true;
    pass.shader.octaves__ = this.octaves;
    var scale = this.size * this.scale * this.scale / 16;
    // math_round@16697
    pass.shader.scale__ = math_round(scale * 0.5) * 2;
    pass.shader.persist__ = this.persist;
    pass.shader.lacunarity__ = this.lacunarity;
    if (this.mode != null) {
      if (this.mode.length == 6) {
        // string_compare@2484
      }
    }
    if (string_compare(this.mode.bytes, "Perlin", this.mode.length) != 0) {
      if (this.mode != null) {
        if (this.mode.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.mode.bytes, "Ridged", this.mode.length) != 0) {
    } else {
      pass.shader.gain__ = this.gain;
      pass.shader.offset__ = this.offset;
    }
    pass.shader.constModified = true;
    pass.shader.mode__ = 1;
    pass.shader.contrast__ = this.contrast;
    pass.shader.brightness__ = this.brightness;
    pass.shader.constModified = true;
    pass.shader.normals__ = this.normals;
    if (this.inverse) {
    }
    pass.shader.inverse__ = 0;
    if (this.repeat != null) {
      if (this.repeat.length == 4) {
        // string_compare@2484
      }
    }
    if (string_compare(this.repeat.bytes, "Both", this.repeat.length) != 0) {
      if (this.repeat != null) {
        if (this.repeat.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.repeat.bytes, "None", this.repeat.length) != 0) {
      if (this.repeat != null) {
        if (this.repeat.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.repeat.bytes, "X", this.repeat.length) != 0) {
      if (this.repeat != null) {
        if (this.repeat.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.repeat.bytes, "Y", this.repeat.length) != 0) {
    }
    pass.shader.constModified = true;
    pass.shader.repeat__ = 2;
    pass.shader.turbulence__ = this.turbulence * 16 / this.size;
    pass.shader.turbulenceScale__ = this.turbulenceScale;
    // render@6564
    pass.render();
    // dispose@6565
    pass.dispose();
    // popTarget@2556
    e.popTarget();
  }

  function toTexture(): h3d.mat.Texture {
    if (this.tex != null) {
      return this.tex;
    }
    [missing expr][0] = [unknown enum variant];
    this.tex = new h3d.mat.Texture@340(this.size, this.size, [missing expr], null);
    if (this.tex.flags && 16 == 0) {
    }
    // updateTexture@31579
    this.updateTexture(this.tex);
    var e = h3d.$Engine.CURRENT;
    // closure capture
    <construct0>().0 = e;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32649
    this.tex.realloc = (_: other) -> {
      // closure : <none>@32650
      // delay@2867
    };
    return this.tex;
  }

  function reload(_: Dynamic) {
    if (this.tex != null) {
      // dispose@2617
      this.tex.dispose();
      this.tex = null;
    }
    // reload@4774
    this.reload(p);
  }

  function makeTile(_: h3d.mat.Texture): h2d.Tile {
    // fromTexture@8488
    var t = fromTexture(tex);
    if (tex.flags && 16 != 0) {
      return t;
    }
    if (this.repeat != "Both") {
    }
    if (this.repeat == "X") {
    }
    if (this.repeat != "Both") {
    }
    if (this.repeat == "Y") {
    }
    // sub@8464
    return sub(t, 0, 0, tex.width, tex.height, null, null);
  }

  function makeInstance() {
    [missing expr][0] = [unknown enum variant];
    this.tex = new h3d.mat.Texture@340(this.size, this.size, [missing expr], null);
    var bmp = new h2d.Bitmap@1107([missing expr], this.shared.current2d);
    if (this.tex.flags && 16 == 0) {
    }
    this.local2d = bmp;
  }

  function destroy() {
    // dispose@2617
    this.tex.dispose();
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root2d == null) {
      this.shared.current2d = new h2d.Object@425(null);
      this.shared.root2d = new h2d.Object@425(null);
    }
    // __makeInternal@6459
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6471
    this.copyFromDynamic(obj);
    if (obj["seed"] != null) {
    }
    this.seed = 0;
    if (obj["mode"] != null) {
    }
    this.mode = "Perlin";
    if (obj["scale"] != null) {
    }
    this.scale = 1;
    if (obj["channels"] != null) {
    }
    this.channels = 1;
    if (obj["normals"] != null) {
    }
    if (obj["normals"]) {
    }
    this.normals = false;
    if (obj["contrast"] != null) {
    }
    this.contrast = 0;
    if (obj["brightness"] != null) {
    }
    this.brightness = 0;
    if (obj["repeat"] != null) {
    }
    this.repeat = "Both";
    if (obj["size"] != null) {
    }
    this.size = 512;
    if (obj["octaves"] != null) {
    }
    this.octaves = 1;
    if (obj["persist"] != null) {
    }
    this.persist = 0.5;
    if (obj["lacunarity"] != null) {
    }
    this.lacunarity = 2;
    if (obj["gain"] != null) {
    }
    this.gain = 2;
    if (obj["offset"] != null) {
    }
    this.offset = 0.5;
    if (obj["turbulence"] != null) {
    }
    this.turbulence = 0;
    if (obj["turbulenceScale"] != null) {
    }
    this.turbulenceScale = 1;
    if (obj["inverse"] != null) {
    }
    if (obj["inverse"]) {
    }
    this.inverse = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
    obj = obj;
    this.seed = obj.seed;
    this.mode = obj.mode;
    this.scale = obj.scale;
    this.channels = obj.channels;
    this.normals = obj.normals;
    this.contrast = obj.contrast;
    this.brightness = obj.brightness;
    this.repeat = obj.repeat;
    this.size = obj.size;
    this.octaves = obj.octaves;
    this.persist = obj.persist;
    this.lacunarity = obj.lacunarity;
    this.gain = obj.gain;
    this.offset = obj.offset;
    this.turbulence = obj.turbulence;
    this.turbulenceScale = obj.turbulenceScale;
    this.inverse = obj.inverse;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    if (this.seed != 0) {
      obj["seed"] = this.seed;
    }
    if (this.mode != "Perlin") {
      obj["mode"] = this.mode;
    }
    if (this.scale != 1) {
      obj["scale"] = this.scale;
    }
    if (this.channels != 1) {
      obj["channels"] = this.channels;
    }
    if (this.normals != false) {
      obj["normals"] = this.normals;
    }
    if (this.contrast != 0) {
      obj["contrast"] = this.contrast;
    }
    if (this.brightness != 0) {
      obj["brightness"] = this.brightness;
    }
    if (this.repeat != "Both") {
      obj["repeat"] = this.repeat;
    }
    if (this.size != 512) {
      obj["size"] = this.size;
    }
    if (this.octaves != 1) {
      obj["octaves"] = this.octaves;
    }
    if (this.persist != 0.5) {
      obj["persist"] = this.persist;
    }
    if (this.lacunarity != 2) {
      obj["lacunarity"] = this.lacunarity;
    }
    if (this.gain != 2) {
      obj["gain"] = this.gain;
    }
    if (this.offset != 0.5) {
      obj["offset"] = this.offset;
    }
    if (this.turbulence != 0) {
      obj["turbulence"] = this.turbulence;
    }
    if (this.turbulenceScale != 1) {
      obj["turbulenceScale"] = this.turbulenceScale;
    }
    if (this.inverse != false) {
      obj["inverse"] = this.inverse;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6474
    this.postCloneInit();
  }
}

static function <none>(_: other) {
  h3d.$Engine.CURRENT = reg0.0;
  // setCurrent@2996
  reg0.0.window.setCurrent();
  // updateTexture@31579
  reg0.1.updateTexture(reg0.1.tex);
}

static function <none>(_: other) {
  // closure : <none>@32650
  // delay@2867
}

