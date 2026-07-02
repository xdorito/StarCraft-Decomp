// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.FX2DAnimation extends h2d.Object {
  var prefab: hrt.prefab.Prefab;
  var onEnd: Function;
  var playSpeed: Float;
  var localTime: Float;
  var prevTime: Float;
  var startLoop: Float;
  var duration: Float;
  var loop: Bool;
  var objects: hl.types.ArrayObj;
  var customAnims: hl.types.ArrayObj;
  var emitters: hl.types.ArrayObj;
  var events: hl.types.ArrayObj;
  var evaluator: hrt.prefab.fx.Evaluator;
  var random: hxd.Rand;
  static var tmpPt: h3d.Vector4Impl;

  static function __constructor__(parent: hrt.prefab.fx.FX2DAnimation, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.customAnims = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.startLoop = 0;
    this.prevTime = -1;
    this.localTime = 0;
    // __constructor__@3146
    __constructor__(this, parent);
    this.random = new hxd.Rand@940(16777215);
    this.evaluator = new hrt.prefab.fx.Evaluator@1002(null, null);
    this.name = "FX2DAnimation";
    // setTime@14050
    this.setTime(0);
  }

  function setRandSeed(_: Int) {
    // init@6200
    this.random.init(seed);
  }

  function init(_: hrt.prefab.fx.FX2D) {
    // initEmitters@14048
    this.initEmitters(def);
    if (def._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN.length == 1) {
      if (def._children != null) {
      }
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
      }
      if (hrt.prefab.$Prefab.NULL_CHILDREN.array[0].name == "FXRoot") {
      }
    }
    if (false) {
      if (def._children != null) {
      }
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
      }
      // initEvents@14049
      this.events = this.initEvents(hrt.prefab.$Prefab.NULL_CHILDREN.array[0], null);
    } else {
      // initEvents@14049
      this.events = this.initEvents(def, null);
    }
  }

  function initEmitters(_: hrt.prefab.Prefab) {
    if (this.emitters != null) {
      // resize@83
      this.emitters.resize(0);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var rec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = rec;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31971
    if (rec.length <= 0) {
      // __expand@84
      rec.__expand(0);
    }
    rec.array[0] = (elt: other, _: hrt.prefab.Prefab) -> {
      if (!reg1.enabled) {
        return;
      }
      // check@14
      var em = if (hrt.prefab.fx.$Emitter2D.check(reg1)) {
        reg1;
      } else {
        null;
      };
      if (em != null) {
        // check@14
        if (hrt.prefab.$Object2D.check(em)) {
        }
        var local2d = if (null != null) {
          null.local2d;
        } else {
          null;
        };
        if (local2d != null) {
          if (elt.1.emitters == null) {
            // alloc_array@333
            // <none>@334
            elt.1.emitters = <none>(alloc_array([missing expr], 0));
          }
          var emobj = local2d;
          // push@64
        }
      } else {
        if (reg1._children != null) {
        }
        while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
          if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
            var c = null;
          }
          c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
          0++;
          if (elt.0.length <= 0) {
          }
          elt.0.array[0](c);
        }
      }
    };
    if (rec.length <= 0) {
    }
    rec.array[0](elt);
  }

  function initEvents(out: hrt.prefab.Prefab, _: hl.types.ArrayObj): hl.types.ArrayObj {
    if (elt != null) {
    }
    if (!elt.<field19>()) {
      return out;
    }
    // isOfType@387
    if (isOfType(elt, hrt.prefab.fx.$IEvent)) {
      // check@14
      if (!hrt.prefab.fx.$IEvent.check(elt)) {
        if (elt != null) {
          throw "Cast error"
        }
      }
      var asEvent = elt;
      var eventObj = asEvent.prepare();
      if (eventObj != null) {
        if (out == null) {
          // alloc_array@333
          // <none>@334
          out = <none>(alloc_array([missing expr], 0));
        }
        // push@64
      }
    }
    // check@14
    var sub = if (hrt.prefab.fx.$SubFX.check(elt)) {
      elt;
    } else {
      null;
    };
    if (sub != null) {
      if (out != null) {
      }
      var eventLen = if (null != null) {
        null;
      } else {
        0;
      };
      // initEvents@14049
      out = this.initEvents(sub.refInstance, out);
      // findFirstLocal2d@4780
      // check@14
      if (hrt.prefab.fx.$FX2DAnimation.check(sub.refInstance.findFirstLocal2d(null))) {
      }
      null.events = null;
      if (out != null) {
        while (out.length > eventLen) {
          var i = eventLen;
          i++;
          if (out.length <= i) {
          }
        }
      }
    }
    if (elt._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var child = null;
      }
      child = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // initEvents@14049
      out = this.initEvents(child, out);
    }
    return out;
  }

  function setTime(_: Float) {
    this.localTime = time;
    while (this.objects.length > 0) {
      if (this.objects.length <= 0) {
        var anim = null;
      }
      anim = this.objects.array[0];
      0++;
      if (anim.scale != null) {
        // getVector@6136
        anim.obj2d.posChanged = true;
        anim.obj2d.scaleX = anim.elt2d.scaleX * hrt.prefab.fx.$FX2DAnimation.tmpPt.x;
        anim.obj2d.posChanged = true;
        anim.obj2d.scaleY = anim.elt2d.scaleY * hrt.prefab.fx.$FX2DAnimation.tmpPt.y;
      }
      if (anim.rotation != null) {
        // getFloat@6134
        var rotation = this.evaluator.getFloat(null, anim.rotation, time);
        anim.obj2d.posChanged = true;
        anim.obj2d.rotation = anim.elt2d.rotation + rotation * $Math.PI / 180;
      }
      if (anim.position != null) {
        // getVector@6136
        anim.obj2d.posChanged = true;
        anim.obj2d.x = anim.elt2d.x + hrt.prefab.fx.$FX2DAnimation.tmpPt.x;
        anim.obj2d.posChanged = true;
        anim.obj2d.y = anim.elt2d.y + hrt.prefab.fx.$FX2DAnimation.tmpPt.y;
      }
      if (anim.visibility != null) {
        if (anim.elt2d.visible) {
          // getFloat@6134
        }
      }
      if (anim.color != null) {
        if (anim.color == null) {
          // check@14
          if (h2d.$Drawable.check(anim.obj2d)) {
            var drawable = anim.obj2d;
          }
          drawable = null;
          if (drawable != null) {
            // getVector@6136
          }
        }
        if (anim.color.constructorIndex == 3) {
          var a = anim.color.0;
          // getFloat@6134
          anim.obj2d.alpha = this.evaluator.getFloat(null, anim.color, time);
        }
        // check@14
        if (h2d.$Drawable.check(anim.obj2d)) {
          drawable = anim.obj2d;
        }
        drawable = null;
        if (drawable != null) {
          // getVector@6136
        }
      }
      // check@14
      if (hrt.prefab.l2d.$Atlas.check(anim.elt2d)) {
      }
      var atlas = null;
      if (atlas == null) {
        // check@14
        if (hrt.prefab.l2d.$Anim2D.check(anim.elt2d)) {
        }
        atlas = null;
      }
      if (atlas != null) {
        if (!atlas["loop"]) {
          var t = time - atlas["delayStart"];
          anim.obj2d.curFrame = 0;
          // math_floor@619
          var nbFrames = math_floor(t * atlas["fpsAnimation"]);
          // min@393
          anim.obj2d.curFrame = min(nbFrames, anim.obj2d.frames.length - 1);
        }
      }
    }
    if (this.customAnims != null) {
      while (this.customAnims.length > 0) {
        if (this.customAnims.length <= 0) {
          anim = null;
        }
        anim = this.customAnims.array[0];
        0++;
        anim.randValues(time);
      }
    }
    if (this.emitters != null) {
      while (this.emitters.length > 0) {
        if (this.emitters.length <= 0) {
          var em = null;
        }
        em = this.emitters.array[0];
        0++;
        if (em.visible) {
          // setTime@14053
          em.setTime(time, null);
        }
      }
    }
    // updateEvents@31817
    updateEvents(this.events, time, this.prevTime, this.duration);
    this.prevTime = this.localTime;
  }

  function sync(_: h2d.RenderContext) {
    var changed = this.posChanged;
    if (changed) {
      // calcAbsPos@3120
      this.calcAbsPos();
    }
    if (this.visible) {
      var curTime = this.localTime;
      // setTime@14050
      this.setTime(curTime);
      // sync@3118
      this.sync(ctx);
      this.localTime = this.localTime + ctx.elapsedTime * this.playSpeed;
      if (this.loop) {
        this.localTime = this.localTime % this.duration;
      }
      this.localTime = this.duration;
      if (this.onEnd != null) {
        this.onEnd();
      }
    }
  }
}

