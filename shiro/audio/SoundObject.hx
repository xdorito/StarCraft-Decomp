// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.audio.SoundObject extends fmod.Event {
  var ref: shiro.audio._SoundObject.SoundCache;
  var entity: ent.Entity;
  var follow: h3d.scene.Object;
  var currentParams: hl.types.ArrayObj;
  var keyParamValue: <none>;
  static var SILENT_EVENT: <none>;
  static var PLAY_SILENT: Bool;
  static var DEBUG: Bool;
  static var globalParams: hl.types.ArrayObj;

  static function __constructor__(ref: shiro.audio.SoundObject, _: shiro.audio._SoundObject.SoundCache) {
    // alloc_array@333
    // <none>@334
    this.currentParams = <none>(alloc_array([missing expr], 0));
    this.ref = ref;
    // __constructor__@8250
    __constructor__(this, ref.desc);
  }

  static function create(id: <none>, event: <none>): shiro.audio.SoundObject {
    if (!fmod.$Api.initialized) {
      return null;
    }
    // get@8263
    var ref = get(id, event);
    if (ref != null) {
    }
    if (ref.desc == null) {
      return null;
    }
    return new shiro.audio.SoundObject@1211(ref);
  }

  static function set_PLAY_SILENT(b: Bool): Bool {
    shiro.audio.$SoundObject.PLAY_SILENT = b;
    reload();
    return b;
  }

  static function reload() {
    reloadCache();
  }

  static function createFromRef(ref: shiro.audio._SoundObject.SoundCache): shiro.audio.SoundObject {
    if (!fmod.$Api.initialized) {
      return null;
    }
    if (ref.desc == null) {
      return null;
    }
    return new shiro.audio.SoundObject@1211(ref);
  }

  static function log(str: <none>) {
    if (shiro.audio.$SoundObject.DEBUG) {
      new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
      new dynobj@10325()["lineNumber"] = 362;
      new dynobj@10325()["className"] = "shiro.audio.SoundObject";
      new dynobj@10325()["methodName"] = "log";
      trace(str);
    }
  }

  static function formatParam(param: other, v: Dynamic): Dynamic {
    var props = param.props;
    if (props != null) {
      if (props.maxValue != null) {
        var f = v;
        var min = if (props.minValue != null) {
          props.minValue;
        } else {
          0;
        };
        var max = props.maxValue;
      }
      v = f - reg9 / reg9 - reg9;
      if (props.bool != null) {
        // indexOf@5
        var pindex = props.bool.indexOf("|", null);
        v = if (0 > pindex) {
          if (v) {
          }
          "none";
        } else {
          if (v) {
            // substr@8
          } else {
            // substr@8
          }
          props.bool.substr(pindex + 1, null);
        };
      }
    }
    return v;
  }

  static function getParamInf(id: <none>): other {
    // get@532
    return shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.get(id);
  }

  static function getGlobalSoundParam(paramId: <none>): Dynamic {
    return null;
  }

  static function getCacheData(id: <none>, eventId: <none>): shiro.audio._SoundObject.SoundCache {
    // get@8263
    return get(id, eventId);
  }

  function get_kind(): <none> {
    if (this.ref != null) {
      return this.ref.kind;
    }
    return null;
  }

  function toString(): <none> {
    if (this.ref == null) {
      return "#null";
    }
    if (this.ref.kind != null) {
    }
    if (this.ref.event != null) {
      return this.ref.event;
    }
    return "???";
  }

  function update(_: Float) {
    if (this.ref.params != null) {
      while (this.ref.params.length > 0) {
        if (this.ref.params.length <= 0) {
          var p = null;
        }
        p = this.ref.params.array[0];
        0++;
        var v = null;
        // get@532
        if (shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.get(p.id) != null) {
          v = shiro.audio.$SoundObject.getGlobalSoundParam(p.id);
        }
        if (this.entity != null) {
          v = this.entity.<field74>(p.id);
        }
        if (v == null) {
          continue;
        }
        // setParamValue@8255
        setParamValue(this, p.id, p, v, false);
      }
    }
    if (this.follow != null) {
      // getAbsPos@3919
      new h3d.VectorImpl@664(0, 0, 0).x = this.follow.getAbsPos()._41;
      new h3d.VectorImpl@664(0, 0, 0).y = this.follow.getAbsPos()._42;
      new h3d.VectorImpl@664(0, 0, 0).z = this.follow.getAbsPos()._43;
      // setPosition@8249
      this.setPosition(new h3d.VectorImpl@664(0, 0, 0));
    } else {
      if (this.entity != null) {
        // isRemoved@5414
        var pos = if (this.entity.isRemoved()) {
          null;
        } else {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          new h3d.VectorImpl@664(this.entity.x + get_value(st.$State.CURRENT_MODE).0.s3d.x, this.entity.y + get_value(st.$State.CURRENT_MODE).0.s3d.y, this.entity.z + get_value(st.$State.CURRENT_MODE).0.s3d.z);
        };
        if (pos == null) {
          // remove@8245
          this.remove();
          return;
        }
        // setPosition@8249
        this.setPosition(pos);
      }
    }
    // update@8246
    this.update(dt);
    // isOneshot@8234
    if (this.isOneshot()) {
      // release@8228
      this.release();
    }
  }

  function setParam(value: <none>, _: Dynamic) {
    if (this.ref == null) {
      return;
    }
    // getParam@8260
    var param = this.ref.getParam(pid);
    if (param == null) {
      // get@532
      param = shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.get(pid);
    }
    if (param == null) {
      if (this.ref.hasDynKey) {
        if (pid == "DynamicKey") {
          this.keyParamValue = value;
        }
      }
    }
    if (!shiro.audio.$SoundObject.PLAY_SILENT) {
      if (param == null) {
        return;
      }
    }
    // setParamValue@8255
    setParamValue(this, pid, param, value, true);
  }

  function setParamValue(param: <none>, value: other, lock: Dynamic, _: Bool) {
    // get@532
    var isGlobal = if (shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.get(pid) != null) {
      true;
    } else {
      false;
    };
    var params = if (isGlobal) {
      shiro.audio.$SoundObject.globalParams;
    } else {
      this.currentParams;
    };
    var pv = null;
    while (params.length > 0) {
      if (params.length <= 0) {
        var pv2 = null;
      }
      pv2 = params.array[0];
      0++;
      if (pv2.id == pid) {
        pv = pv2;
        break;
      }
    }
    if (pv != null) {
      if (pv.value == value) {
        return;
      }
    }
    var first = false;
    if (pv == null) {
      first = true;
      pv = {id: pid, lock: false, value: null};
      // push@64
    }
    if (lock) {
      pv.lock = true;
    } else {
      if (pv.lock) {
        return;
      }
    }
    pv.value = value;
    if (param == null) {
      return;
    }
    var paramId = if (param.paramId != null) {
      param.paramId;
    } else {
      pid;
    };
    // formatParam@8275
    var v = formatParam(param, value);
    if (paramId != null) {
      if (isGlobal) {
        // isOfType@387
        var valid = if (isOfType(v, hl.BaseType)) {
          // setGlobalParameter@16621
          setGlobalParameter(paramId, v);
        } else {
          // isOfType@387
          if (isOfType(v, hl.BaseType)) {
            if (v) {
            }
            // setGlobalParameter@16621
            setGlobalParameter(paramId, 0);
          } else {
            // string@388
            // setGlobalParameterWithLabel@16622
            if (!setGlobalParameterWithLabel(paramId, string(v))) {
              if (param.props != null) {
              }
              null;
            } else {
              true;
            };
          };
        };
        if (!valid) {
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          if (shiro.audio.$SoundObject.DEBUG) {
            new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
            new dynobj@10325()["lineNumber"] = 362;
            new dynobj@10325()["className"] = "shiro.audio.SoundObject";
            new dynobj@10325()["methodName"] = "log";
            trace("FMOD Error: while setting global parameter "" + paramId + "" (" + string(v) + ")");
          }
        }
      } else {
        // isOfType@387
        valid = if (isOfType(v, hl.BaseType)) {
          // setParameter@8239
          this.setParameter(paramId, v);
        } else {
          // isOfType@387
          if (isOfType(v, hl.BaseType)) {
            if (v) {
            }
            // setParameter@8239
            this.setParameter(paramId, 0);
          } else {
            // string@388
            // setParameterWithLabel@8240
            if (!this.setParameterWithLabel(paramId, string(v))) {
              if (param.props != null) {
              }
              null;
            } else {
              true;
            };
          };
        };
        if (!valid) {
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // __add__@21
          // toString@8252
          // __add__@21
          // __add__@21
          if (shiro.audio.$SoundObject.DEBUG) {
            new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
            new dynobj@10325()["lineNumber"] = 362;
            new dynobj@10325()["className"] = "shiro.audio.SoundObject";
            new dynobj@10325()["methodName"] = "log";
            trace("FMOD Error: while setting local parameter "" + paramId + "" (" + string(v) + ") for "" + this.toString() + """);
          }
        }
      }
    }
    if (!first) {
      // isOfType@387
      if (isOfType(v, hl.BaseType)) {
        var sub = null;
        if (v) {
          if (param.props != null) {
          }
          sub = null;
        } else {
          if (!v) {
            if (param.props != null) {
            }
            sub = null;
          }
        }
        if (sub != null) {
          // create@8277
          var c = create(sub, null);
          if (c != null) {
            c.entity = this.entity;
            c.follow = this.follow;
            // play@8256
            c.play(null);
          }
        }
      }
    }
  }

  function play(_: <none>) {
    if (this.ref.hasDynKey) {
      if (this.context == null) {
        // enableProgrammerSound@8244
        this.enableProgrammerSound();
      }
      dialogueKey = this.keyParamValue;
    }
    // play@8226
    this.play(dialogueKey);
  }

  function setParams(_: haxe.ds.StringMap) {
    if (this.ref == null) {
      return;
    }
    // keys@536
    var p = params.keys();
    while (p.hasNext()) {
      p = p.next();
      // get@532
      // setParam@8254
      this.setParam(p, params.get(p));
    }
  }

  function __string(): hl.Bytes {
    // toString@8252
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class shiro.audio._SoundObject.SoundCache {
  var kind: <none>;
  var event: <none>;
  var params: hl.types.ArrayObj;
  var desc: other;
  var unbound: hl.types.ArrayObj;
  var hasDynKey: Bool;
  static var CACHE: haxe.ds.StringMap;
  static var ALL_PARAMS: haxe.ds.StringMap;
  static var GLOBAL_PARAMS: haxe.ds.StringMap;

  static function __constructor__(kind: shiro.audio._SoundObject.SoundCache, event: <none>, _: <none>) {
    this.kind = kind;
    this.event = event;
    // reload@8259
    this.reload();
  }

  static function getGlobalParameter(pid: <none>): other {
    // get@532
    return shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.get(pid);
  }

  static function reloadParams() {
    shiro.audio._SoundObject.$SoundCache.ALL_PARAMS = new haxe.ds.StringMap@137();
    while ($Data.sound.all.length > 0) {
      reg8++;
      if ($Data.sound.all.length <= 0) {
        var s = null;
      }
      s = $Data.sound.all.array[0];
      if (s.params == null) {
        continue;
      }
      while (s.params.length > 0) {
        reg9++;
        if (s.params.length <= 0) {
          var p = null;
        }
        p = s.params.array[0];
        if (p.id == null) {
          continue;
        }
        if (p.paramId != null) {
          // exists@534
          if (!shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.exists(p.paramId)) {
            // set@533
            shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.set(p.paramId, p);
          }
        }
        // exists@534
        if (!shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.exists(p.id)) {
          // set@533
          shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.set(p.id, p);
        }
      }
    }
    shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS = new haxe.ds.StringMap@137();
    // resolve@551
    var globalSound = $Data.sound.resolve("Global", true, null);
    if (globalSound != null) {
      if (globalSound.params != null) {
        while (globalSound.params.length > 0) {
          reg8++;
          if (globalSound.params.length <= 0) {
            p = null;
          }
          p = globalSound.params.array[0];
          if (p.id == null) {
            continue;
          }
          // set@533
          shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.set(p.id, p);
        }
      }
    }
  }

  static function reloadCache() {
    reloadParams();
    // iterator@537
    var p = shiro.audio._SoundObject.$SoundCache.CACHE.iterator();
    while (p.hasNext()) {
      p = p.next();
      // reload@8259
      p.reload();
    }
  }

  static function get(id: <none>, eventId: <none>): shiro.audio._SoundObject.SoundCache {
    var cid = if (eventId != null) {
      eventId;
    } else {
      id;
    };
    if (cid == null) {
      return null;
    }
    // get@532
    var c = shiro.audio._SoundObject.$SoundCache.CACHE.get(cid);
    if (c == null) {
      c = new shiro.audio._SoundObject.SoundCache@1212(cid, cid);
      // set@533
      shiro.audio._SoundObject.$SoundCache.CACHE.set(cid, c);
    }
    return c;
  }

  static function isGlobalParameter(pid: <none>): Bool {
    // get@532
    if (shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.get(pid) != null) {
    }
    return false;
  }

  function reload() {
    if (shiro.audio._SoundObject.$SoundCache.ALL_PARAMS == null) {
      reloadParams();
    }
    this.hasDynKey = false;
    this.params = null;
    this.desc = null;
    this.unbound = null;
    var inf = null;
    var eventID = this.event;
    if (this.kind != null) {
      // get@532
      inf = $Data.sound.byId.get(this.kind);
      if (eventID == null) {
        if (inf != null) {
        }
        eventID = null;
        if (eventID == null) {
          if (shiro.audio.$SoundObject.PLAY_SILENT) {
            eventID = shiro.audio.$SoundObject.SILENT_EVENT;
          }
        }
      }
    }
    if (eventID == null) {
      return;
    }
    // getEventDescription@16619
    this.desc = getEventDescription(eventID);
    if (this.desc == null) {
      if (shiro.audio.$SoundObject.DEBUG) {
        // __add__@21
        // __add__@21
        if (this.kind != null) {
          if (this.kind == null) {
          }
          // __add__@21
          // __add__@21
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
        new dynobj@10325()["lineNumber"] = 362;
        new dynobj@10325()["className"] = "shiro.audio.SoundObject";
        new dynobj@10325()["methodName"] = "log";
        trace("Event description "" + eventID + "" not found" + "");
      }
      return;
    }
    if (inf != null) {
      if (inf.params != null) {
        while (inf.params.length > 0) {
          reg22++;
          if (inf.params.length <= 0) {
            var p = null;
          }
          p = inf.params.array[0];
          if (p.id != null) {
            if (p.id == "DynamicKey") {
              this.hasDynKey = true;
            }
          }
        }
      }
    }
    // studio_eventdescription_get_parameter_description_count@28538
    var count = studio_eventdescription_get_parameter_description_count(this.desc);
    if (count == 0) {
      return;
    }
    // alloc_array@333
    // <none>@334
    this.params = <none>(alloc_array([missing expr], 0));
    while (count > 0) {
      var i = 0;
      i++;
      // studio_eventdescription_get_parameter_description_name_by_index@28539
      // fromUTF8@19
      var pname = fromUTF8(studio_eventdescription_get_parameter_description_name_by_index(this.desc, i));
      var found = false;
      if (inf != null) {
        if (inf.params != null) {
          while (inf.params.length > 0) {
            reg32++;
            if (inf.params.length <= 0) {
              p = null;
            }
            p = inf.params.array[0];
            if (p.paramId != null) {
              var pid = p.paramId;
            }
            pid = p.id;
            if (pid == pname) {
              found = true;
              // push@64
              break;
            }
          }
        }
      }
      if (!found) {
        // get@532
        p = shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.get(pname);
        if (p == null) {
          if (shiro.audio.$SoundObject.PLAY_SILENT) {
            if (this.unbound == null) {
              // alloc_array@333
              // <none>@334
              this.unbound = <none>(alloc_array([missing expr], 0));
            }
            // push@64
          }
          continue;
        }
        // push@64
      }
    }
    if (inf != null) {
      if (inf.params != null) {
        while (inf.params.length > 0) {
          reg23++;
          if (inf.params.length <= 0) {
            p = null;
          }
          p = inf.params.array[0];
          // indexOf@75
          if (0 > this.params.indexOf(p, null)) {
            if (p.props != null) {
              if (p.props.triggerOn == null) {
              }
              if (p.props.triggerOff != null) {
                // push@64
              }
            }
          }
        }
      }
    }
  }

  function getParam(_: <none>): other {
    if (this.params == null) {
      return null;
    }
    while (this.params.length > 0) {
      if (this.params.length <= 0) {
        var inf = null;
      }
      inf = this.params.array[0];
      0++;
      if (inf.id == p) {
        return inf;
      }
    }
    return null;
  }
}

class shiro.audio._SoundObject.$SoundCache extends hl.Class {
  var CACHE: haxe.ds.StringMap;
  var ALL_PARAMS: haxe.ds.StringMap;
  var GLOBAL_PARAMS: haxe.ds.StringMap;

  dynamic function __constructor__(event: <none>, _: <none>) {
    this.kind = kind;
    this.event = event;
    // reload@8259
    this.reload();
  }

  dynamic function getGlobalParameter(): other {
    // get@532
    return shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.get(pid);
  }

  dynamic function reloadParams() {
    shiro.audio._SoundObject.$SoundCache.ALL_PARAMS = new haxe.ds.StringMap@137();
    while ($Data.sound.all.length > 0) {
      reg8++;
      if ($Data.sound.all.length <= 0) {
        var s = null;
      }
      s = $Data.sound.all.array[0];
      if (s.params == null) {
        continue;
      }
      while (s.params.length > 0) {
        reg9++;
        if (s.params.length <= 0) {
          var p = null;
        }
        p = s.params.array[0];
        if (p.id == null) {
          continue;
        }
        if (p.paramId != null) {
          // exists@534
          if (!shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.exists(p.paramId)) {
            // set@533
            shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.set(p.paramId, p);
          }
        }
        // exists@534
        if (!shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.exists(p.id)) {
          // set@533
          shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.set(p.id, p);
        }
      }
    }
    shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS = new haxe.ds.StringMap@137();
    // resolve@551
    var globalSound = $Data.sound.resolve("Global", true, null);
    if (globalSound != null) {
      if (globalSound.params != null) {
        while (globalSound.params.length > 0) {
          reg8++;
          if (globalSound.params.length <= 0) {
            p = null;
          }
          p = globalSound.params.array[0];
          if (p.id == null) {
            continue;
          }
          // set@533
          shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.set(p.id, p);
        }
      }
    }
  }

  dynamic function reloadCache() {
    reloadParams();
    // iterator@537
    var p = shiro.audio._SoundObject.$SoundCache.CACHE.iterator();
    while (p.hasNext()) {
      p = p.next();
      // reload@8259
      p.reload();
    }
  }

  dynamic function get(eventId: <none>): shiro.audio._SoundObject.SoundCache {
    var cid = if (eventId != null) {
      eventId;
    } else {
      id;
    };
    if (cid == null) {
      return null;
    }
    // get@532
    var c = shiro.audio._SoundObject.$SoundCache.CACHE.get(cid);
    if (c == null) {
      c = new shiro.audio._SoundObject.SoundCache@1212(cid, cid);
      // set@533
      shiro.audio._SoundObject.$SoundCache.CACHE.set(cid, c);
    }
    return c;
  }

  dynamic function isGlobalParameter(): Bool {
    // get@532
    if (shiro.audio._SoundObject.$SoundCache.GLOBAL_PARAMS.get(pid) != null) {
    }
    return false;
  }
}

class shiro.audio.$SoundObject extends hl.Class {
  var SILENT_EVENT: <none>;
  var PLAY_SILENT: Bool;
  var DEBUG: Bool;
  var globalParams: hl.types.ArrayObj;

  dynamic function __constructor__(_: shiro.audio._SoundObject.SoundCache) {
    // alloc_array@333
    // <none>@334
    this.currentParams = <none>(alloc_array([missing expr], 0));
    this.ref = ref;
    // __constructor__@8250
    __constructor__(this, ref.desc);
  }

  dynamic function create(event: <none>): shiro.audio.SoundObject {
    if (!fmod.$Api.initialized) {
      return null;
    }
    // get@8263
    var ref = get(id, event);
    if (ref != null) {
    }
    if (ref.desc == null) {
      return null;
    }
    return new shiro.audio.SoundObject@1211(ref);
  }

  dynamic function set_PLAY_SILENT(): Bool {
    shiro.audio.$SoundObject.PLAY_SILENT = b;
    reload();
    return b;
  }

  dynamic function reload() {
    reloadCache();
  }

  dynamic function createFromRef(): shiro.audio.SoundObject {
    if (!fmod.$Api.initialized) {
      return null;
    }
    if (ref.desc == null) {
      return null;
    }
    return new shiro.audio.SoundObject@1211(ref);
  }

  dynamic function log() {
    if (shiro.audio.$SoundObject.DEBUG) {
      new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
      new dynobj@10325()["lineNumber"] = 362;
      new dynobj@10325()["className"] = "shiro.audio.SoundObject";
      new dynobj@10325()["methodName"] = "log";
      trace(str);
    }
  }

  dynamic function formatParam(v: Dynamic): Dynamic {
    var props = param.props;
    if (props != null) {
      if (props.maxValue != null) {
        var f = v;
        var min = if (props.minValue != null) {
          props.minValue;
        } else {
          0;
        };
        var max = props.maxValue;
      }
      v = f - reg9 / reg9 - reg9;
      if (props.bool != null) {
        // indexOf@5
        var pindex = props.bool.indexOf("|", null);
        v = if (0 > pindex) {
          if (v) {
          }
          "none";
        } else {
          if (v) {
            // substr@8
          } else {
            // substr@8
          }
          props.bool.substr(pindex + 1, null);
        };
      }
    }
    return v;
  }

  dynamic function getParamInf(): other {
    // get@532
    return shiro.audio._SoundObject.$SoundCache.ALL_PARAMS.get(id);
  }

  dynamic function getGlobalSoundParam(): Dynamic {
    return null;
  }

  dynamic function getCacheData(eventId: <none>): shiro.audio._SoundObject.SoundCache {
    // get@8263
    return get(id, eventId);
  }
}

