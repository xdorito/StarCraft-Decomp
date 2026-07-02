// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.script.Context {
  var player: st.Player;
  var parsedExprs: haxe.ds.StringMap;
  var wrappedObjects: haxe.ds.ObjectMap;
  var interp: hscript.Interp;
  static var KINDS: haxe.ds.StringMap;

  static function isVars(e: other): Bool {
    switch (e.e.constructorIndex) {
      default:
        return false;
        e = e.e.0;
        if (e.e.constructorIndex == 1) {
          if (e.e.0 == "vars") {
            return true;
          }
          // isVars@9784
          return isVars(e);
        }
        // isVars@9784
        return isVars(e);
        e = e.e.0;
        // isVars@9784
        return isVars(e);
    }
  }

  static function __constructor__(player: logic.script.Context, _: st.Player) {
    this.wrappedObjects = new haxe.ds.ObjectMap@347();
    this.parsedExprs = new haxe.ds.StringMap@137();
    this.player = player;
    this.interp = new hscript.Interp@1173();
    // setContext@9783
    this.setContext(new logic.script.PlayerApi@32192(this));
  }

  function wrap(v: hl.Class, _: Dynamic): logic.script.BaseApi {
    if (v == null) {
      return null;
    }
    // get@2568
    var w = this.wrappedObjects.get(v);
    if (w == null) {
      if (cl == logic.script.$SpaceObjectApi) {
        // getBaseClass@37419
        cl = getBaseClass(v);
      }
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = this;
      alloc_array([missing expr], 2)[1] = v;
      // <none>@334
      // alloc@626
      // createInstance@16368
      w = createInstance(cl, alloc(<none>(alloc_array([missing expr], 2)), true));
      // set@2567
      this.wrappedObjects.set(v, w);
    }
    return w;
  }

  function sync() {
    // wrap@9777
    // set@533
    this.interp.variables.set("ship", this.wrap(logic.script.$ShipApi, this.player.currentShip));
    var planet = if (this.player.currentShip != null) {
      this.player.currentShip.planet;
    } else {
      // getCurrentPlanet@10092
      this.player.persona.getCurrentPlanet();
    };
    // wrap@9777
    // set@533
    this.interp.variables.set("planet", this.wrap(logic.script.$PlanetApi, planet));
  }

  function evalString(_: <none>): Dynamic {
    // get@532
    var expr = this.parsedExprs.get(str);
    if (expr == null) {
      // parseString@9780
      expr = this.parseString(str);
      // set@533
      this.parsedExprs.set(str, expr);
    }
    // eval@9782
    return this.eval(expr);
  }

  function parseString(_: <none>): other {
    var p = new hscript.Parser@5530();
    p.allowTypes = true;
    // parseString@17967
    var expr = p.parseString(str, null, null);
    // modifyExpr@9781
    this.modifyExpr(expr);
    return expr;
  }

  function modifyExpr(_: other) {
    // closure : modifyExpr@9781
    // iter@18018
    iter(e, this.modifyExpr);
    switch (e.e.constructorIndex) {
      case 5:
        if (e.e.0.e.constructorIndex == 1) {
          var i = e.e.0.e.0;
          var name = e.e.1;
          // exists@534
          if (logic.script.$Context.KINDS.exists(i)) {
            e.e = EConst(CString(name));
          }
        }
      case 6:
        var op = e.e.0;
        var evars = e.e.1;
        // isVars@9784
        if (isVars(evars)) {
          // charCodeAt@3
          if (op.charCodeAt(op.length - 1) != null) {
            if (op.charCodeAt(op.length - 1) == 61) {
              if (op != "==") {
                if (op != "!=") {
                  if (op != ">=") {
                    if (op != "<=") {
                      // alloc_array@333
                      alloc_array([missing expr], 1)[0] = {e: e.e, line: e.line, origin: e.origin, pmax: e.pmax, pmin: e.pmin};
                      // <none>@334
                      e.e = ECall({e: EIdent("varsChanged"), line: e.line, origin: e.origin, pmax: e.pmax, pmin: e.pmin}, <none>(alloc_array([missing expr], 1)));
                    }
                  }
                }
              }
            }
          }
        }
      case 7:
        evars = e.e.2;
        if (e.e.0 != null) {
          if (e.e.0.length == 2) {
            // string_compare@2484
          }
        }
        if (string_compare(e.e.0.bytes, "++", e.e.0.length) != 0) {
          if (e.e.0 != null) {
            if (e.e.0.length == 2) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(e.e.0.bytes, "--", e.e.0.length) != 0) {
        } else {
          // isVars@9784
          if (isVars(evars)) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = {e: e.e, line: e.line, origin: e.origin, pmax: e.pmax, pmin: e.pmin};
            // <none>@334
            e.e = ECall({e: EIdent("varsChanged"), line: e.line, origin: e.origin, pmax: e.pmax, pmin: e.pmin}, <none>(alloc_array([missing expr], 1)));
          }
        }
    }
  }

  function eval(_: other): Dynamic {
    // execute@9975
    return this.interp.execute(expr);
  }

  function setContext(_: Dynamic) {
    // getClass@15771
    var c = getClass(obj);
    while (c != null) {
      // getInstanceFields@16373
      while (getInstanceFields(c).length > 0) {
        if (getInstanceFields(c).length <= 0) {
          var f = null;
        }
        f = getInstanceFields(c).array[0];
        0++;
        // field@15987
        var v = field(obj, f);
        if (v != null) {
          if ([missing expr] == 10) {
          }
        }
        if (false) {
          // set@533
          this.interp.variables.set(f, v);
        }
      }
      // getSuperClass@16364
      c = getSuperClass(c);
    }
  }
}

