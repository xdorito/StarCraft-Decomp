// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.NpcObject extends h3d.scene.Object {
  var woman: Bool;
  var body: h3d.scene.Object;
  var face: h3d.scene.Object;
  var hair: h3d.scene.Object;
  var accessories: haxe.ds.StringMap;
  var showHelmet: Bool;
  var showGear: Bool;
  var showWatch: Bool;
  var showFacialAccessory: Bool;
  var exprAnim: h3d.anim.Animation;
  var allowBlink: Bool;
  var blinkAnim: h3d.anim.Animation;
  var blinkTime: Float;

  static function __constructor__(parent: prefab.NpcObject, _: h3d.scene.Object) {
    this.blinkTime = 0;
    this.allowBlink = true;
    this.showFacialAccessory = true;
    this.showWatch = true;
    this.showGear = true;
    this.showHelmet = true;
    // __constructor__@3962
    __constructor__(this, parent);
  }

  function set_showHelmet(_: Bool): Bool {
    this.showHelmet = b;
    // showAccessory@10356
    this.showAccessory("Helmet", b);
    if (this.accessories != null) {
      // get@532
      if (this.accessories.get("Helmet") != null) {
        if (this.hair != null) {
          if (!b) {
            this.hair.flags = this.hair.flags || 2;
          } else {
            this.hair.flags = this.hair.flags && 2 ^ -1;
          }
        }
      }
    }
    return b;
  }

  function set_showGear(_: Bool): Bool {
    this.showGear = b;
    // showAccessory@10356
    this.showAccessory("Gear", b);
    return b;
  }

  function set_showWatch(_: Bool): Bool {
    this.showWatch = b;
    // showAccessory@10356
    this.showAccessory("Watch", b);
    return b;
  }

  function set_showFacialAccessory(_: Bool): Bool {
    this.showFacialAccessory = b;
    // showAccessory@10356
    this.showAccessory("Facial Accessories", b);
    return b;
  }

  function showAccessory(b: <none>, _: Bool) {
    if (this.accessories != null) {
      // get@532
      var a = this.accessories.get(cat);
      if (a != null) {
        if (b) {
          a.flags = a.flags || 2;
        } else {
          a.flags = a.flags && 2 ^ -1;
        }
      }
    }
  }

  function playAnimation(_: h3d.anim.Animation): h3d.anim.Animation {
    return this.body.flags(a);
  }

  function switchToAnimation(_: h3d.anim.Animation): h3d.anim.Animation {
    return this.body.lastFrame(a);
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (this.allowBlink) {
      this.blinkTime = this.blinkTime - ctx.elapsedTime;
      this.blinkTime = random() * 8 + 2;
      var curAnim = this.face.currentAnimation;
      var blink = this.face.flags(this.blinkAnim);
      // closure capture
      <construct0>().0 = curAnim;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@38628
      blink.onAnimEnd = (_: other) -> {
      };
    }
  }
}

class prefab.$NpcObject extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.blinkTime = 0;
    this.allowBlink = true;
    this.showFacialAccessory = true;
    this.showWatch = true;
    this.showGear = true;
    this.showHelmet = true;
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class prefab.$Npc extends hl.Class {
  var getSkinColors_colors: hl.types.ArrayBytes_Int;
  var CHARA_DIR: <none>;
  var preferedMaleColors: haxe.ds.IntMap;
  var preferedFemaleColors: haxe.ds.IntMap;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getAccessoriesOptions(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // string@388
    // __add__@21
    var dir = "Accessories/" + string(category);
    // alloc_array@333
    // <none>@334
    var acc = <none>(alloc_array([missing expr], 0));
    // getDir@14450
    while (getDir(dir).length > 0) {
      if (getDir(dir).length <= 0) {
        var f = null;
      }
      f = getDir(dir).array[0];
      0++;
      // __add__@21
      // __add__@21
      // __add__@21
      // isDirectory@442
      if (isDirectory(get_CHARA_DIR_PATH() + dir + "/" + f)) {
        // push@64
      }
    }
    // concat@60
    options = options.concat(acc);
    return options;
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Npc.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 31)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dummy", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "face", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "faceColor", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cloth", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mat", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "pose", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "hair", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "hairColor", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "hairColor2", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "eyeColor", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "woman", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "expr", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "accessories", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "locomotion", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      prefab.$Npc.serializablePropsFields = <none>(alloc_array([missing expr], 31));
    }
    return prefab.$Npc.serializablePropsFields;
  }

  dynamic function getHairColorOptions(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var hairColors = <none>(alloc_array([missing expr], 0));
    // __add__@21
    // load@11797
    // toPrefab@11790
    if (null == null) {
    } else {
      // closure : <none>@25333
    }
    // findAll@4790
    while (findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "hairColors.prefab").toPrefab().reloadedVersion(), prefab.$Hair, null.<none>, null, null).length > 0) {
      if (findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "hairColors.prefab").toPrefab().reloadedVersion(), prefab.$Hair, null.<none>, null, null).length <= 0) {
        var p = null;
      }
      p = findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "hairColors.prefab").toPrefab().reloadedVersion(), prefab.$Hair, null.<none>, null, null).array[0];
      0++;
      // push@64
    }
    // concat@60
    options = options.concat(hairColors);
    return options;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.isFPS = false;
    this.locomotion = true;
    this.faceColor = 0;
    this.face = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSkinOptions(category: <none>, options: hl.types.ArrayObj): hl.types.ArrayObj {
    options = if (options != null) {
      options;
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "None";
      // <none>@334
      <none>(alloc_array([missing expr], 1));
    };
    // string@388
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    var clothPrefix = string(cloth) + "_" + string(category) + "_Skin";
    // getDir@14450
    while (getDir("../Materials_Library/MaterialLibrary_Characters").length > 0) {
      if (getDir("../Materials_Library/MaterialLibrary_Characters").length <= 0) {
        var f = null;
      }
      f = getDir("../Materials_Library/MaterialLibrary_Characters").array[0];
      0++;
      if (cloth != null) {
        // startsWith@15800
        if (startsWith(f, clothPrefix)) {
          // endsWith@16270
          if (endsWith(f, "_Albedo.png")) {
            // substr@8
            var m = f.substr(clothPrefix.length, f.length - 11 + clothPrefix.length);
            // push@64
          }
        }
      }
    }
    return options;
  }

  dynamic function getDir(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // __add__@21
    // load@11797
    // alloc_array@333
    // <none>@334
    while (hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().l > hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().i) {
      reg17++;
      hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().i = reg17;
      if (hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().a.length <= hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().i) {
      }
      // push@64
    }
    while (reg18.length > 0) {
      reg21++;
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var x = null;
      }
      x = <none>(alloc_array([missing expr], 0)).array[0];
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function getEyeColorOptions(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var eyeColors = <none>(alloc_array([missing expr], 0));
    // __add__@21
    // load@11797
    // toPrefab@11790
    if (null == null) {
    } else {
      // closure : <none>@25344
    }
    // findAll@4790
    while (findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "eyeColors.prefab").toPrefab().reloadedVersion(), prefab.$Eye, null.<none>, null, null).length > 0) {
      if (findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "eyeColors.prefab").toPrefab().reloadedVersion(), prefab.$Eye, null.<none>, null, null).length <= 0) {
        var p = null;
      }
      p = findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "eyeColors.prefab").toPrefab().reloadedVersion(), prefab.$Eye, null.<none>, null, null).array[0];
      0++;
      // push@64
    }
    // concat@60
    options = options.concat(eyeColors);
    return options;
  }

  dynamic function getClothOptions(): hl.types.ArrayObj {
    forPersona = if (forPersona == null) {
      false;
    } else {
      forPersona;
    };
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // getDir@14450
    while (getDir("Clothes").length > 0) {
      if (getDir("Clothes").length <= 0) {
        var f = null;
      }
      f = getDir("Clothes").array[0];
      0++;
      if (forPersona) {
        // indexOf@5
        if (0 > f.indexOf("FlightSuit_", null)) {
          continue;
        }
      }
      // __add__@21
      // __add__@21
      // isDirectory@442
      if (isDirectory(get_CHARA_DIR_PATH() + "Clothes/" + f)) {
        // push@64
      }
    }
    return options;
  }

  dynamic function getSkinColorCount(): Int {
    return getSkinColors().length;
  }

  dynamic function get_CHARA_DIR_PATH(): <none> {
    // __add__@21
    return "res/" + prefab.$Npc.CHARA_DIR;
  }

  dynamic function getSkinColors(): hl.types.ArrayBytes_Int {
    if (prefab.$Npc.getSkinColors_colors == null) {
      // __add__@21
      // load@11797
      // toImage@11788
      // getPixels@7797
      var pixels = hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "skinColors.png").toImage().getPixels(null, null);
      // alloc_bytes@14396
      // allocI32@53
      while (pixels.width > 0) {
        var i = 0;
        i++;
        // getPixel@2912
        // push@302
      }
      prefab.$Npc.getSkinColors_colors = allocI32(alloc_bytes(0), 0);
    }
    return prefab.$Npc.getSkinColors_colors;
  }

  dynamic function getFaceCount(): Int {
    var maxFaces = 1;
    // getDir@14450
    while (getDir("Basemeshes").length > 0) {
      if (getDir("Basemeshes").length <= 0) {
        var f = null;
      }
      f = getDir("Basemeshes").array[0];
      0++;
      var r = new EReg@256("^ModelFace([0-9]+)_([WM])\.fbx$", "");
      // match@607
      if (r.match(f)) {
        // matched@608
        if (r.matched(2) == "W") {
        }
        if (false == woman) {
          // matched@608
          // parseInt@389
          var fid = parseInt(r.matched(1));
          if (fid != null) {
            if (fid > maxFaces) {
              maxFaces = fid;
            }
          }
        }
      }
    }
    return maxFaces;
  }

  dynamic function getHairOptions(all: other): hl.types.ArrayObj {
    all = if (all == null) {
      true;
    } else {
      all;
    };
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var otherOptions = <none>(alloc_array([missing expr], 0));
    // getDir@14450
    while (getDir("Hair").length > 0) {
      if (getDir("Hair").length <= 0) {
        var f = null;
      }
      f = getDir("Hair").array[0];
      0++;
      // endsWith@16270
      var isW = endsWith(f, "_W.fbx");
      if (!isW) {
        // endsWith@16270
        if (!endsWith(f, "_M.fbx")) {
          continue;
        }
      }
      // substr@8
      f = f.substr(0, -6);
      if (woman != isW) {
        // push@64
      }
      // push@64
    }
    if (all) {
      // concat@60
      return options.concat(otherOptions);
    }
    return options;
  }

  dynamic function getPreferedFaceColor(face: Int): Int {
    if (woman) {
    }
    // get@2580
    return prefab.$Npc.preferedMaleColors.get(face);
  }
}

