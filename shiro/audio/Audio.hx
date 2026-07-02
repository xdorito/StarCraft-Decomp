// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.audio.$Audio extends hl.Class {
  var SOUND_BASE_PATH: <none>;
  var MASTER_BANK: <none>;
  var GLOBAL: shiro.audio.SoundObject;
  var MUSIC: shiro.audio.SoundObject;
  var AMBIENT: shiro.audio.SoundObject;
  var NULL_SO: shiro.audio.SoundObject;

  dynamic function play(event: <none>, params: haxe.ds.StringMap): shiro.audio.SoundObject {
    // create@8277
    var so = create(sound, event);
    if (so == null) {
      return shiro.audio.$Audio.NULL_SO;
    }
    if (params != null) {
      // setParams@8257
      so.setParams(params);
    }
    // play@8256
    so.play(null);
    return so;
  }

  dynamic function update() {
    // update@16626
    update(dt);
    shiro.audio.$Audio.NULL_SO.entity = null;
    shiro.audio.$Audio.NULL_SO.follow = null;
  }

  dynamic function reload() {
    reload();
  }

  dynamic function getEventData(ent: ent.Entity, params: haxe.ds.StringMap): shiro.audio._SoundObject.SoundCache {
    // lastIndexOf@6
    var at = event.lastIndexOf("@", null);
    var id = if (0 <= at) {
      // substr@8
      event.substr(0, at);
    } else {
      event;
    };
    var cacheData = null;
    // startsWith@15800
    if (startsWith(id, "sfx:")) {
      // substr@8
      var sid = id.substr(4, null);
      // resolve@551
      var sound = $Data.sound.resolve(sid, true, null);
      if (sound != null) {
        var evtId = if (sound.eventId != null) {
          shiro.audio.$Audio.makeEventId(sound.eventId, ent, params);
        } else {
          null;
        };
        // getCacheData@8276
        cacheData = getCacheData(sound.id, evtId);
        if (cacheData == null) {
          if (shiro.audio.$SoundObject.DEBUG) {
            // __add__@21
            new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
            new dynobj@10325()["lineNumber"] = 362;
            new dynobj@10325()["className"] = "shiro.audio.SoundObject";
            new dynobj@10325()["methodName"] = "log";
            trace("Missing sound." + evtId);
          }
        }
      }
    } else {
      // startsWith@15800
      if (startsWith(id, "event:")) {
        var eventId = shiro.audio.$Audio.makeEventId(id, ent, params);
        // getCacheData@8276
        cacheData = getCacheData(null, eventId);
        if (cacheData == null) {
          if (shiro.audio.$SoundObject.DEBUG) {
            // __add__@21
            new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
            new dynobj@10325()["lineNumber"] = 362;
            new dynobj@10325()["className"] = "shiro.audio.SoundObject";
            new dynobj@10325()["methodName"] = "log";
            trace("Missing sound." + eventId);
          }
        }
      }
    }
    return cacheData;
  }

  dynamic function init() {
    // init@16607
    // set_DEBUG_FLAGS@16606
    if (!opts.skipLoadBanks) {
      // listDirectory@16314
      var dirs = listDirectory(shiro.audio.$Audio.SOUND_BASE_PATH, [unknown enum variant]);
      while (dirs.length > 0) {
        if (dirs.length <= 0) {
          var f = null;
        }
        f = dirs.array[0];
        0++;
        // endsWith@16270
        if (endsWith(f, ".bank")) {
          if (f != shiro.audio.$Audio.MASTER_BANK) {
            // indexOf@5
            if (0 <= f.indexOf("_", null)) {
              continue;
            }
            // loadBank@16609
            loadBank(f, null);
          }
        }
      }
    }
  }

  dynamic function makeEventId(ent: ent.Entity, params: haxe.ds.StringMap): <none> {
    // closure capture
    <construct0>().0 = ent;
    // closure capture
    <construct0>().1 = params;
    // closure : <none>@41163
    // map@615
    return new EReg@256("\[[A-Za-z_]*\]", "g").map(eventId, (r: other, _: EReg) -> {
      // matched@608
      var m = reg1.matched(0);
      // substr@8
      var pid = m.substr(1, m.length - 2);
      if (r.1 != null) {
        // get@532
      }
      var v = if (null != null) {
        null;
      } else {
        if (r.0 != null) {
          r.0.<field74>(pid);
        } else {
          null;
        };
      };
      if (v != null) {
        // isOfType@387
      }
      if (!isOfType(v, $String)) {
        return "None";
      }
      return v;
    });
  }

  dynamic function stopAll(clearEntities: other) {
    ambient = if (ambient == null) {
      false;
    } else {
      ambient;
    };
    clearEntities = if (clearEntities == null) {
      true;
    } else {
      clearEntities;
    };
    while (fmod.$Api.objects.length > 0) {
      if (fmod.$Api.objects.length <= 0) {
        var o = null;
      }
      o = fmod.$Api.objects.array[0];
      0++;
      if (clearEntities) {
        // check@14
        if (shiro.audio.$SoundObject.check(o)) {
          var so = o;
        }
        so = null;
        if (so != null) {
          so.entity = null;
        }
      }
      if (!ambient) {
        if (o != shiro.audio.$Audio.MUSIC) {
          if (o != shiro.audio.$Audio.GLOBAL) {
          }
        }
        if (o == shiro.audio.$Audio.AMBIENT) {
          continue;
        }
      }
      // stop@8227
      o.stop(null);
    }
    // update@16626
    update(0);
  }

  dynamic function handleCustomEvent(obj: h3d.scene.Object, event: <none>, params: haxe.ds.StringMap): shiro.audio.SoundObject {
    // getEventData@16635
    var cacheData = getEventData(event, ent, params);
    if (cacheData == null) {
      return shiro.audio.$Audio.NULL_SO;
    }
    // createFromRef@8278
    var so = createFromRef(cacheData);
    if (so != null) {
      // lastIndexOf@6
      var at = event.lastIndexOf("@", null);
      if (params != null) {
        // setParams@8257
        so.setParams(params);
      }
      so.entity = ent;
      so.follow = obj;
      if (0 <= at) {
        // substr@8
        var attach = obj.cullingCollider(event.substr(at + 1, null));
        if (attach != null) {
          so.follow = attach;
        }
      }
      // play@8256
      so.play(null);
    }
    if (so != null) {
      return so;
    }
    return shiro.audio.$Audio.NULL_SO;
  }
}

