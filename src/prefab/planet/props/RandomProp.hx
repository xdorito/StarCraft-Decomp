// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.props.RandomProp extends hrt.prefab.Object3D {
  var category: <none>;
  var size: <none>;
  var config: other;
  static var debugTags: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.props.$RandomProp.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "category", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 19)[12] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 19)[13] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 19)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.props.$RandomProp.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return prefab.planet.props.$RandomProp.serializablePropsFields;
  }

  static function createRandomConfig(random: hxd.Rand, planetTags: Int): other {
    var choices = new haxe.ds.StringMap@137();
    var categories = $Data.randomProp.all;
    while (categories.length > 0) {
      reg10++;
      if (categories.length <= 0) {
        var category = null;
      }
      category = categories.array[0];
      while (category.sizes.length > 0) {
        reg11++;
        if (category.sizes.length <= 0) {
          var size = null;
        }
        size = category.sizes.array[0];
        if (planetTags == 0) {
          var filter = size.choices;
        }
        // alloc_array@333
        // <none>@334
        while (size.choices.length > 0) {
          if (size.choices.length <= 0) {
          }
          0++;
          if (size.choices.array[0].tags != 0) {
          }
          if (size.choices.array[0].tags && planetTags != 0) {
            // push@64
          }
        }
        filter = <none>(alloc_array([missing expr], 0));
        if (filter.length > 0) {
          // __add__@21
          // __add__@21
          if (_Data.$RandomProp_sizes_size_Impl_.NAMES.length <= size.size) {
          }
          // __add__@21
          if (random == null) {
            // random@386
          }
          random.seed = 36969 * random.seed && 65535 + random.seed >> 16;
          random.seed2 = 18000 * random.seed2 && 65535 + random.seed2 >> 16;
          if (filter.length <= random.seed << 16 + random.seed2 && 1073741823 % filter.length) {
          }
          // set@533
          choices.set("" + category.category + "." + _Data.$RandomProp_sizes_size_Impl_.NAMES.array[size.size], filter.array[random.seed << 16 + random.seed2 && 1073741823 % filter.length]);
        }
      }
    }
    return {choices: choices, random: random, tags: planetTags};
  }

  static function __constructor__(parent: prefab.planet.props.RandomProp, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function getChoices(): other {
    if (this.config != null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // get@532
      return this.config.choices.get("" + this.category + "." + this.size);
    }
    return null;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    if (this.config == null) {
    }
    // getChoices@39127
    if (this.getChoices() != null) {
    }
    if (null != null) {
      if (this.config.random == null) {
        // random@386
      } else {
        this.config.random.seed = 36969 * this.config.random.seed && 65535 + this.config.random.seed >> 16;
        this.config.random.seed2 = 18000 * this.config.random.seed2 && 65535 + this.config.random.seed2 >> 16;
      }
      if (null.length <= this.config.random.seed << 16 + this.config.random.seed2 && 1073741823 % null.length) {
      }
    }
    var source = if (null != null) {
      null.path;
    } else {
      null;
    };
    if (source == null) {
      // makeObject@4863
      return this.makeObject(parent3d);
    }
    try {
      // loadModel@4828
      var obj = this.shared.loadModel(source, null);
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(null.array[this.config.random.seed << 16 + this.config.random.seed2 && 1073741823 % null.length]).__exceptionMessage(), hxd.fs.$NotFound)) {
      var e = caught(null.array[this.config.random.seed << 16 + this.config.random.seed2 && 1073741823 % null.length]).__exceptionMessage();
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Could not load model " + source + " needed in " + this.shared.currentPath + " 

 " + string(e))
    }
    throw null.array[this.config.random.seed << 16 + this.config.random.seed2 && 1073741823 % null.length]
    if (obj.defaultTransform != null) {
      if (this._children != null) {
      }
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      }
    }
    if (false) {
      obj.name = "root";
      var root = new h3d.scene.Object@653(null);
      // addChild@3909
      root.addChild(obj);
      obj = root;
    }
    // addChild@3909
    parent3d.addChild(obj);
    obj.name = this.name;
    return obj;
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
    this.category = obj["category"];
    this.size = obj["size"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.category = obj.category;
    this.size = obj.size;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.category != null) {
      obj["category"] = this.category;
    }
    if (this.size != null) {
      obj["size"] = this.size;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

