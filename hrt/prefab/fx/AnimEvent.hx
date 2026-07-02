// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$AnimEvent extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.offset = 0;
    this.speed = 1;
    this.loop = false;
    // __constructor__@31820
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$AnimEvent.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "animation", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "speed", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "offset", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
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
      hrt.prefab.fx.$AnimEvent.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.fx.$AnimEvent.serializablePropsFields;
  }
}

class hrt.prefab.fx.AnimEvent extends hrt.prefab.fx.Event {
  var animation: <none>;
  var loop: Bool;
  var speed: Float;
  var offset: Float;
  var animTemplate: h3d.anim.Animation;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.AnimEvent, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.offset = 0;
    this.speed = 1;
    this.loop = false;
    // __constructor__@31820
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$AnimEvent.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "animation", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "speed", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "offset", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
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
      hrt.prefab.fx.$AnimEvent.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.fx.$AnimEvent.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@31821
    this.__newInit(parent, shared);
  }

  function makeInstance() {
    if (this.animation != null) {
      // loadAnimation@4829
    }
    this.animTemplate = null;
  }

  function prepare(): other {
    // findFirstLocal3d@4781
    var obj = this.findFirstLocal3d(null);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = -1;
    0++;
    // allocF64@57
    var lastTime = allocF64(alloc_bytes(8), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var inst = <none>(alloc_array([missing expr], 1));
    if (this.animTemplate == null) {
      return null;
    }
    if (this. == null) {
      this. = this;
    }
    new dynobj@10325()["evt"] = this;
    // closure capture
    <construct0>().0 = obj;
    // closure capture
    <construct0>().1 = lastTime;
    // closure capture
    <construct0>().2 = inst;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@31847
    new dynobj@10325()["setTime"] = (localTime: other, _: Float) -> {
      // getDuration@31841
      var duration = localTime.3.getDuration();
      if (duration <= reg1) {
      }
      var t = if (localTime.3.loop) {
        if (localTime.2.length <= 0) {
        }
        if (localTime.2.array[0] == null) {
          if (localTime.2.length <= 0) {
            // __expand@84
            localTime.2.__expand(0);
          }
          localTime.2.array[0] = localTime.0.flags(localTime.3.animTemplate);
          if (localTime.2.length <= 0) {
          }
          localTime.2.array[0].pause = true;
          if (localTime.2.length <= 0) {
          }
          localTime.2.array[0].loop = localTime.3.loop;
        }
        reg1 + localTime.3.offset * localTime.3.animTemplate.sampling * localTime.3.animTemplate.speed * localTime.3.speed;
      } else {
        0;
      };
      t = if (localTime.3.loop) {
        t % localTime.3.animTemplate.frameCount;
      } else {
        localTime.3.animTemplate.frameCount;
      };
      if (localTime.2.length <= 0) {
      }
      localTime.2.array[0].frameCount(t);
      if (localTime.2.length <= 0) {
        // __expand@84
        localTime.2.__expand(0);
      }
      localTime.2.array[0] = null;
      if (localTime.1.length <= 0) {
        // __expand@196
        localTime.1.__expand(0);
      }
      localTime.1.bytes[0 << 3] = reg1;
    };
    return new dynobj@10325();
  }

  function getDuration(): Float {
    return this.duration;
    if (this.animTemplate != null) {
      // getDuration@4368
      return this.animTemplate.getDuration();
    }
    return 0;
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
    // copyFromDynamic@31828
    this.copyFromDynamic(obj);
    this.animation = obj["animation"];
    if (obj["loop"] != null) {
    }
    if (obj["loop"]) {
    }
    this.loop = false;
    if (obj["speed"] != null) {
    }
    this.speed = 1;
    if (obj["offset"] != null) {
    }
    this.offset = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@31829
    this.copyFromOther(obj);
    obj = obj;
    this.animation = obj.animation;
    this.loop = obj.loop;
    this.speed = obj.speed;
    this.offset = obj.offset;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@31830
    obj = this.copyToDynamic(obj);
    if (this.animation != null) {
      obj["animation"] = this.animation;
    }
    if (this.loop != false) {
      obj["loop"] = this.loop;
    }
    if (this.speed != 1) {
      obj["speed"] = this.speed;
    }
    if (this.offset != 0) {
      obj["offset"] = this.offset;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@31831
    this.postCloneInit();
  }
}

static function <none>(localTime: other, _: Float) {
  // getDuration@31841
  var duration = localTime.3.getDuration();
  if (duration <= reg1) {
  }
  var t = if (localTime.3.loop) {
    if (localTime.2.length <= 0) {
    }
    if (localTime.2.array[0] == null) {
      if (localTime.2.length <= 0) {
        // __expand@84
        localTime.2.__expand(0);
      }
      localTime.2.array[0] = localTime.0.flags(localTime.3.animTemplate);
      if (localTime.2.length <= 0) {
      }
      localTime.2.array[0].pause = true;
      if (localTime.2.length <= 0) {
      }
      localTime.2.array[0].loop = localTime.3.loop;
    }
    reg1 + localTime.3.offset * localTime.3.animTemplate.sampling * localTime.3.animTemplate.speed * localTime.3.speed;
  } else {
    0;
  };
  t = if (localTime.3.loop) {
    t % localTime.3.animTemplate.frameCount;
  } else {
    localTime.3.animTemplate.frameCount;
  };
  if (localTime.2.length <= 0) {
  }
  localTime.2.array[0].frameCount(t);
  if (localTime.2.length <= 0) {
    // __expand@84
    localTime.2.__expand(0);
  }
  localTime.2.array[0] = null;
  if (localTime.1.length <= 0) {
    // __expand@196
    localTime.1.__expand(0);
  }
  localTime.1.bytes[0 << 3] = reg1;
}