class shiro.audio.Audio {
  static var SOUND_BASE_PATH: <none>;
  static var MASTER_BANK: <none>;
  static var GLOBAL: shiro.audio.SoundObject;
  static var MUSIC: shiro.audio.SoundObject;
  static var AMBIENT: shiro.audio.SoundObject;
  static var NULL_SO: shiro.audio.SoundObject;

  static function play(sound: <none>, event: <none>, params: haxe.ds.StringMap): shiro.audio.SoundObject {
    // create@8277
    var so = create(sound, event);
    if (so == null) {
      return shiro.audio.$Audio.NULL_SO;
    }
    if (params != null) {
      // setParams@8257
      so.setParams(params);
    }
    // play@8256
    so.play(null);
    return so;
  }

  static function update(dt: Float) {
    // update@16626
    update(dt);
    shiro.audio.$Audio.NULL_SO.entity = null;
    shiro.audio.$Audio.NULL_SO.follow = null;
  }

  static function reload() {
    reload();
  }

  static function getEventData(event: <none>, ent: ent.Entity, params: haxe.ds.StringMap): shiro.audio._SoundObject.SoundCache {
    // lastIndexOf@6
    var at = event.lastIndexOf("@", null);
    var id = if (0 <= at) {
      // substr@8
      event.substr(0, at);
    } else {
      event;
    };
    var cacheData = null;
    // startsWith@15800
    if (startsWith(id, "sfx:")) {
      // substr@8
      var sid = id.substr(4, null);
      // resolve@551
      var sound = $Data.sound.resolve(sid, true, null);
      if (sound != null) {
        var evtId = if (sound.eventId != null) {
          shiro.audio.$Audio.makeEventId(sound.eventId, ent, params);
        } else {
          null;
        };
        // getCacheData@8276
        cacheData = getCacheData(sound.id, evtId);
        if (cacheData == null) {
          if (shiro.audio.$SoundObject.DEBUG) {
            // __add__@21
            new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
            new dynobj@10325()["lineNumber"] = 362;
            new dynobj@10325()["className"] = "shiro.audio.SoundObject";
            new dynobj@10325()["methodName"] = "log";
            trace("Missing sound." + evtId);
          }
        }
      }
    } else {
      // startsWith@15800
      if (startsWith(id, "event:")) {
        var eventId = shiro.audio.$Audio.makeEventId(id, ent, params);
        // getCacheData@8276
        cacheData = getCacheData(null, eventId);
        if (cacheData == null) {
          if (shiro.audio.$SoundObject.DEBUG) {
            // __add__@21
            new dynobj@10325()["fileName"] = "shiro/audio/SoundObject.hx";
            new dynobj@10325()["lineNumber"] = 362;
            new dynobj@10325()["className"] = "shiro.audio.SoundObject";
            new dynobj@10325()["methodName"] = "log";
            trace("Missing sound." + eventId);
          }
        }
      }
    }
    return cacheData;
  }

