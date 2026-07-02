// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.Blur extends hrt.prefab.Prefab {
  var radius: Float;
  var quality: Float;
  var gain: Float;
  var linear: Float;
  var image: <none>;
  var zoom: Int;
  var pass: h3d.pass.Blur;
  var bitmap: h2d.Bitmap;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Blur.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "quality", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "gain", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "linear", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "image", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "zoom", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 13)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 13)[7] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 13)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Blur.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.l2d.$Blur.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l2d.Blur, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.zoom = 1;
    this.linear = 0;
    this.gain = 1;
    this.quality = 1;
    this.radius = 1;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  function makeFilter(): h2d.filter.Blur {
    var f = new h2d.filter.Blur@11296(this.radius, this.gain, this.quality, null);
    return f;
  }

  function apply(ctx: h3d.mat.Texture, _: h3d.impl.RenderContext): h3d.mat.Texture {
    if (this.radius == 0) {
      return t;
    }
    if (this.pass == null) {
      this.pass = new h3d.pass.Blur@1219(null, null, null, null);
    }
    // set_radius@9328
    // set_gain@9330
    // set_linear@9331
    // apply@9335
    this.pass.apply(ctx, t, null);
    return t;
  }

  function makeInstance() {
    this.bitmap = new h2d.Bitmap@1107(null, this.shared.current2d);
    // syncBitmap@25431
    this.syncBitmap();
    // set_visible@3102
  }

  function editorRemoveInstanceObjects() {
    if (this.bitmap != null) {
      if (this.bitmap.parent != null) {
        this.bitmap.parent.visible(this.bitmap);
      }
    }
    // editorRemoveInstanceObjects@4800
    this.editorRemoveInstanceObjects();
  }

  function syncBitmap() {
    if (this.image != null) {
      // fromTexture@8488
      var t = fromTexture(this.shared.root2d(this.image, null));
    } else {
      // genChecker@2888
      // fromTexture@8488
      t = fromTexture(genChecker(16));
      // setSize@8470
      t.setSize(256, 256);
    }
    // math_ceil@621
    // math_floor@619
    t.dx = -math_ceil(t.width + t.x) - math_floor(t.x) >> 1;
    // math_ceil@621
    // math_floor@619
    t.dy = -math_ceil(t.height + t.y) - math_floor(t.y) >> 1;
    // set_tile@10266
    // makeFilter@25428
    // set_filter@3095
    this.bitmap.smooth = true;
    if (this.image == null) {
    }
    // set_tileWrap@3326
    this.bitmap.posChanged = true;
    this.bitmap.scaleX = this.zoom;
    this.bitmap.posChanged = true;
    this.bitmap.scaleY = this.zoom;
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
    if (obj["radius"] != null) {
    }
    this.radius = 1;
    if (obj["quality"] != null) {
    }
    this.quality = 1;
    if (obj["gain"] != null) {
    }
    this.gain = 1;
    if (obj["linear"] != null) {
    }
    this.linear = 0;
    this.image = obj["image"];
    if (obj["zoom"] != null) {
    }
    this.zoom = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.radius = obj.radius;
    this.quality = obj.quality;
    this.gain = obj.gain;
    this.linear = obj.linear;
    this.image = obj.image;
    this.zoom = obj.zoom;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.radius != 1) {
      obj["radius"] = this.radius;
    }
    if (this.quality != 1) {
      obj["quality"] = this.quality;
    }
    if (this.gain != 1) {
      obj["gain"] = this.gain;
    }
    if (this.linear != 0) {
      obj["linear"] = this.linear;
    }
    if (this.image != null) {
      obj["image"] = this.image;
    }
    if (this.zoom != 1) {
      obj["zoom"] = this.zoom;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
  }
}

