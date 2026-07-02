// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$Text3DMesh extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.text2d = null;
    this.text2d = new h2d.Text@1108(get(), null);
    var prim = new hrt.prefab.l3d.Text3DPrimitive@27754();
    // __constructor__@4413
    __constructor__(this, prim, null, parent);
    // checkText2DPrim@26379
    this.checkText2DPrim();
  }
}

class hrt.prefab.l3d.$Text3DPrimitive extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@8571
    __constructor__(this);
  }
}

class hrt.prefab.l3d.$SignedDistanceField3D extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.color__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.smoothing__ = 0.041666666666666664;
    this.alphaCutoff__ = 0.5;
  }
}

class hrt.prefab.l3d.Text3DMesh extends h3d.scene.Mesh {
  var text2d: h2d.Text;

  static function __constructor__(parent: hrt.prefab.l3d.Text3DMesh, _: h3d.scene.Object) {
    this.text2d = null;
    this.text2d = new h2d.Text@1108(get(), null);
    var prim = new hrt.prefab.l3d.Text3DPrimitive@27754();
    // __constructor__@4413
    __constructor__(this, prim, null, parent);
    // checkText2DPrim@26379
    this.checkText2DPrim();
  }

  function checkText2DPrim() {
    if (this.text2d.glyphs.content != this.primitive) {
      // dispose@8558
      this.text2d.glyphs.content.dispose();
      // check@14
      if (hrt.prefab.l3d.$Text3DPrimitive.check(this.primitive)) {
      }
      this.text2d.glyphs.content = null;
    }
  }

  function get_font(): h2d.Font {
    return this.text2d.font;
  }

  function set_font(_: h2d.Font): h2d.Font {
    // checkText2DPrim@26379
    this.checkText2DPrim();
    return f;
  }

  function get_text(): <none> {
    return this.text2d.text;
  }

  function set_text(_: <none>): <none> {
    this.text2d.maxWidth(text, null);
    return text;
  }
}

class hrt.prefab.l3d.Text3DPrimitive extends h2d.TileLayerContent {

  static function __constructor__(_: hrt.prefab.l3d.Text3DPrimitive) {
    // __constructor__@8571
    __constructor__(this);
  }

  function add(y: Float, r: Float, g: Float, b: Float, a: Float, t: Float, _: h2d.Tile) {
    var sx = x + t.dx;
    var sy = y + t.dy;
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    // push@200
    x = x + t.dx;
    y = y + t.dy;
    this.xMin = x;
    this.yMin = y;
    x = x + t.width;
    y = y + t.height;
    this.xMax = x;
    this.yMax = y;
  }

  function alloc(_: h3d.Engine) {
    if (this.tmp == null) {
      // clear@8543
      this.clear();
      return;
    }
    if (this.tmp.length > 0) {
      if (this.useAllocatorLimit > this.tmp.length) {
        // ofFloats@4503
      } else {
        // ofFloats@2744
      }
      this.buffer = ofFloats(this.tmp, get_POS3D_NORMAL_UV(), null);
    }
  }

  function render(_: h3d.Engine) {
    if (this.tmp != null) {
    }
    if (this.tmp.length == 0) {
      return;
    }
    if (this.buffer != null) {
    }
    if (this.buffer.vbuf == null) {
      // alloc@33549
      this.alloc(engine);
    }
    // getQuadIndexes@2674
    // renderBuffer@2536
    renderBuffer(engine, this.buffer, engine.mem.getQuadIndexes(this.buffer.vertices), 2, 0, this.buffer.vertices >> 1);
  }

  function getBounds(): h3d.col.Bounds {
    var bounds = new h3d.col.Bounds@672();
    bounds.xMin = this.xMin;
    bounds.yMin = this.yMin;
    bounds.zMin = 0;
    bounds.xMax = this.xMax;
    bounds.yMax = this.yMax;
    bounds.zMax = 0.1;
    return bounds;
  }

  function getCollider(): h3d.col.Collider {
    // getBounds@33551
    return this.getBounds();
  }
}

class hrt.prefab.l3d.Text3D extends hrt.prefab.Object3D {
  var color: Int;
  var size: Int;
  var cutoff: Float;
  var smoothing: Float;
  var letterSpacing: Float;
  var align: Int;
  var pathFont: <none>;
  var contentText: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  dynamic function loadFont(): h2d.Font {
    var f = hrt.prefab.l3d.$Text3D.defaultLoadFont(this.pathFont, this.size, this.cutoff, this.smoothing);
    if (f == null) {
      if (this.pathFont != null) {
        if (this.pathFont.length > 0) {
          // load@11797
          // to@11792
          var font = hxd.res.$Loader.currentInstance.load(this.pathFont).to(hxd.res.$BitmapFont);
          // toSdfFont@18290
          return toSdfFont(font, this.size, 4, this.cutoff, this.smoothing);
        }
      }
      return null;
    }
    return f;
  }