  static function init(opts: other) {
    // init@16607
    // set_DEBUG_FLAGS@16606
    if (!opts.skipLoadBanks) {
      // listDirectory@16314
      var dirs = listDirectory(shiro.audio.$Audio.SOUND_BASE_PATH, [unknown enum variant]);
      while (dirs.length > 0) {
        if (dirs.length <= 0) {
          var f = null;
        }
        f = dirs.array[0];
        0++;
        // endsWith@16270
        if (endsWith(f, ".bank")) {
          if (f != shiro.audio.$Audio.MASTER_BANK) {
            // indexOf@5
            if (0 <= f.indexOf("_", null)) {
              continue;
            }
            // loadBank@16609
            loadBank(f, null);
          }
        }
      }
    }
  }

  static function makeEventId(eventId: <none>, ent: ent.Entity, params: haxe.ds.StringMap): <none> {
    // closure capture
    <construct0>().0 = ent;
    // closure capture
    <construct0>().1 = params;
    // closure : <none>@41163
    // map@615
    return new EReg@256("\[[A-Za-z_]*\]", "g").map(eventId, (r: other, _: EReg) -> {
      // matched@608
      var m = reg1.matched(0);
      // substr@8
      var pid = m.substr(1, m.length - 2);
      if (r.1 != null) {
        // get@532
      }
      var v = if (null != null) {
        null;
      } else {
        if (r.0 != null) {
          r.0.<field74>(pid);
        } else {
          null;
        };
      };
      if (v != null) {
        // isOfType@387
      }
      if (!isOfType(v, $String)) {
        return "None";
      }
      return v;
    });
  }

  static function stopAll(ambient: other, clearEntities: other) {
    ambient = if (ambient == null) {
      false;
    } else {
      ambient;
    };
    clearEntities = if (clearEntities == null) {
      true;
    } else {
      clearEntities;
    };
    while (fmod.$Api.objects.length > 0) {
      if (fmod.$Api.objects.length <= 0) {
        var o = null;
      }
      o = fmod.$Api.objects.array[0];
      0++;
      if (clearEntities) {
        // check@14
        if (shiro.audio.$SoundObject.check(o)) {
          var so = o;
        }
        so = null;
        if (so != null) {
          so.entity = null;
        }
      }
      if (!ambient) {
        if (o != shiro.audio.$Audio.MUSIC) {
          if (o != shiro.audio.$Audio.GLOBAL) {
          }
        }
        if (o == shiro.audio.$Audio.AMBIENT) {
          continue;
        }
      }
      // stop@8227
      o.stop(null);
    }
    // update@16626
    update(0);
  }

  static function handleCustomEvent(ent: ent.Entity, obj: h3d.scene.Object, event: <none>, params: haxe.ds.StringMap): shiro.audio.SoundObject {
    // getEventData@16635
    var cacheData = getEventData(event, ent, params);
    if (cacheData == null) {
      return shiro.audio.$Audio.NULL_SO;
    }
    // createFromRef@8278
    var so = createFromRef(cacheData);
    if (so != null) {
      // lastIndexOf@6
      var at = event.lastIndexOf("@", null);
      if (params != null) {
        // setParams@8257
        so.setParams(params);
      }
      so.entity = ent;
      so.follow = obj;
      if (0 <= at) {
        // substr@8
        var attach = obj.cullingCollider(event.substr(at + 1, null));
        if (attach != null) {
          so.follow = attach;
        }
      }
      // play@8256
      so.play(null);
    }
    if (so != null) {
      return so;
    }
    return shiro.audio.$Audio.NULL_SO;
  }
}

static function <none>(r: other, _: EReg): <none> {
  // matched@608
  var m = reg1.matched(0);
  // substr@8
  var pid = m.substr(1, m.length - 2);
  if (r.1 != null) {
    // get@532
  }
  var v = if (null != null) {
    null;
  } else {
    if (r.0 != null) {
      r.0.<field74>(pid);
    } else {
      null;
    };
  };
  if (v != null) {
    // isOfType@387
  }
  if (!isOfType(v, $String)) {
    return "None";
  }
  return v;
}

