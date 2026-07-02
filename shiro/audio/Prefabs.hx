// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.audio.$SoundObject3D extends hl.Class {
  var fxStateParamName: <none>;

  dynamic function __constructor__(eventDesc: <none>, parent: other, _: h3d.scene.Object) {
    this.hasHideStateParameter = false;
    this.currentParameterLabeled = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.curveValues = <none>(alloc_array([missing expr], 0));
    this.attenuationSq = -1;
    this.active = false;
    this.enable = true;
    this.eventID = eventID;
    this.eventDesc = eventDesc;
    // studio_eventdescription_get_max_distance@28531
    // setAttenuation@28724
    this.setAttenuation(studio_eventdescription_get_max_distance(eventDesc));
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class shiro.audio.$Sound extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.attenuation = 0;
    // __constructor__@31929
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (shiro.audio.$Sound.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "attenuation", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "target", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: null};
      alloc_array([missing expr], 21)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 21)[14] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 21)[15] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[16] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 21)[20] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      shiro.audio.$Sound.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return shiro.audio.$Sound.serializablePropsFields;
  }
}

class shiro.audio.$ParameterLabeled extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.value = "";
    // __constructor__@31820
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (shiro.audio.$ParameterLabeled.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "value", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: null};
      alloc_array([missing expr], 10)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: null};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 10)[3] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 10)[4] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 10)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      shiro.audio.$ParameterLabeled.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return shiro.audio.$ParameterLabeled.serializablePropsFields;
  }
}

class shiro.audio.SoundObject3D extends h3d.scene.Object {
  var eventID: <none>;
  var eventDesc: other;
  var enable: Bool;
  var active: Bool;
  var instance: shiro.audio.SoundObject;
  var attenuationSq: Float;
  var entity: ent.Entity;
  var params: haxe.ds.StringMap;
  var curveValues: hl.types.ArrayObj;
  var fx: hrt.prefab.fx.FXAnimation;
  var currentParameterLabeled: haxe.ds.StringMap;
  var hasHideStateParameter: Bool;
  static var fxStateParamName: <none>;

  static function __constructor__(eventID: shiro.audio.SoundObject3D, eventDesc: <none>, parent: other, _: h3d.scene.Object) {
    this.hasHideStateParameter = false;
    this.currentParameterLabeled = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.curveValues = <none>(alloc_array([missing expr], 0));
    this.attenuationSq = -1;
    this.active = false;
    this.enable = true;
    this.eventID = eventID;
    this.eventDesc = eventDesc;
    // studio_eventdescription_get_max_distance@28531
    // setAttenuation@28724
    this.setAttenuation(studio_eventdescription_get_max_distance(eventDesc));
    // __constructor__@3962
    __constructor__(this, parent);
  }

  function setAttenuation(_: Float) {
    this.attenuationSq = v * v;
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    var prevActive = this.active;
    this.active = this.enable;
    if (this.active) {
      if (!ctx.visibleFlag) {
        this.active = false;
      }
    }
    if (this.active) {
      if (fmod.$Api.cameraAttributes != null) {
      }
      var listenerPosition = if (null != null) {
        new h3d.VectorImpl@664(null.x, -null.z, null.y);
      } else {
        new h3d.VectorImpl@664(0, 0, 0);
      };
    }
    this.active = false;
    if (prevActive != this.active) {
      if (this.active) {
        if (this.instance == null) {
          // create@8277
          this.instance = create(null, shiro.audio.$Audio.makeEventId(this.eventID, this.entity, this.params));
          if (this.instance == null) {
            this.instance = shiro.audio.$Audio.NULL_SO;
          }
          this.instance.follow = this;
          this.instance.entity = this.entity;
          if (this.params != null) {
            // setParams@8257
            this.instance.setParams(this.params);
          }
          // hasParameter@8241
          this.hasHideStateParameter = this.instance.hasParameter(shiro.audio.$SoundObject3D.fxStateParamName);
        }
        // play@8256
        this.instance.play(null);
      } else {
        if (!this.active) {
          // stop@8227
          this.instance.stop(null);
        }
      }
    }
    if (this.active) {
      while (this.curveValues.length > 0) {
        if (this.curveValues.length <= 0) {
          var c = null;
        }
        c = this.curveValues.array[0];
        0++;
        // getFloat@6134
        var value = this.fx.evaluator.getFloat(null, c.value, this.fx.localTime);
        var name = c.curve.name;
        // setParameter@8239
      }
      if (this.currentParameterLabeled == null) {
      } else {
        if (this.currentParameterLabeled. == null) {
          this.currentParameterLabeled. = this.currentParameterLabeled;
        }
      }
      while (reg46.keys().hasNext()) {
        var param = reg46.keys().next();
        value = this.currentParameterLabeled.get(param);
        // setParameterWithLabel@8240
        var ret = this.instance.setParameterWithLabel(param, value);
      }
      if (this.hasHideStateParameter) {
        // enumConstructor@16378
        // setParameterWithLabel@8240
      }
    }
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    if (this.instance != null) {
      // remove@8245
      this.instance.remove();
    }
  }