class hrt.prefab.fx.$FX2DAnimation extends hl.Class {
  var tmpPt: h3d.Vector4Impl;

  dynamic function __constructor__(_: h2d.Object) {
    // alloc_array@333
    // <none>@334
    this.customAnims = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.startLoop = 0;
    this.prevTime = -1;
    this.localTime = 0;
    // __constructor__@3146
    __constructor__(this, parent);
    this.random = new hxd.Rand@940(16777215);
    this.evaluator = new hrt.prefab.fx.Evaluator@1002(null, null);
    this.name = "FX2DAnimation";
    // setTime@14050
    this.setTime(0);
  }
}

class hrt.prefab.fx.$FX2D extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.startLoop = 0;
    this.loop = false;
    // alloc_array@333
    // <none>@334
    this.markers = <none>(alloc_array([missing expr], 0));
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$FX2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "startDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startLoop", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$FX2D.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.fx.$FX2D.serializablePropsFields;
  }
}

class hrt.prefab.fx.FX2D extends hrt.prefab.Object2D {
  var duration: Float;
  var startDelay: Float;
  var scriptCode: <none>;
  var cullingRadius: Float;
  var markers: hl.types.ArrayObj;
  var loop: Bool;
  var startLoop: Float;
  var : other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.FX2D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.startLoop = 0;
    this.loop = false;
    // alloc_array@333
    // <none>@334
    this.markers = <none>(alloc_array([missing expr], 0));
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$FX2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "startDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startLoop", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$FX2D.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.fx.$FX2D.serializablePropsFields;
  }

  function getObjAnimations(anims: hrt.prefab.Prefab, _: hl.types.ArrayObj) {
    if (elt._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // getObjAnimations@31957
      this.getObjAnimations(c, anims);
    }
    // to@4787
    var obj2d = elt.to(hrt.prefab.$Object2D);
    if (obj2d != null) {
    }
    if (obj2d.local2d == null) {
      return;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var anyFound = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = elt;
    // closure capture
    <construct0>().1 = anyFound;
    // closure : <none>@31982
    var makeVal = (name: other, def: <none>, _: other) -> {
      // getCurve@6177
      var c = getCurve(name.0, def, null);
      if (c != null) {
        if (name.1.length <= 0) {
          // __expand@84
          name.1.__expand(0);
        }
        name.1.array[0] = true;
      }
      if (c != null) {
        return VCurve(c);
      }
      return reg2;
    };
    // closure capture
    <construct0>().0 = elt;
    // closure capture
    <construct0>().1 = anyFound;
    // closure : <none>@31983
    var makeVector = (name: other, defVal: <none>, uniform: Float, scale: other, _: other) -> {
      uniform = if (scale == null) {
        true;
      } else {
        scale;
      };
      scale = if (reg4 == null) {
        1;
      } else {
        reg4;
      };
      // getCurves@6178
      var curves = getCurves(name.0, defVal);
      if (curves != null) {
      }
      if (curves.length == 0) {
        return null;
      }
      if (name.1.length <= 0) {
        // __expand@84
        name.1.__expand(0);
      }
      name.1.array[0] = true;
      if (uniform) {
        if (curves.length == 1) {
          if (curves.length <= 0) {
          }
          if (curves.array[0].name == defVal) {
            if (scale != 1) {
              if (curves.length <= 0) {
              }
              // makeVal@6153
              return VMult(curves.array[0].makeVal(null), VConst(scale));
            }
            if (curves.length <= 0) {
            }
            // makeVal@6153
            return curves.array[0].makeVal(null);
          }
        }
      }
      // getVectorValue@6181
      return getVectorValue(curves, uniform, scale, null);
    };
    // closure capture
    <construct0>().0 = elt;
    // closure capture
    <construct0>().1 = anyFound;
    // closure : <none>@31984
    var makeColor = (name: other, _: <none>) -> {
      // getCurves@6178
      var curves = getCurves(name.0, reg1);
      if (curves != null) {
      }
      if (curves.length == 0) {
        return null;
      }
      if (name.1.length <= 0) {
        // __expand@84
        name.1.__expand(0);
      }
      name.1.array[0] = true;
      // getColorValue@6182
      return getColorValue(curves);
    };
    new dynobj@10325()["elt2d"] = obj2d;
    new dynobj@10325()["obj2d"] = obj2d.local2d;
    new dynobj@10325()["position"] = makeVector("position", 0, null, null);
    new dynobj@10325()["scale"] = makeVector("scale", 1, true, null);
    new dynobj@10325()["rotation"] = makeVector("rotation", 0, null, 360);
    new dynobj@10325()["color"] = makeColor("color");
    new dynobj@10325()["visibility"] = makeVal("visibility", null);
    var anim = new dynobj@10325();
    // isOfType@387
    if (!isOfType(elt, hrt.prefab.l2d.$Anim2D)) {
      // isOfType@387
    }
    if (isOfType(elt, hrt.prefab.l2d.$Atlas)) {
      if (anyFound.length <= 0) {
        // __expand@84
        anyFound.__expand(0);
      }
      anyFound.array[0] = true;
    }
    if (anyFound.length <= 0) {
    }
    if (anyFound.array[0]) {
      // push@64
    }
  }

  function __makeInternal(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    var fromRef = if (this.shared.parentPrefab != null) {
      true;
    } else {
      false;
    };
    var useFXRoot = true;
    // getFXRoot@31880
    var root = getFXRoot(this);
    if (useFXRoot) {
      if (root != null) {
        var childrenBackup = this._children;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = root;
        // <none>@334
        this._children = <none>(alloc_array([missing expr], 1));
        // __makeInternal@6459
        var r = this.__makeInternal(sh);
        this._children = childrenBackup;
        return r;
      }
    }
    // __makeInternal@6459
    return this.__makeInternal(sh);
  }

  function postMakeInstance() {
    var fxanim = this.local2d;
    // init@14047
    fxanim.init(this);
    // getObjAnimations@31957
    this.getObjAnimations(this, fxanim.objects);
    // getCustomAnimations@31878
    getCustomAnimations(this, fxanim.customAnims, null);
  }

  function makeObject(_: h2d.Object): h2d.Object {
    // createInstance@31963
    var fxanim = this.createInstance(parent2d);
    fxanim.duration = this.duration;
    fxanim.loop = this.loop;
    fxanim.startLoop = this.startLoop;
    fxanim.playSpeed = 1;
    return fxanim;
  }

  function getTargetShader2D(_: <none>): h2d.Object {
    return this.local2d;
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    // check@14
    var fxanim = if (hrt.prefab.fx.$FX2DAnimation.check(this.local2d)) {
      this.local2d;
    } else {
      null;
    };
    fxanim.duration = this.duration;
    fxanim.loop = this.loop;
  }

  function createInstance(_: h2d.Object): hrt.prefab.fx.FX2DAnimation {
    var inst = new hrt.prefab.fx.FX2DAnimation@2245(parent);
    inst.prefab = this;
    return inst;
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
    // __makeInternal@31958
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6471
    this.copyFromDynamic(obj);
    if (obj["duration"] != null) {
    }
    this.duration = 0;
    if (obj["startDelay"] != null) {
    }
    this.startDelay = 0;
    if (obj["loop"] != null) {
    }
    if (obj["loop"]) {
    }
    this.loop = false;
    if (obj["startLoop"] != null) {
    }
    this.startLoop = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
    obj = obj;
    this.duration = obj.duration;
    this.startDelay = obj.startDelay;
    this.scriptCode = obj.scriptCode;
    this.cullingRadius = obj.cullingRadius;
    this.markers = obj.markers;
    this.loop = obj.loop;
    this.startLoop = obj.startLoop;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    if (this.duration != 0) {
      obj["duration"] = this.duration;
    }
    if (this.startDelay != 0) {
      obj["startDelay"] = this.startDelay;
    }
    if (this.loop != false) {
      obj["loop"] = this.loop;
    }
    if (this.startLoop != 0) {
      obj["startLoop"] = this.startLoop;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6474
    this.postCloneInit();
  }
}

static function <none>(elt: other, _: hrt.prefab.Prefab) {
  if (!reg1.enabled) {
    return;
  }
  // check@14
  var em = if (hrt.prefab.fx.$Emitter2D.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (em != null) {
    // check@14
    if (hrt.prefab.$Object2D.check(em)) {
    }
    var local2d = if (null != null) {
      null.local2d;
    } else {
      null;
    };
    if (local2d != null) {
      if (elt.1.emitters == null) {
        // alloc_array@333
        // <none>@334
        elt.1.emitters = <none>(alloc_array([missing expr], 0));
      }
      var emobj = local2d;
      // push@64
    }
  } else {
    if (reg1._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      if (elt.0.length <= 0) {
      }
      elt.0.array[0](c);
    }
  }
}

static function <none>(name: other, def: <none>, _: other): other {
  // getCurve@6177
  var c = getCurve(name.0, def, null);
  if (c != null) {
    if (name.1.length <= 0) {
      // __expand@84
      name.1.__expand(0);
    }
    name.1.array[0] = true;
  }
  if (c != null) {
    return VCurve(c);
  }
  return reg2;
}

static function <none>(name: other, defVal: <none>, uniform: Float, scale: other, _: other): other {
  uniform = if (scale == null) {
    true;
  } else {
    scale;
  };
  scale = if (reg4 == null) {
    1;
  } else {
    reg4;
  };
  // getCurves@6178
  var curves = getCurves(name.0, defVal);
  if (curves != null) {
  }
  if (curves.length == 0) {
    return null;
  }
  if (name.1.length <= 0) {
    // __expand@84
    name.1.__expand(0);
  }
  name.1.array[0] = true;
  if (uniform) {
    if (curves.length == 1) {
      if (curves.length <= 0) {
      }
      if (curves.array[0].name == defVal) {
        if (scale != 1) {
          if (curves.length <= 0) {
          }
          // makeVal@6153
          return VMult(curves.array[0].makeVal(null), VConst(scale));
        }
        if (curves.length <= 0) {
        }
        // makeVal@6153
        return curves.array[0].makeVal(null);
      }
    }
  }
  // getVectorValue@6181
  return getVectorValue(curves, uniform, scale, null);
}

static function <none>(name: other, _: <none>): other {
  // getCurves@6178
  var curves = getCurves(name.0, reg1);
  if (curves != null) {
  }
  if (curves.length == 0) {
    return null;
  }
  if (name.1.length <= 0) {
    // __expand@84
    name.1.__expand(0);
  }
  name.1.array[0] = true;
  // getColorValue@6182
  return getColorValue(curves);
}

