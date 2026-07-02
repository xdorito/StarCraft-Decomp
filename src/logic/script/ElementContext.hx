// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.script.ElementContext extends logic.script.Context {
  var element: ent.Element;
  var api: logic.script.ElementApi;

  static function __constructor__(player: logic.script.ElementContext, element: st.Player, _: ent.Element) {
    // __constructor__@9785
    __constructor__(this, player);
    this.element = element;
    this.api = new logic.script.ElementApi@1180(this, element);
    // setContext@9783
    this.setContext(this.api);
    // syncVars@9786
    this.syncVars();
    // init@9787
    this.init();
  }

  function syncVars() {
    var vars = this.element.persistVars;
    if (vars != null) {
      // set@533
      this.interp.variables.set("vars", vars);
    }
  }

  function init() {
    // parseString@9780
    var expr = this.parseString(this.element.inf.script);
    // execute@9975
  }

  function hasFunction(_: <none>): Bool {
    // get@532
    var ev = this.interp.variables.get(name);
    if (ev != null) {
      if ([missing expr] == 10) {
      }
      return false;
    }
    return false;
  }

  function call(args: <none>, _: hl.types.ArrayDyn): Dynamic {
    // get@532
    var ev = this.interp.variables.get(funName);
    if (ev != null) {
      if ([missing expr] != 10) {
      }
    }
    if (true) {
      return null;
    }
    // callMethod@16370
    return callMethod(null, ev, args);
  }
}

class logic.script.$ElementContext extends hl.Class {

  dynamic function __constructor__(element: st.Player, _: ent.Element) {
    // __constructor__@9785
    __constructor__(this, player);
    this.element = element;
    this.api = new logic.script.ElementApi@1180(this, element);
    // setContext@9783
    this.setContext(this.api);
    // syncVars@9786
    this.syncVars();
    // init@9787
    this.init();
  }
}