class logic.script.$Context extends hl.Class {
  var KINDS: haxe.ds.StringMap;

  dynamic function isVars(): Bool {
    switch (e.e.constructorIndex) {
      default:
        return false;
        e = e.e.0;
        if (e.e.constructorIndex == 1) {
          if (e.e.0 == "vars") {
            return true;
          }
          // isVars@9784
          return isVars(e);
        }
        // isVars@9784
        return isVars(e);
        e = e.e.0;
        // isVars@9784
        return isVars(e);
    }
  }

  dynamic function __constructor__(_: st.Player) {
    this.wrappedObjects = new haxe.ds.ObjectMap@347();
    this.parsedExprs = new haxe.ds.StringMap@137();
    this.player = player;
    this.interp = new hscript.Interp@1173();
    // setContext@9783
    this.setContext(new logic.script.PlayerApi@32192(this));
  }
}

class logic.script.$MissionContext extends hl.Class {

  dynamic function __constructor__() {
    this.stepIndex = -1;
    this.eventFuns = new haxe.ds.EnumValueMap@2251();
    // __constructor__@9785
    __constructor__(this, null);
    this.api = new logic.script.MissionApi@32205(this);
    // setContext@9783
    this.setContext(this.api);
    // set@533
    this.interp.variables.set("SpecialAction", logic.$SpecialAction);
  }
}

class logic.script.MissionContext extends logic.script.Context {
  var api: logic.script.MissionApi;
  var mission: st.dat.MissionInfo;
  var events: Int;
  var eventFuns: haxe.ds.EnumValueMap;
  var gatherRes: <none>;
  var stepIndex: Int;

  static function __constructor__(_: logic.script.MissionContext) {
    this.stepIndex = -1;
    this.eventFuns = new haxe.ds.EnumValueMap@2251();
    // __constructor__@9785
    __constructor__(this, null);
    this.api = new logic.script.MissionApi@32205(this);
    // setContext@9783
    this.setContext(this.api);
    // set@533
    this.interp.variables.set("SpecialAction", logic.$SpecialAction);
  }

  function setMission(p: st.dat.MissionInfo, _: st.Player) {
    var first = if (this.mission == null) {
      true;
    } else {
      false;
    };
    this.mission = m;
    this.player = p;
    // sync@9778
    this.sync();
    this.api.m = m;
    // wrap@9777
    // set@533
    this.interp.variables.set("mission", this.wrap(logic.script.$MissionInfoApi, m));
    if (m.vars == null) {
      // get_inf@12920
      if (m.get_inf().values.vars != null) {
        // get_inf@12920
        // copy@28002
        m.vars = copy(m.get_inf().values.vars);
      }
    }
    if (m.vars != null) {
      // set@533
      this.interp.variables.set("vars", m.vars);
    }
    if (first) {
      // init@37458
      this.init();
    }
  }

  function init() {
    // get@1970
    // parseString@9780
    var expr = this.parseString(get(this.mission.guid).script);
    // execute@9975
    // allEnums@16382
    while (allEnums(logic.script.$MissionEventId).length > 0) {
      if (allEnums(logic.script.$MissionEventId).length <= 0) {
        var e = null;
      }
      e = allEnums(logic.script.$MissionEventId).array[0];
      0++;
      // enumConstructor@16378
      // __add__@21
      // get@532
      var v = this.interp.variables.get("on" + enumConstructor(e));
      if (v != null) {
        this.events = this.events || 1 << e.constructorIndex;
        // set@13569
        this.eventFuns.set(e, v);
      }
    }
  }

  function hasEvent(_: other): Bool {
    if (this.events && 1 << kind.constructorIndex != 0) {
    }
    return false;
  }

  function dispatchEvent(args: other, _: hl.types.ArrayDyn): Dynamic {
    if (this.events && 1 << kind.constructorIndex == 0) {
      return null;
    }
    // get@13570
    // callMethod@16370
    return callMethod(null, this.eventFuns.get(kind), args);
  }
}

static function <none>(): haxe.ds.StringMap {
  var k = "Icon";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Item";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "ItemType";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "ItemTag";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Dialog";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Resource";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Farm";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Element";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Mission";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Event";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Planet";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Sector";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "System";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Instance";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "SpaceObjet";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Attribute";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Skill";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Sound";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Intercom";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  k = "Permit";
  // set@533
  new haxe.ds.StringMap@137().set(k, true);
  return new haxe.ds.StringMap@137();
}

