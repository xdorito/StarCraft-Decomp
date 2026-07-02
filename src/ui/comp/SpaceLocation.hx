// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$SpaceLocation extends hl.Class {
  var ref: domkit.CompSpaceLocation;

  dynamic function __constructor__(parent: ent.SpaceObject, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@27241
      this.onClick = this.onClick;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.obj = obj;
    // check@14
    var ship = if (ent.$Ship.check(obj)) {
      obj;
    } else {
      null;
    };
    if (obj == null) {
      var location = "lt;NULL&gt;";
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Location null obj");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Location null obj", false, new dynobj@10325(), null, null);
    } else {
      if (obj.planet != null) {
        location = obj.planet.<field86>();
      } else {
        if (ship != null) {
        }
        if (ship.status.constructorIndex == 1) {
          if (ship.status.constructorIndex == 1) {
            var b = ship.status.0;
            // getName@5656
            location = b.getName();
          } else {
            // thrown@23
            throw thrown("assert")
          }
        } else {
          // isOfType@387
          location = if (isOfType(obj, ent.b.$Station)) {
            obj.<field86>();
          } else {
            // getName@5534
            obj.<field45>().getName();
          };
        }
      }
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-location", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-location", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
  }
}

class ui.comp.SpaceLocation extends ui.comp.Element {
  var obj: ent.SpaceObject;
  static var ref: domkit.CompSpaceLocation;

  dynamic function onClick() {
    if (this.obj != null) {
      // isDown@15802
      if (isDown(17)) {
        // get_game@8357
        if (this.get_game().me.isAdmin) {
          // get_game@8357
          // tryCloseWindow@4980
          // get_game@8357
          // getService@12765
          // adminTeleport@16979
          adminTeleport(this.get_game().state.getService(st.service.$Teleport), this.obj, false, null, null);
          return;
        }
      }
      // get_game@8357
      // openGalaxyMap@13729
      this.get_game().ui.openGalaxyMap(this.obj);
    }
  }

  static function __constructor__(obj: ui.comp.SpaceLocation, parent: ent.SpaceObject, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@27241
      this.onClick = this.onClick;
    }
    // __constructor__@8666
    __constructor__(this, parent);
    this.obj = obj;
    // check@14
    var ship = if (ent.$Ship.check(obj)) {
      obj;
    } else {
      null;
    };
    if (obj == null) {
      var location = "lt;NULL&gt;";
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Location null obj");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Location null obj", false, new dynobj@10325(), null, null);
    } else {
      if (obj.planet != null) {
        location = obj.planet.<field86>();
      } else {
        if (ship != null) {
        }
        if (ship.status.constructorIndex == 1) {
          if (ship.status.constructorIndex == 1) {
            var b = ship.status.0;
            // getName@5656
            location = b.getName();
          } else {
            // thrown@23
            throw thrown("assert")
          }
        } else {
          // isOfType@387
          location = if (isOfType(obj, ent.b.$Station)) {
            obj.<field86>();
          } else {
            // getName@5534
            obj.<field45>().getName();
          };
        }
      }
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("space-location", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("space-location", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.SpaceLocation {
  return new ui.comp.SpaceLocation@19346(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