class prefab.Npc extends hrt.prefab.Object3D {
  var dummy: Bool;
  var face: Int;
  var faceColor: Int;
  var cloth: <none>;
  var mat: <none>;
  var pose: <none>;
  var hair: <none>;
  var hairColor: <none>;
  var hairColor2: <none>;
  var eyeColor: <none>;
  var woman: Bool;
  var expr: <none>;
  var accessories: hl.types.ArrayObj;
  var locomotion: Bool;
  var isFPS: Bool;
  var obj: prefab.NpcObject;
  static var getSkinColors_colors: hl.types.ArrayBytes_Int;
  static var CHARA_DIR: <none>;
  static var preferedMaleColors: haxe.ds.IntMap;
  static var preferedFemaleColors: haxe.ds.IntMap;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getAccessoriesOptions(category: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // string@388
    // __add__@21
    var dir = "Accessories/" + string(category);
    // alloc_array@333
    // <none>@334
    var acc = <none>(alloc_array([missing expr], 0));
    // getDir@14450
    while (getDir(dir).length > 0) {
      if (getDir(dir).length <= 0) {
        var f = null;
      }
      f = getDir(dir).array[0];
      0++;
      // __add__@21
      // __add__@21
      // __add__@21
      // isDirectory@442
      if (isDirectory(get_CHARA_DIR_PATH() + dir + "/" + f)) {
        // push@64
      }
    }
    // concat@60
    options = options.concat(acc);
    return options;
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Npc.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 31)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "dummy", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "face", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "faceColor", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cloth", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mat", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "pose", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "hair", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "hairColor", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "hairColor2", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "eyeColor", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "woman", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "expr", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "accessories", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "locomotion", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 31)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[20] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[21] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 31)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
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
      prefab.$Npc.serializablePropsFields = <none>(alloc_array([missing expr], 31));
    }
    return prefab.$Npc.serializablePropsFields;
  }

  static function getHairColorOptions(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var hairColors = <none>(alloc_array([missing expr], 0));
    // __add__@21
    // load@11797
    // toPrefab@11790
    if (null == null) {
    } else {
      // closure : <none>@25333
    }
    // findAll@4790
    while (findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "hairColors.prefab").toPrefab().reloadedVersion(), prefab.$Hair, null.<none>, null, null).length > 0) {
      if (findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "hairColors.prefab").toPrefab().reloadedVersion(), prefab.$Hair, null.<none>, null, null).length <= 0) {
        var p = null;
      }
      p = findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "hairColors.prefab").toPrefab().reloadedVersion(), prefab.$Hair, null.<none>, null, null).array[0];
      0++;
      // push@64
    }
    // concat@60
    options = options.concat(hairColors);
    return options;
  }

  static function __constructor__(parent: prefab.Npc, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.isFPS = false;
    this.locomotion = true;
    this.faceColor = 0;
    this.face = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSkinOptions(cloth: <none>, category: <none>, options: hl.types.ArrayObj): hl.types.ArrayObj {
    options = if (options != null) {
      options;
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "None";
      // <none>@334
      <none>(alloc_array([missing expr], 1));
    };
    // string@388
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    var clothPrefix = string(cloth) + "_" + string(category) + "_Skin";
    // getDir@14450
    while (getDir("../Materials_Library/MaterialLibrary_Characters").length > 0) {
      if (getDir("../Materials_Library/MaterialLibrary_Characters").length <= 0) {
        var f = null;
      }
      f = getDir("../Materials_Library/MaterialLibrary_Characters").array[0];
      0++;
      if (cloth != null) {
        // startsWith@15800
        if (startsWith(f, clothPrefix)) {
          // endsWith@16270
          if (endsWith(f, "_Albedo.png")) {
            // substr@8
            var m = f.substr(clothPrefix.length, f.length - 11 + clothPrefix.length);
            // push@64
          }
        }
      }
    }
    return options;
  }

  static function getDir(dir: <none>): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    // __add__@21
    // load@11797
    // alloc_array@333
    // <none>@334
    while (hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().l > hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().i) {
      reg17++;
      hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().i = reg17;
      if (hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().a.length <= hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + dir).entry.<field7>().i) {
      }
      // push@64
    }
    while (reg18.length > 0) {
      reg21++;
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var x = null;
      }
      x = <none>(alloc_array([missing expr], 0)).array[0];
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function getEyeColorOptions(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var eyeColors = <none>(alloc_array([missing expr], 0));
    // __add__@21
    // load@11797
    // toPrefab@11790
    if (null == null) {
    } else {
      // closure : <none>@25344
    }
    // findAll@4790
    while (findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "eyeColors.prefab").toPrefab().reloadedVersion(), prefab.$Eye, null.<none>, null, null).length > 0) {
      if (findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "eyeColors.prefab").toPrefab().reloadedVersion(), prefab.$Eye, null.<none>, null, null).length <= 0) {
        var p = null;
      }
      p = findAll(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "eyeColors.prefab").toPrefab().reloadedVersion(), prefab.$Eye, null.<none>, null, null).array[0];
      0++;
      // push@64
    }
    // concat@60
    options = options.concat(eyeColors);
    return options;
  }

  static function getClothOptions(forPersona: other): hl.types.ArrayObj {
    forPersona = if (forPersona == null) {
      false;
    } else {
      forPersona;
    };
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // getDir@14450
    while (getDir("Clothes").length > 0) {
      if (getDir("Clothes").length <= 0) {
        var f = null;
      }
      f = getDir("Clothes").array[0];
      0++;
      if (forPersona) {
        // indexOf@5
        if (0 > f.indexOf("FlightSuit_", null)) {
          continue;
        }
      }
      // __add__@21
      // __add__@21
      // isDirectory@442
      if (isDirectory(get_CHARA_DIR_PATH() + "Clothes/" + f)) {
        // push@64
      }
    }
    return options;
  }

  static function getSkinColorCount(): Int {
    return getSkinColors().length;
  }

  static function get_CHARA_DIR_PATH(): <none> {
    // __add__@21
    return "res/" + prefab.$Npc.CHARA_DIR;
  }

  static function getSkinColors(): hl.types.ArrayBytes_Int {
    if (prefab.$Npc.getSkinColors_colors == null) {
      // __add__@21
      // load@11797
      // toImage@11788
      // getPixels@7797
      var pixels = hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "skinColors.png").toImage().getPixels(null, null);
      // alloc_bytes@14396
      // allocI32@53
      while (pixels.width > 0) {
        var i = 0;
        i++;
        // getPixel@2912
        // push@302
      }
      prefab.$Npc.getSkinColors_colors = allocI32(alloc_bytes(0), 0);
    }
    return prefab.$Npc.getSkinColors_colors;
  }

  static function getFaceCount(woman: Bool): Int {
    var maxFaces = 1;
    // getDir@14450
    while (getDir("Basemeshes").length > 0) {
      if (getDir("Basemeshes").length <= 0) {
        var f = null;
      }
      f = getDir("Basemeshes").array[0];
      0++;
      var r = new EReg@256("^ModelFace([0-9]+)_([WM])\.fbx$", "");
      // match@607
      if (r.match(f)) {
        // matched@608
        if (r.matched(2) == "W") {
        }
        if (false == woman) {
          // matched@608
          // parseInt@389
          var fid = parseInt(r.matched(1));
          if (fid != null) {
            if (fid > maxFaces) {
              maxFaces = fid;
            }
          }
        }
      }
    }
    return maxFaces;
  }

  static function getHairOptions(woman: Bool, all: other): hl.types.ArrayObj {
    all = if (all == null) {
      true;
    } else {
      all;
    };
    // alloc_array@333
    // <none>@334
    var options = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var otherOptions = <none>(alloc_array([missing expr], 0));
    // getDir@14450
    while (getDir("Hair").length > 0) {
      if (getDir("Hair").length <= 0) {
        var f = null;
      }
      f = getDir("Hair").array[0];
      0++;
      // endsWith@16270
      var isW = endsWith(f, "_W.fbx");
      if (!isW) {
        // endsWith@16270
        if (!endsWith(f, "_M.fbx")) {
          continue;
        }
      }
      // substr@8
      f = f.substr(0, -6);
      if (woman != isW) {
        // push@64
      }
      // push@64
    }
    if (all) {
      // concat@60
      return options.concat(otherOptions);
    }
    return options;
  }

  static function getPreferedFaceColor(woman: Bool, face: Int): Int {
    if (woman) {
    }
    // get@2580
    return prefab.$Npc.preferedMaleColors.get(face);
  }

  function get_element(): other {
    return this.props;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function set_isFPS(_: Bool): Bool {
    if (b) {
      this.accessories = null;
    }
    this.isFPS = b;
    return b;
  }

  function set_showHelmet(_: Bool): Bool {
    if (this.obj != null) {
      // set_showHelmet@10352
    }
    return b;
  }

  function set_showGear(_: Bool): Bool {
    if (this.obj != null) {
      // set_showGear@10353
    }
    return b;
  }

  function set_showWatch(_: Bool): Bool {
    if (this.obj != null) {
      // set_showWatch@10354
    }
    return b;
  }

  function set_showFacialAccessory(_: Bool): Bool {
    if (this.obj != null) {
      // set_showFacialAccessory@10355
    }
    return b;
  }

  function get_showHelmet(): Bool {
    if (this.obj != null) {
      return this.obj.showHelmet;
    }
    return null;
  }

  function get_showGear(): Bool {
    if (this.obj != null) {
      return this.obj.showGear;
    }
    return null;
  }

  function get_showWatch(): Bool {
    if (this.obj != null) {
      return this.obj.showWatch;
    }
    return null;
  }

  function get_showFacialAccessory(): Bool {
    if (this.obj != null) {
      return this.obj.showFacialAccessory;
    }
    return null;
  }

  function getAccessory(_: <none>): other {
    if (this.accessories != null) {
      while (this.accessories.length > 0) {
        if (this.accessories.length <= 0) {
        }
        0++;
        if (this.accessories.array[0].cat == category) {
          break;
        }
      }
      return this.accessories.array[0];
    }
    return null;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    this.obj = new prefab.NpcObject@1153(parent);
    return new prefab.NpcObject@1153(parent);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    reg2.updateInstance(propName);
    if (this.obj != null) {
    }
    if (null != null) {
    }
    var frame = if (null != null) {
      null.frame;
    } else {
      null;
    };
    // removeChildren@3916
    this.local3d.removeChildren();
    if (this.woman) {
    }
    // __add__@21
    var suffix = "" + ".fbx";
    if (this.woman) {
    }
    // __add__@21
    var suffix_m = "_M" + ".fbx";
    if (this.woman) {
    }
    // __add__@21
    var suffix_other = "_W" + ".fbx";
    // alloc_array@333
    // <none>@334
    var toRem = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var removeMat = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = toRem;
    // closure capture
    <construct0>().1 = removeMat;
    // closure : <none>@25345
    if (removeMat.length <= 0) {
      // __expand@84
      removeMat.__expand(0);
    }
    removeMat.array[0] = (o: other, name: h3d.scene.Object, _: <none>) -> {
      // check@14
      var mm = if (h3d.scene.$MultiMaterial.check(name)) {
        name;
      } else {
        null;
      };
      if (mm != null) {
        while (mm.materials.length > 0) {
          if (mm.materials.length <= 0) {
            var m = null;
          }
          m = mm.materials.array[0];
          var i = 0;
          i++;
          if (m != null) {
            // indexOf@5
            if (0 <= m.name.indexOf(reg2, null)) {
              if (mm.materials.length <= i) {
                // __expand@84
                mm.materials.__expand(i);
              }
              mm.materials.array[i] = null;
            }
          }
        }
      } else {
        // check@14
        m = if (h3d.scene.$Mesh.check(name)) {
          name;
        } else {
          null;
        };
        if (m != null) {
        }
        if (null != null) {
          // indexOf@5
          if (0 <= m.material.name.indexOf(reg2, null)) {
            if (m.children.length == 0) {
              // push@64
            } else {
              m.material = null;
            }
          }
        }
      }
      while (name.children.length > 0) {
        reg11++;
        if (name.children.length <= 0) {
          o = null;
        }
        o = name.children.array[0];
        if (o.1.length <= 0) {
        }
        o.1.array[0](o, reg2);
      }
    };
    this.obj.woman = this.woman;
    if (this.cloth == null) {
    }
    // __add__@21
    // __add__@21
    if (this.isFPS) {
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // loadModel@4828
    this.obj.body = this.shared.loadModel(prefab.$Npc.CHARA_DIR + "Clothes/" + this.cloth + "/Model" + "" + suffix, null);
    if (removeMat.length <= 0) {
    }
    removeMat.array[0](this.obj.body, "Face");
    if (removeMat.length <= 0) {
    }
    removeMat.array[0](this.obj.body, "Eye");
    // closure : <none>@25346
    var loadSubSkin = reg2.<none>;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    this.obj.face = loadSubSkin(prefab.$Npc.CHARA_DIR + "Basemeshes/ModelFace" + this.face + suffix_m);
    if (removeMat.length <= 0) {
    }
    removeMat.array[0](this.obj.face, "Basemesh");
    if (this.dummy) {
      var dummyShader = new shaders.DummyNpcShader@16883();
      // getMeshes@3905
      // getMeshes@3905
      // concat@60
      var meshes = this.obj.face.getMeshes(null).concat(this.obj.body.getMeshes(null));
      while (meshes.length > 0) {
        if (meshes.length <= 0) {
          var m = null;
        }
        m = meshes.array[0];
        0++;
        // check@14
        if (h3d.scene.$MultiMaterial.check(m)) {
          var multi = m;
        }
        multi = null;
        if (multi != null) {
          while (multi.materials.length > 0) {
            var i = 0;
            i++;
            if (multi.materials.length <= i) {
              m = null;
            }
            m = multi.materials.array[i];
            if (m == null) {
              continue;
            }
            // addShader@3472
          }
        }
      }
    }
    var color = new h3d.shader.ColorMult@2319();
    var colors = getSkinColors();
    if (colors.length <= this.faceColor) {
    }
    color.color__.x = colors.bytes[0 << 2] >> 16 && 255 / 255;
    color.color__.y = colors.bytes[0 << 2] >> 8 && 255 / 255;
    color.color__.z = colors.bytes[0 << 2] && 255 / 255;
    color.color__.w = colors.bytes[0 << 2] >> 24 / 255;
    // concat@60
    while (this.obj.face.children(null, null).concat(this.obj.body.children(null, null)).length > 0) {
      if (this.obj.face.children(null, null).concat(this.obj.body.children(null, null)).length <= 0) {
        m = null;
      }
      m = this.obj.face.children(null, null).concat(this.obj.body.children(null, null)).array[0];
      0++;
      // indexOf@5
      if (0 > m.name.indexOf("Face", null)) {
        // indexOf@5
      }
      if (0 <= m.name.indexOf("Basemesh", null)) {
        // addShader@3472
      }
    }
    if (this.hair != null) {
      try {
        // __add__@21
        // __add__@21
        // __add__@21
        // loadModel@4828
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(this.obj.face.children(null, null).concat(this.obj.body.children(null, null)).array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
        var first = caught(this.obj.face.children(null, null).concat(this.obj.body.children(null, null)).array[0]).__exceptionMessage();
        try {
          // __add__@21
          // __add__@21
          // __add__@21
          // loadModel@4828
        }
        // caught@2493
        // isOfType@387
        if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
          try {
            // __add__@21
            // __add__@21
            // __add__@21
            // loadModel@4828
          }
          // caught@2493
          // isOfType@387
          if (isOfType(caught(caught([missing expr]).__exceptionMessage()).__exceptionMessage(), hxd.fs.$NotFound)) {
            // thrown@23
            throw thrown(first)
          }
          throw caught([missing expr]).__exceptionMessage()
        } else {
          throw [missing expr]
        }
      } else {
        throw this.obj.face.children(null, null).concat(this.obj.body.children(null, null)).array[0]
      }
      this.obj.hair = this.shared.loadModel(prefab.$Npc.CHARA_DIR + "Hair/" + this.hair + suffix_other, true);
      // setRotation@3948
      this.obj.hair.setRotation(-1.5707963267948966, 0, 0);
      // set_follow@3927
      // addChild@3909
      this.obj.addChild(this.obj.hair);
      if (this.hairColor != null) {
        // __add__@21
        // load@11797
        // toPrefab@11790
        var hairColors = hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "hairColors.prefab").toPrefab().reloadedVersion();
        // closure : <none>@25364
        if (this.<none> == null) {
        } else {
          // closure : <none>@25333
        }
        // find@4788
        var hcol = find(hairColors, prefab.$Hair, this.<none>.<none>, null, null);
        if (hcol != null) {
          // updateInstance@25296
          hcol.updateInstance(null);
          if (this.hairColor2 != null) {
            // closure : <none>@25365
            if (this.<none> == null) {
            } else {
              // closure : <none>@25333
            }
            // find@4788
            var hcol2 = find(hairColors, prefab.$Hair, this.<none>.<none>, null, null);
            if (hcol2 != null) {
              var sh = hcol.tipShader;
              sh.tipColor__ = new h3d.VectorImpl@664(hcol2.tipColor >> 16 && 255 * 0.00392156862745098, hcol2.tipColor >> 8 && 255 * 0.00392156862745098, hcol2.tipColor && 255 * 0.00392156862745098);
              sh.tipOffset__ = hcol2.tipOffset;
              sh.tipMix__ = hcol2.tipMix;
            }
          }
          while (this.obj.hair.children(null, null).length > 0) {
            if (this.obj.hair.children(null, null).length <= 0) {
              var mat = null;
            }
            mat = this.obj.hair.children(null, null).array[0];
            0++;
            // applyShader@25297
            hcol.applyShader(this.obj.hair, mat, hcol.shader);
          }
        }
      }
    } else {
      this.obj.hair = null;
    }
    if (this.accessories != null) {
      this.obj.accessories = new haxe.ds.StringMap@137();
      while (this.accessories.length > 0) {
        if (this.accessories.length <= 0) {
          var ac = null;
        }
        ac = this.accessories.array[0];
        0++;
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        var model = loadSubSkin(prefab.$Npc.CHARA_DIR + "Accessories/" + ac.cat + "/" + ac.name + "/Model" + suffix);
        // addChild@3909
        this.obj.addChild(model);
        // set@533
        this.obj.accessories.set(ac.cat, model);
        model.flags = model.flags || 512;
        model.flags = model.flags || 1024;
        if (ac.skin != null) {
          if (ac.skin != "None") {
            // __add__@21
            // __add__@21
            // __add__@21
            var prefix = "/" + ac.name + "_" + ac.cat;
            if (ac.skin == "Default") {
              var skinMat = this.mat;
            }
            skinMat = ac.skin;
            while (model.children(null, null).length > 0) {
              if (model.children(null, null).length <= 0) {
                m = null;
              }
              m = model.children(null, null).array[0];
              0++;
              try {
                // get_texture@4577
                // getSkinTexture@14440
                // set_texture@4578
                // get_normalMap@4579
                // getSkinTexture@14440
                // getSkinTexture@14440
              }
              // caught@2493
              // isOfType@387
              if (!isOfType(caught(model.children(null, null).array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
                throw model.children(null, null).array[0]
              }
            }
          }
        }
        try {
          // __add__@21
          // __add__@21
          // __add__@21
          // load@11797
          // toPrefab@11790
          var setup = hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "Accessories/" + ac.cat + "/Setup.prefab").toPrefab().reloadedVersion();
        }
        // caught@2493
        // isOfType@387
        if (isOfType(caught(model.children(null, null).array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
          setup = null;
        }
        throw model.children(null, null).array[0]
        if (setup == null) {
          continue;
        }
        if (null == null) {
        }
        // closure : <none>@25366
        // find@4788
        var cst = find(setup, hrt.prefab.l3d.$Constraint, null.<none>, null, null);
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Model";
        // <none>@334
        var name = <none>(alloc_array([missing expr], 1));
        if (cst != null) {
          // split@7
          // pop@63
          var target = this.obj.body.cullingCollider(cst.target.split(".").pop());
          // set_follow@3927
          // split@7
          // pop@63
          if (name.length <= 0) {
            // __expand@84
            name.__expand(0);
          }
          name.array[0] = cst.object.split(".").pop();
        }
        // closure : <none>@25367
        if (name.<none> == null) {
        }
        // closure : <none>@24689
        // find@4788
        var pos = find(setup, hrt.prefab.$Object3D, name.<none>.<none>, null, null);
        if (pos != null) {
          // getAbsPos@4870
          // setTransform@3945
          model.setTransform(pos.getAbsPos(null));
        }
      }
    } else {
      this.obj.accessories = null;
    }
    // addChild@3909
    this.obj.addChild(this.obj.body);
    if (!this.isFPS) {
      // addChild@3909
      this.obj.addChild(this.obj.face);
    }
    if (this.eyeColor != null) {
      // __add__@21
      // load@11797
      // toPrefab@11790
      // closure : <none>@25368
      if (this.<none> == null) {
      } else {
        // closure : <none>@25344
      }
      // find@4788
      var ecol = find(hxd.res.$Loader.currentInstance.load(prefab.$Npc.CHARA_DIR + "eyeColors.prefab").toPrefab().reloadedVersion(), prefab.$Eye, this.<none>.<none>, null, null);
      if (ecol == null) {
        // __add__@21
        // thrown@23
        throw thrown("Unknown eye color #" + this.eyeColor)
      }
      // updateInstance@25335
      ecol.updateInstance(null);
      // getMaterialByName@3895
      mat = this.obj.getMaterialByName("Mat_Eyes");
      if (mat != null) {
        // removeShaders@3477
        mat.passes.removeShaders(prefab.$EyeShader);
        // applyShader@25280
        ecol.applyShader(this.obj, mat, ecol.shader);
      }
    }
    while (toRem.length > 0) {
      if (toRem.length <= 0) {
        m = null;
      }
      m = toRem.array[0];
      0++;
      if (m != null) {
        if (m.parent != null) {
          // removeChild@3915
          m.parent.removeChild(m);
        }
      }
    }
    if (this.pose != null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // loadAnimation@4829
      var a = this.shared.loadAnimation(prefab.$Npc.CHARA_DIR + "Anims/Anim_Pose" + this.pose + ".fbx");
      // srand@20919
      this.obj.body.currentAnimation.speed = 1 + srand(0.05);
      if (frame != null) {
        this.obj.body.currentAnimation.frameCount(frame);
      }
    }
    if (this.expr == null) {
      this.expr = "Neutral";
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // loadAnimation@4829
    var exprAnim = this.shared.loadAnimation(prefab.$Npc.CHARA_DIR + "Anims/Anim_Face" + this.expr + ".fbx");
    this.obj.exprAnim = exprAnim;
    // __add__@21
    // __add__@21
    // __add__@21
    // loadAnimation@4829
    this.obj.blinkAnim = this.shared.loadAnimation(prefab.$Npc.CHARA_DIR + "Anims/Anim_Blink" + this.expr + ".fbx");
    if (this.mat != null) {
      if (this.mat != "None") {
        // __add__@21
        // __add__@21
        prefix = "/" + this.cloth + "_Clothes";
        // getMaterials@3899
        while (this.obj.getMaterials(null, null).length > 0) {
          if (this.obj.getMaterials(null, null).length <= 0) {
            m = null;
          }
          m = this.obj.getMaterials(null, null).array[0];
          0++;
          try {
            // get_texture@4577
            // getSkinTexture@14440
            // set_texture@4578
            // get_normalMap@4579
            // getSkinTexture@14440
            // getSkinTexture@14440
          }
          // caught@2493
          // isOfType@387
          if (!isOfType(caught(this.obj.getMaterials(null, null).array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
            throw this.obj.getMaterials(null, null).array[0]
          }
        }
      }
    }
    if (this.mat != null) {
    }
    mat = if (this.mat == "None") {
      "";
    } else {
      this.mat;
    };
    // __add__@21
    // __add__@21
    prefix = "/" + this.cloth + "_Belt";
    // getMaterials@3899
    while (this.obj.getMaterials(null, null).length > 0) {
      if (this.obj.getMaterials(null, null).length <= 0) {
        m = null;
      }
      m = this.obj.getMaterials(null, null).array[0];
      0++;
      try {
        // get_texture@4577
        // getSkinTexture@14440
        // set_texture@4578
        // get_normalMap@4579
        // getSkinTexture@14440
        // getSkinTexture@14440
      }
      // caught@2493
      // isOfType@387
      if (!isOfType(caught(this.obj.getMaterials(null, null).array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
        throw this.obj.getMaterials(null, null).array[0]
      }
    }
    // get_showHelmet@14433
    // set_showHelmet@14429
    // get_showGear@14434
    // set_showGear@14430
    // get_showWatch@14435
    // set_showWatch@14431
    // get_showFacialAccessory@14436
    // set_showFacialAccessory@14432
  }

  function getSkinTexture(prefix: h3d.mat.Texture, mat: <none>, _: <none>): h3d.mat.Texture {
    var path = if (tex != null) {
      tex.name;
    } else {
      null;
    };
    if (path != null) {
      // indexOf@5
      var pos = path.indexOf(prefix, null);
      if (0 > pos) {
      }
    }
    if (true) {
      return tex;
    }
    // indexOf@5
    var cat = path.indexOf("_", pos + prefix.length);
    // substr@8
    // __add__@21
    // __add__@21
    // substr@8
    // __add__@21
    var npath = path.substr(0, cat) + "_Skin" + mat + path.substr(cat, null);
    // load@11797
    // toTexture@11785
    return hxd.res.$Loader.currentInstance.load(npath).toTexture();
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    reg2.edit2(ctx);
    var faceColorCount = getSkinColorCount();
    // getFaceCount@14451
    var maxFaces = getFaceCount(this.woman);
    // getHairOptions@14452
    var hairs = getHairOptions(this.woman, null);
    // alloc_array@333
    // <none>@334
    while (getHairColorOptions().length > 0) {
      if (getHairColorOptions().length <= 0) {
        var o = null;
      }
      o = getHairColorOptions().array[0];
      0++;
      // push@64
    }
    var hairColorsLabels = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (getEyeColorOptions().length > 0) {
      if (getEyeColorOptions().length <= 0) {
        o = null;
      }
      o = getEyeColorOptions().array[0];
      0++;
      // push@64
    }
    var eyeColorsLabels = <none>(alloc_array([missing expr], 0));
    // getClothOptions@14456
    var clothes = getClothOptions(null);
    // getSkinOptions@14458
    var mats = getSkinOptions(this.cloth, "Clothes", null);
    // alloc_array@333
    // <none>@334
    // getDir@14450
    while (getDir("Accessories").length > 0) {
      if (getDir("Accessories").length <= 0) {
        var f = null;
      }
      f = getDir("Accessories").array[0];
      0++;
      // __add__@21
      // __add__@21
      // isDirectory@442
      if (isDirectory(get_CHARA_DIR_PATH() + "Accessories/" + f)) {
        // push@64
      }
    }
    var kinds = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var poses = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var expressions = <none>(alloc_array([missing expr], 0));
    // getDir@14450
    while (getDir("Anims").length > 0) {
      if (getDir("Anims").length <= 0) {
        f = null;
      }
      f = getDir("Anims").array[0];
      0++;
      // startsWith@15800
      if (startsWith(f, "Anim_Pose")) {
        // substr@8
        f = f.substr(9, f.length - 13);
        // push@64
      }
      // startsWith@15800
      if (startsWith(f, "Anim_Face")) {
        // substr@8
        f = f.substr(9, f.length - 13);
        // push@64
      }
    }
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@25370
    var onChange = (pname: other, _: <none>) -> {
      if (pname.1.cloth == "None") {
        pname.1.cloth = null;
      }
      if (pname.1.mat == "None") {
        pname.1.mat = null;
      }
      if (pname.1.pose == "") {
        pname.1.pose = null;
      }
      if (pname.1.hair == "None") {
        pname.1.hair = null;
      }
      if (pname.1.hairColor == "None") {
        pname.1.hairColor = null;
      }
      if (pname.1.hairColor2 == "None") {
        pname.1.hairColor2 = null;
      }
      if (pname.1.eyeColor == "None") {
        pname.1.eyeColor = null;
      }
      if (reg1 == "woman") {
        pname.1.hair = null;
        // rebuildInspector@13383
        pname.0.rebuildInspector();
      }
      if (reg1 == "cloth") {
        pname.1.mat = null;
        // rebuildInspector@13383
        pname.0.rebuildInspector();
      }
    };
    var random = null;
    var accessoriesEl = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "NPC");
    element = new hide.kit.Line@16459(element, "#Line:0");
    element = new hide.kit.Checkbox@16484(element, "woman");
    // closure : <none>@25374
    element.onValueChange = onChange.<none>;
    // set_label@24711
    element.fieldName = "woman";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25375
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.woman = temp.1.get_value();
    };
    // closure : <none>@25376
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "dummy");
    // set_label@24711
    element.fieldName = "dummy";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25377
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.dummy = temp.1.get_value();
    };
    // closure : <none>@25378
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "#Line:1");
    element = new hide.kit.Range@16892(element, "face", 1, maxFaces);
    element = new hide.kit.Range@16892("Face");
    element.int = true;
    element.fieldName = "face";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25380
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.face = temp.1.get_value();
    };
    // closure : <none>@25381
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "faceColor", 0, faceColorCount - 1);
    element = new hide.kit.Range@16892("Face Color");
    element.int = true;
    element.fieldName = "faceColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25382
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.faceColor = temp.1.get_value();
    };
    // closure : <none>@25383
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Select@16446(element, "hair", getDir("Anims"));
    // closure : <none>@25385
    element.onValueChange = onChange.<none>;
    // set_label@24711
    element.fieldName = "hair";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25386
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.hair = temp.1.get_value();
    };
    // closure : <none>@25387
    element.getFieldValue = this.<none>;
    element = new hide.kit.Line@16459(element, "#Line:3");
    element = new hide.kit.Select@16446(element, "hairColor", getDir("Anims"));
    // closure : <none>@25388
    element.onValueChange = onChange.<none>;
    // set_label@24711
    element.fieldName = "hairColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25389
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.hairColor = temp.1.get_value();
    };
    // closure : <none>@25390
    element.getFieldValue = this.<none>;
    element = new hide.kit.Select@16446(element, "hairColor2", getDir("Anims"));
    // closure : <none>@25391
    element.onValueChange = onChange.<none>;
    // set_label@24711
    element.fieldName = "hairColor2";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25392
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.hairColor2 = temp.1.get_value();
    };
    // closure : <none>@25393
    element.getFieldValue = this.<none>;
    element = new hide.kit.Select@16446(element, "eyeColor", getDir("Anims"));
    // closure : <none>@25394
    element.onValueChange = onChange.<none>;
    // set_label@24711
    element.fieldName = "eyeColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25395
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.eyeColor = temp.1.get_value();
    };
    // closure : <none>@25396
    element.getFieldValue = this.<none>;
    random = new hide.kit.Button@16460(element, "random", "Random");
    element = new hide.kit.Select@16446(element, "cloth", getDir("Anims"));
    // closure : <none>@25397
    element.onValueChange = onChange.<none>;
    // set_label@24711
    element.fieldName = "cloth";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25398
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.cloth = temp.1.get_value();
    };
    // closure : <none>@25399
    element.getFieldValue = this.<none>;
    element = new hide.kit.Select@16446(element, "mat", getDir("Anims"));
    // set_label@24711
    element.fieldName = "mat";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25400
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.mat = temp.1.get_value();
    };
    // closure : <none>@25401
    element.getFieldValue = this.<none>;
    element = new hide.kit.Select@16446(element, "pose", getDir("Anims"));
    // set_label@24711
    element.fieldName = "pose";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25402
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.pose = temp.1.get_value();
    };
    // closure : <none>@25403
    element.getFieldValue = this.<none>;
    element = new hide.kit.Select@16446(element, "expr", getDir("Anims"));
    // set_label@24711
    element.fieldName = "expr";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25404
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.expr = temp.1.get_value();
    };
    // closure : <none>@25405
    element.getFieldValue = this.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Accessories");
    accessoriesEl = new hide.kit.Block@16912(element, "accessoriesEl");
    element = new hide.kit.Category@16470(__parent, null, "Logic");
    element = new hide.kit.Checkbox@16484(element, "locomotion");
    // set_label@24711
    element.fieldName = "locomotion";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@25406
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.locomotion = temp.1.get_value();
    };
    // closure : <none>@25407
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@25408
    var removeAcc = (idx: other, _: Int) -> {
      if (idx.1.accessories.length <= reg1) {
      }
      // remove@74
      // rebuildInspector@13383
      idx.0.rebuildInspector();
    };
    if (this.accessories != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var acc = null;
      }
      acc = <none>(alloc_array([missing expr], 0)).array[0];
      var idx = 0;
      idx++;
      if (acc.skin == null) {
        acc.skin = "Default";
      }
      // getAccessoriesOptions@14457
      var names = getAccessoriesOptions(acc.cat);
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = "Default";
      alloc_array([missing expr], 2)[1] = "None";
      // <none>@334
      // getSkinOptions@14458
      var skins = getSkinOptions(acc.name, acc.cat, <none>(alloc_array([missing expr], 2)));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var skinEl = <none>(alloc_array([missing expr], 1));
      element = new hide.kit.Line@16459(accessoriesEl, "#Line:0");
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
        // __expand@84
        element.__expand(0);
      }
      element.array[0] = new hide.kit.Select@16446(element, "acc.name", [missing expr]);
      if (element.length <= 0) {
      }
      // set_label@24711
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "name";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = acc;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@25409
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.name = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@25410
      element.array[0].getFieldValue = acc.<none>;
      if (skinEl.length <= 0) {
        // __expand@84
        skinEl.__expand(0);
      }
      skinEl.array[0] = new hide.kit.Select@16446(element, "skinEl", [missing expr]);
      if (skinEl.length <= 0) {
      }
      // set_label@24711
      if (skinEl.length <= 0) {
      }
      // closure capture
      <construct0>().0 = acc;
      // closure capture
      <construct0>().1 = skinEl;
      // closure : <none>@25411
      skinEl.array[0].onValueChange = (_: other, _: Bool) -> {
        if (_.1.length <= 0) {
        }
        // get_value@24713
        _.0.skin = _.1.array[0].get_value();
      };
      element = new hide.kit.Button@16460(element, "#Button:2", "-");
      // closure capture
      <construct0>().0 = removeAcc;
      // closure capture
      <construct0>().1 = idx;
      // closure : <none>@25412
      element.onClick = (_: other) -> {
        reg0.0(reg0.1);
      };
      _ = true;
      // remove@74
    }
    var addAccessoryKind = null;
    var addAccessoryBtn = null;
    element = new hide.kit.Line@16459(accessoriesEl, "#Line:0");
    addAccessoryKind = new hide.kit.Select@16446(element, "addAccessoryKind", reg32);
    addAccessoryBtn = new hide.kit.Button@16460(element, "addAccessoryBtn", "Add");
    _ = true;
    if (this.accessories != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        acc = null;
      }
      acc = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      if (acc.cat == "Helmet") {
        // alloc_array@333
        // <none>@334
        element = <none>(alloc_array([missing expr], 0));
        if (element.length <= 0) {
          // __expand@84
          element.__expand(0);
        }
        element.array[0] = new hide.kit.Checkbox@16484(accessoriesEl, "showHelmet");
        if (element.length <= 0) {
        }
        // set_label@24711
        if (element.length <= 0) {
        }
        element.array[0].fieldName = "showHelmet";
        if (element.length <= 0) {
        }
        // get_showHelmet@14433
        // set_value@24714
        if (element.length <= 0) {
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@25413
        element.array[0].onFieldChange = (temp: other, _: Bool) -> {
          if (temp.1.length <= 0) {
          }
          // get_value@24713
          // set_showHelmet@14429
        };
        if (element.length <= 0) {
        }
        // closure : <none>@25414
        if (this.<none> == null) {
        }
        // closure : <none>@24887
        element.array[0].getFieldValue = this.<none>.<none>;
        _ = true;
      }
      if (acc.cat == "Watch") {
        // alloc_array@333
        // <none>@334
        element = <none>(alloc_array([missing expr], 0));
        if (element.length <= 0) {
          // __expand@84
          element.__expand(0);
        }
        element.array[0] = new hide.kit.Checkbox@16484(accessoriesEl, "showWatch");
        if (element.length <= 0) {
        }
        // set_label@24711
        if (element.length <= 0) {
        }
        element.array[0].fieldName = "showWatch";
        if (element.length <= 0) {
        }
        // get_showWatch@14435
        // set_value@24714
        if (element.length <= 0) {
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@25415
        element.array[0].onFieldChange = (temp: other, _: Bool) -> {
          if (temp.1.length <= 0) {
          }
          // get_value@24713
          // set_showWatch@14431
        };
        if (element.length <= 0) {
        }
        // closure : <none>@25416
        if (this.<none> == null) {
        }
        // closure : <none>@24887
        element.array[0].getFieldValue = this.<none>.<none>;
        _ = true;
      }
      if (acc.cat == "Facial Accessories") {
        // alloc_array@333
        // <none>@334
        element = <none>(alloc_array([missing expr], 0));
        if (element.length <= 0) {
          // __expand@84
          element.__expand(0);
        }
        element.array[0] = new hide.kit.Checkbox@16484(accessoriesEl, "showFacialAccessory");
        if (element.length <= 0) {
        }
        // set_label@24711
        if (element.length <= 0) {
        }
        element.array[0].fieldName = "showFacialAccessory";
        if (element.length <= 0) {
        }
        // get_showFacialAccessory@14436
        // set_value@24714
        if (element.length <= 0) {
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@25417
        element.array[0].onFieldChange = (temp: other, _: Bool) -> {
          if (temp.1.length <= 0) {
          }
          // get_value@24713
          // set_showFacialAccessory@14432
        };
        if (element.length <= 0) {
        }
        // closure : <none>@25418
        if (this.<none> == null) {
        }
        // closure : <none>@24887
        element.array[0].getFieldValue = this.<none>.<none>;
        _ = true;
      }
      if (acc.cat == "Gear") {
        // alloc_array@333
        // <none>@334
        element = <none>(alloc_array([missing expr], 0));
        if (element.length <= 0) {
          // __expand@84
          element.__expand(0);
        }
        element.array[0] = new hide.kit.Checkbox@16484(accessoriesEl, "showGear");
        if (element.length <= 0) {
        }
        // set_label@24711
        if (element.length <= 0) {
        }
        element.array[0].fieldName = "showGear";
        if (element.length <= 0) {
        }
        // get_showGear@14434
        // set_value@24714
        if (element.length <= 0) {
        }
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = element;
        // closure : <none>@25419
        element.array[0].onFieldChange = (temp: other, _: Bool) -> {
          if (temp.1.length <= 0) {
          }
          // get_value@24713
          // set_showGear@14430
        };
        if (element.length <= 0) {
        }
        // closure : <none>@25420
        if (this.<none> == null) {
        }
        // closure : <none>@24887
        element.array[0].getFieldValue = this.<none>.<none>;
        _ = true;
      }
    }
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = addAccessoryKind;
    // closure : <none>@25421
    addAccessoryBtn.onClick = (_: other) -> {
      // get_value@24713
      var k = reg0.2.get_value();
      if (k != "") {
      }
      if (k == null) {
        return;
      }
      if (reg0.1.accessories == null) {
        // alloc_array@333
        // <none>@334
        reg0.1.accessories = <none>(alloc_array([missing expr], 0));
      }
      new dynobj@10325()["cat"] = k;
      // getAccessoriesOptions@14457
      if (getAccessoriesOptions(k).length <= 0) {
      }
      new dynobj@10325()["name"] = getAccessoriesOptions(k).array[0];
      // push@64
      // updateInstance@14439
      reg0.1.updateInstance("accessories");
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = faceColorCount;
    // closure capture
    <construct0>().2 = maxFaces;
    // closure capture
    <construct0>().3 = hairs;
    // closure capture
    <construct0>().4 = hairColorsLabels;
    // closure capture
    <construct0>().5 = eyeColorsLabels;
    // closure capture
    <construct0>().6 = onChange;
    // closure capture
    <construct0>().7 = this;
    // closure : <none>@25422
    random.onClick = (_: other) -> {
      // random@386
      reg0.7.face = random(reg0.2) + 1;
      // random@386
      reg0.7.faceColor = random(reg0.1);
      // random@386
      if (reg0.3.length <= random(reg0.3.length + 1)) {
      }
      reg0.7.hair = reg0.3.array[random(reg0.3.length + 1)];
      // random@386
      if (reg0.4.length <= random(reg0.4.length)) {
      }
      reg0.7.hairColor = reg0.4.array[random(reg0.4.length)];
      // random@386
      if (reg0.4.length <= random(reg0.4.length)) {
      }
      reg0.7.hairColor2 = reg0.4.array[random(reg0.4.length)];
      // random@386
      if (reg0.5.length <= random(reg0.5.length)) {
      }
      reg0.7.eyeColor = reg0.5.array[random(reg0.5.length)];
      reg0.6("face");
      reg0.6("faceColor");
      reg0.6("hair");
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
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
    if (obj["dummy"] != null) {
    }
    if (obj["dummy"]) {
    }
    this.dummy = false;
    if (obj["face"] != null) {
    }
    this.face = 1;
    if (obj["faceColor"] != null) {
    }
    this.faceColor = 0;
    this.cloth = obj["cloth"];
    this.mat = obj["mat"];
    this.pose = obj["pose"];
    this.hair = obj["hair"];
    this.hairColor = obj["hairColor"];
    this.hairColor2 = obj["hairColor2"];
    this.eyeColor = obj["eyeColor"];
    if (obj["woman"] != null) {
    }
    if (obj["woman"]) {
    }
    this.woman = false;
    this.expr = obj["expr"];
    if (obj["accessories"] == null) {
    } else {
      var _a = obj["accessories"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.accessories = target;
    if (obj["locomotion"] != null) {
    }
    this.locomotion = true;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.dummy = obj.dummy;
    this.face = obj.face;
    this.faceColor = obj.faceColor;
    this.cloth = obj.cloth;
    this.mat = obj.mat;
    this.pose = obj.pose;
    this.hair = obj.hair;
    this.hairColor = obj.hairColor;
    this.hairColor2 = obj.hairColor2;
    this.eyeColor = obj.eyeColor;
    this.woman = obj.woman;
    this.expr = obj.expr;
    this.accessories = obj.accessories;
    this.locomotion = obj.locomotion;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.dummy != false) {
      obj["dummy"] = this.dummy;
    }
    if (this.face != 1) {
      obj["face"] = this.face;
    }
    if (this.faceColor != 0) {
      obj["faceColor"] = this.faceColor;
    }
    if (this.cloth != null) {
      obj["cloth"] = this.cloth;
    }
    if (this.mat != null) {
      obj["mat"] = this.mat;
    }
    if (this.pose != null) {
      obj["pose"] = this.pose;
    }
    if (this.hair != null) {
      obj["hair"] = this.hair;
    }
    if (this.hairColor != null) {
      obj["hairColor"] = this.hairColor;
    }
    if (this.hairColor2 != null) {
      obj["hairColor2"] = this.hairColor2;
    }
    if (this.eyeColor != null) {
      obj["eyeColor"] = this.eyeColor;
    }
    if (this.woman != false) {
      obj["woman"] = this.woman;
    }
    if (this.expr != null) {
      obj["expr"] = this.expr;
    }
    if (this.accessories != null) {
      if (this.accessories == null) {
      } else {
        var _a = this.accessories;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["accessories"] = target;
    }
    if (this.locomotion != true) {
      obj["locomotion"] = this.locomotion;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    // set_isFPS@14428
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(o: other, name: h3d.scene.Object, _: <none>) {
  // check@14
  var mm = if (h3d.scene.$MultiMaterial.check(name)) {
    name;
  } else {
    null;
  };
  if (mm != null) {
    while (mm.materials.length > 0) {
      if (mm.materials.length <= 0) {
        var m = null;
      }
      m = mm.materials.array[0];
      var i = 0;
      i++;
      if (m != null) {
        // indexOf@5
        if (0 <= m.name.indexOf(reg2, null)) {
          if (mm.materials.length <= i) {
            // __expand@84
            mm.materials.__expand(i);
          }
          mm.materials.array[i] = null;
        }
      }
    }
  } else {
    // check@14
    m = if (h3d.scene.$Mesh.check(name)) {
      name;
    } else {
      null;
    };
    if (m != null) {
    }
    if (null != null) {
      // indexOf@5
      if (0 <= m.material.name.indexOf(reg2, null)) {
        if (m.children.length == 0) {
          // push@64
        } else {
          m.material = null;
        }
      }
    }
  }
  while (name.children.length > 0) {
    reg11++;
    if (name.children.length <= 0) {
      o = null;
    }
    o = name.children.array[0];
    if (o.1.length <= 0) {
    }
    o.1.array[0](o, reg2);
  }
}

static function <none>(path: prefab.Npc, _: <none>): h3d.scene.Object {
  // loadModel@4828
  var model = path.shared.loadModel(reg1, null);
  // isOfType@387
  if (isOfType(path.obj.body, h3d.scene.$Skin)) {
    // isOfType@387
    if (isOfType(model, h3d.scene.$Skin)) {
      model = new h3d.scene.SubSkin@16874(path.obj.body, model, null);
    }
  }
  return model;
}

static function <none>(h: prefab.Npc, _: prefab.Hair): Bool {
  if (reg1.name == h.hairColor) {
  }
  return false;
}

static function <none>(h: prefab.Npc, _: prefab.Hair): Bool {
  if (reg1.name == h.hairColor2) {
  }
  return false;
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(o: hl.types.ArrayObj, _: hrt.prefab.Object3D): Bool {
  if (o.length <= 0) {
  }
  if (reg1.name == o.array[0]) {
  }
  return false;
}

static function <none>(e: prefab.Npc, _: prefab.Eye): Bool {
  if (reg1.name == e.eyeColor) {
  }
  return false;
}

static function <none>(pname: other, _: <none>) {
  if (pname.1.cloth == "None") {
    pname.1.cloth = null;
  }
  if (pname.1.mat == "None") {
    pname.1.mat = null;
  }
  if (pname.1.pose == "") {
    pname.1.pose = null;
  }
  if (pname.1.hair == "None") {
    pname.1.hair = null;
  }
  if (pname.1.hairColor == "None") {
    pname.1.hairColor = null;
  }
  if (pname.1.hairColor2 == "None") {
    pname.1.hairColor2 = null;
  }
  if (pname.1.eyeColor == "None") {
    pname.1.eyeColor = null;
  }
  if (reg1 == "woman") {
    pname.1.hair = null;
    // rebuildInspector@13383
    pname.0.rebuildInspector();
  }
  if (reg1 == "cloth") {
    pname.1.mat = null;
    // rebuildInspector@13383
    pname.0.rebuildInspector();
  }
}

static function <none>(_: Function, _: Bool) {
  _("woman");
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.woman = temp.1.get_value();
}

static function <none>(_: prefab.Npc): Bool {
  return reg0.woman;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.dummy = temp.1.get_value();
}

static function <none>(_: prefab.Npc): Bool {
  return reg0.dummy;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.face = temp.1.get_value();
}

static function <none>(_: prefab.Npc): Int {
  return reg0.face;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.faceColor = temp.1.get_value();
}

static function <none>(_: prefab.Npc): Int {
  return reg0.faceColor;
}

static function <none>(_: Function, _: Bool) {
  _("hair");
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.hair = temp.1.get_value();
}

static function <none>(_: prefab.Npc): <none> {
  return reg0.hair;
}

static function <none>(_: Function, _: Bool) {
  _("hairColor");
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.hairColor = temp.1.get_value();
}

static function <none>(_: prefab.Npc): <none> {
  return reg0.hairColor;
}

static function <none>(_: Function, _: Bool) {
  _("hairColor2");
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.hairColor2 = temp.1.get_value();
}

static function <none>(_: prefab.Npc): <none> {
  return reg0.hairColor2;
}

static function <none>(_: Function, _: Bool) {
  _("eyeColors");
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.eyeColor = temp.1.get_value();
}

static function <none>(_: prefab.Npc): <none> {
  return reg0.eyeColor;
}

static function <none>(_: Function, _: Bool) {
  _("cloth");
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.cloth = temp.1.get_value();
}

static function <none>(_: prefab.Npc): <none> {
  return reg0.cloth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.mat = temp.1.get_value();
}

static function <none>(_: prefab.Npc): <none> {
  return reg0.mat;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.pose = temp.1.get_value();
}

static function <none>(_: prefab.Npc): <none> {
  return reg0.pose;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.expr = temp.1.get_value();
}

static function <none>(_: prefab.Npc): <none> {
  return reg0.expr;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.locomotion = temp.1.get_value();
}

static function <none>(_: prefab.Npc): Bool {
  return reg0.locomotion;
}

static function <none>(idx: other, _: Int) {
  if (idx.1.accessories.length <= reg1) {
  }
  // remove@74
  // rebuildInspector@13383
  idx.0.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.name = temp.1.array[0].get_value();
}

static function <none>(_: other): <none> {
  return reg0.name;
}

static function <none>(_: other, _: Bool) {
  if (_.1.length <= 0) {
  }
  // get_value@24713
  _.0.skin = _.1.array[0].get_value();
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  // set_showHelmet@14429
}

static function <none>(_: prefab.Npc): Bool {
  // get_showHelmet@14433
  return reg0.get_showHelmet();
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  // set_showWatch@14431
}

static function <none>(_: prefab.Npc): Bool {
  // get_showWatch@14435
  return reg0.get_showWatch();
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  // set_showFacialAccessory@14432
}

static function <none>(_: prefab.Npc): Bool {
  // get_showFacialAccessory@14436
  return reg0.get_showFacialAccessory();
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  // set_showGear@14430
}

static function <none>(_: prefab.Npc): Bool {
  // get_showGear@14434
  return reg0.get_showGear();
}

static function <none>(_: other) {
  // get_value@24713
  var k = reg0.2.get_value();
  if (k != "") {
  }
  if (k == null) {
    return;
  }
  if (reg0.1.accessories == null) {
    // alloc_array@333
    // <none>@334
    reg0.1.accessories = <none>(alloc_array([missing expr], 0));
  }
  new dynobj@10325()["cat"] = k;
  // getAccessoriesOptions@14457
  if (getAccessoriesOptions(k).length <= 0) {
  }
  new dynobj@10325()["name"] = getAccessoriesOptions(k).array[0];
  // push@64
  // updateInstance@14439
  reg0.1.updateInstance("accessories");
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  // random@386
  reg0.7.face = random(reg0.2) + 1;
  // random@386
  reg0.7.faceColor = random(reg0.1);
  // random@386
  if (reg0.3.length <= random(reg0.3.length + 1)) {
  }
  reg0.7.hair = reg0.3.array[random(reg0.3.length + 1)];
  // random@386
  if (reg0.4.length <= random(reg0.4.length)) {
  }
  reg0.7.hairColor = reg0.4.array[random(reg0.4.length)];
  // random@386
  if (reg0.4.length <= random(reg0.4.length)) {
  }
  reg0.7.hairColor2 = reg0.4.array[random(reg0.4.length)];
  // random@386
  if (reg0.5.length <= random(reg0.5.length)) {
  }
  reg0.7.eyeColor = reg0.5.array[random(reg0.5.length)];
  reg0.6("face");
  reg0.6("faceColor");
  reg0.6("hair");
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {}

static function <none>(): haxe.ds.IntMap {
  // set@2579
  new haxe.ds.IntMap@344().set(1, 14);
  // set@2579
  new haxe.ds.IntMap@344().set(2, 8);
  // set@2579
  new haxe.ds.IntMap@344().set(3, 4);
  // set@2579
  new haxe.ds.IntMap@344().set(4, 16);
  // set@2579
  new haxe.ds.IntMap@344().set(5, 9);
  // set@2579
  new haxe.ds.IntMap@344().set(6, 6);
  return new haxe.ds.IntMap@344();
}

static function <none>(): haxe.ds.IntMap {
  // set@2579
  new haxe.ds.IntMap@344().set(1, 20);
  // set@2579
  new haxe.ds.IntMap@344().set(2, 5);
  // set@2579
  new haxe.ds.IntMap@344().set(3, 3);
  // set@2579
  new haxe.ds.IntMap@344().set(4, 16);
  // set@2579
  new haxe.ds.IntMap@344().set(5, 9);
  // set@2579
  new haxe.ds.IntMap@344().set(6, 10);
  return new haxe.ds.IntMap@344();
}