  function setParams(params: ent.Entity, _: haxe.ds.StringMap) {
    this.entity = ent;
    if (this.instance != null) {
      this.instance.entity = this.entity;
    }
    if (this.params == null) {
      this.params = params;
    } else {
      if (params == null) {
      } else {
        if (params. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(params).hasNext()) {
        var k = new haxe.iterators.MapKeyValueIterator@12961(params).next().key;
        var v = new haxe.iterators.MapKeyValueIterator@12961(params).next().value;
        // set@533
        this.params.set(k, v);
      }
    }
    if (this.instance != null) {
      // setParams@8257
      this.instance.setParams(params);
    }
  }

  function setParam(value: <none>, _: Dynamic) {
    if (this.params == null) {
      this.params = new haxe.ds.StringMap@137();
    }
    // set@533
    this.params.set(paramId, value);
    if (this.instance != null) {
      // setParam@8254
      this.instance.setParam(paramId, value);
    }
  }

  function playParameterLabeled(value: <none>, _: <none>) {
    if (this.active) {
      // setParameterWithLabel@8240
    }
    // set@533
    this.currentParameterLabeled.set(paramName, value);
  }

  function stopParameterLabeled(value: <none>, _: <none>) {
    // get@532
    if (this.currentParameterLabeled.get(paramName) == value) {
      // remove@535
    }
  }
}

class shiro.audio.Sound extends hrt.prefab.fx.Event3D {
  var attenuation: Float;
  var target: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: shiro.audio.Sound, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.attenuation = 0;
    // __constructor__@31929
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (shiro.audio.$Sound.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "attenuation", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "target", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: null};
      alloc_array([missing expr], 21)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 21)[14] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 21)[15] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[16] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 21)[20] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      shiro.audio.$Sound.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return shiro.audio.$Sound.serializablePropsFields;
  }

  function __newInit(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.name = "event:/";
    // __newInit@31930
    this.__newInit(parent, contextShared);
  }

  function makeInstance() {
    var parent = this.shared.current3d;
    // getEventDescription@16619
    var ed = getEventDescription(this.name);
    if (ed != null) {
      var so = new shiro.audio.SoundObject3D@21513(this.name, ed, parent);
      if (null == null) {
      } else {
        // closure : <none>@24862
      }
      // findParent@4791
      if (findParent(this, hrt.prefab.fx.$FX, null.<none>, null, null) != null) {
      }
      so.fx = null;
      if (this._children != null) {
      }
      while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
        if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
          var c = null;
        }
        c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
        0++;
        // check@14
        if (shiro.audio.$ParameterCurve.check(c)) {
          var param = c;
        }
        param = null;
        if (param != null) {
          // makeVal@6153
          // push@64
        }
      }
      // setAttenuation@28724
      so.setAttenuation(this.attenuation);
      this.local3d = so;
    }
    // updateInstance@41169
    this.updateInstance(null);
  }

  function prepare(): other {
    // check@14
    var so = if (shiro.audio.$SoundObject3D.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (so != null) {
      so.enable = false;
      if (this. == null) {
        this. = this;
      }
      new dynobj@10325()["evt"] = this;
      // closure : <none>@41175
      new dynobj@10325()["play"] = so.<none>;
      // closure : <none>@41176
      new dynobj@10325()["stop"] = so.<none>;
      return new dynobj@10325();
    }
    // prepare@31933
    return this.prepare();
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(null);
    if (this.local3d != null) {
      var o = this.local3d;
      if (o.x != this.x) {
        if (true) {
          o.flags = o.flags || 1;
        } else {
          o.flags = o.flags && 1 ^ -1;
        }
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.x = this.x;
      if (o.y != this.y) {
        if (true) {
          o.flags = o.flags || 1;
        } else {
          o.flags = o.flags && 1 ^ -1;
        }
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.y = this.y;
      if (o.z != this.z) {
        if (true) {
          o.flags = o.flags || 1;
        } else {
          o.flags = o.flags && 1 ^ -1;
        }
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.z = this.z;
      if (this.target != null) {
        // split@7
        // pop@63
        // set_follow@3927
      }
    }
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
    // copyFromDynamic@31936
    this.copyFromDynamic(obj);
    if (obj["attenuation"] != null) {
    }
    this.attenuation = 0;
    this.target = obj["target"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@31937
    this.copyFromOther(obj);
    obj = obj;
    this.attenuation = obj.attenuation;
    this.target = obj.target;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@31938
    obj = this.copyToDynamic(obj);
    if (this.attenuation != 0) {
      obj["attenuation"] = this.attenuation;
    }
    if (this.target != null) {
      obj["target"] = this.target;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@31939
    this.postCloneInit();
  }
}

class shiro.audio.ParameterLabeled extends hrt.prefab.fx.Event {
  var value: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: shiro.audio.ParameterLabeled, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.value = "";
    // __constructor__@31820
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (shiro.audio.$ParameterLabeled.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "value", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: null};
      alloc_array([missing expr], 10)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: null};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 10)[3] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 10)[4] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 10)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      shiro.audio.$ParameterLabeled.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return shiro.audio.$ParameterLabeled.serializablePropsFields;
  }

  function prepare(): other {
    if (null == null) {
    } else {
      // closure : <none>@41185
    }
    // findParent@4791
    var sound = findParent(this, shiro.audio.$Sound, null.<none>, null, null);
    if (sound == null) {
      // prepare@31824
      return this.prepare();
    }
    // check@14
    var soundObject = if (shiro.audio.$SoundObject3D.check(sound.local3d)) {
      sound.local3d;
    } else {
      null;
    };
    if (soundObject == null) {
      // prepare@31824
      return this.prepare();
    }
    soundObject.enable = false;
    if (this. == null) {
      this. = this;
    }
    new dynobj@10325()["evt"] = this;
    // closure capture
    <construct0>().0 = soundObject;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41186
    new dynobj@10325()["play"] = (_: other) -> {
      // playParameterLabeled@28729
      reg0.0.playParameterLabeled(reg0.1.name, reg0.1.value);
    };
    // closure capture
    <construct0>().0 = soundObject;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41187
    new dynobj@10325()["stop"] = (_: other) -> {
      // stopParameterLabeled@28730
      reg0.0.stopParameterLabeled(reg0.1.name, reg0.1.value);
    };
    return new dynobj@10325();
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
    if (obj["value"] != null) {
    }
    this.value = "";
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@31829
    this.copyFromOther(obj);
    obj = obj;
    this.value = obj.value;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@31830
    obj = this.copyToDynamic(obj);
    if (this.value != "") {
      obj["value"] = this.value;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@31831
    this.postCloneInit();
  }
}

static function <none>(_: shiro.audio.SoundObject3D) {
  reg0.enable = true;
}

static function <none>(_: shiro.audio.SoundObject3D) {
  reg0.enable = false;
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  // playParameterLabeled@28729
  reg0.0.playParameterLabeled(reg0.1.name, reg0.1.value);
}

static function <none>(_: other) {
  // stopParameterLabeled@28730
  reg0.0.stopParameterLabeled(reg0.1.name, reg0.1.value);
}