  dynamic function loadText(): <none> {
    var str = hrt.prefab.l3d.$Text3D.defaultLoadText(this.contentText);
    if (str == null) {
      return this.contentText;
    }
    return str;
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Text3D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 25)[0] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[1] = {defaultValue: 12, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[2] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "cutoff", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[3] = {defaultValue: 0.03125, hasSetter: false, meta: new dynobj@10325(), name: "smoothing", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "letterSpacing", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "align", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "pathFont", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[7] = {defaultValue: "Empty string", hasSetter: false, meta: new dynobj@10325(), name: "contentText", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 25)[18] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 25)[19] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 25)[24] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Text3D.serializablePropsFields = <none>(alloc_array([missing expr], 25));
    }
    return hrt.prefab.l3d.$Text3D.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.Text3D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    if (this.loadFont == null) {
      // closure : loadFont@33572
      this.loadFont = this.loadFont;
    }
    if (this.loadText == null) {
      // closure : loadText@33573
      this.loadText = this.loadText;
    }
    this.contentText = "Empty string";
    this.align = 0;
    this.letterSpacing = 0;
    this.smoothing = 0.03125;
    this.cutoff = 0.5;
    this.size = 12;
    this.color = 16777215;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function defaultLoadFont(pathFont: <none>, size: Int, cutoff: Float, smoothing: Float): h2d.Font {
    return null;
  }

  static function defaultLoadText(id: <none>): <none> {
    return null;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    if (this.pathFont != null) {
    }
    if (this.pathFont.length == 0) {
      return;
    }
    var text = this.loadText();
    if (text != null) {
    }
    if (text.length == 0) {
      return;
    }
    var mesh = this.local3d;
    var h2dFont = this.loadFont();
    // set_font@26381
    var text2d = mesh.text2d;
    // set_letterSpacing@8378
    text2d.smooth = true;
    switch (this.align) {
      case 1:
      case 2:
    }
    // set_textAlign@8377
    // set_text@26383
    // setDefaultColor@8535
    text2d.glyphs.setDefaultColor(this.color, 1);
    // set_texture@4578
    // set_castShadows@4571
    // setPassName@3465
    mesh.material.passes.setPassName("afterTonemapping");
    // getShader@3478
    var shader = mesh.material.passes.getShader(hrt.prefab.l3d.$SignedDistanceField3D);
    if (shader != null) {
      // removeShader@3476
    }
    shader = new hrt.prefab.l3d.SignedDistanceField3D@27760();
    shader.alphaCutoff__ = this.cutoff;
    shader.smoothing__ = this.smoothing;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var mesh = new hrt.prefab.l3d.Text3DMesh@21757(parent3d);
    return mesh;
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
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["color"] != null) {
    }
    this.color = 16777215;
    if (obj["size"] != null) {
    }
    this.size = 12;
    if (obj["cutoff"] != null) {
    }
    this.cutoff = 0.5;
    if (obj["smoothing"] != null) {
    }
    this.smoothing = 0.03125;
    if (obj["letterSpacing"] != null) {
    }
    this.letterSpacing = 0;
    if (obj["align"] != null) {
    }
    this.align = 0;
    this.pathFont = obj["pathFont"];
    if (obj["contentText"] != null) {
    }
    this.contentText = "Empty string";
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.color = obj.color;
    this.size = obj.size;
    this.cutoff = obj.cutoff;
    this.smoothing = obj.smoothing;
    this.letterSpacing = obj.letterSpacing;
    this.align = obj.align;
    this.pathFont = obj.pathFont;
    this.contentText = obj.contentText;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.color != 16777215) {
      obj["color"] = this.color;
    }
    if (this.size != 12) {
      obj["size"] = this.size;
    }
    if (this.cutoff != 0.5) {
      obj["cutoff"] = this.cutoff;
    }
    if (this.smoothing != 0.03125) {
      obj["smoothing"] = this.smoothing;
    }
    if (this.letterSpacing != 0) {
      obj["letterSpacing"] = this.letterSpacing;
    }
    if (this.align != 0) {
      obj["align"] = this.align;
    }
    if (this.pathFont != null) {
      obj["pathFont"] = this.pathFont;
    }
    if (this.contentText != "Empty string") {
      obj["contentText"] = this.contentText;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

