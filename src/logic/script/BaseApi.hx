// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.script.BaseApi {
  var ctx: logic.script.Context;

  static function __constructor__(ctx: logic.script.BaseApi, _: logic.script.Context) {
    this.ctx = ctx;
  }

  function wrap(v: hl.Class, _: Dynamic): logic.script.BaseApi {
    // wrap@9777
    return this.ctx.wrap(cl, v);
  }

  function get_mode(): other {
    // get_value@15807
    return get_value(st.$State.CURRENT_MODE);
  }

  function get_player(): st.Player {
    return this.ctx.player;
  }

  function getState(): st.GameState {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        var s = get_value(st.$State.CURRENT_MODE).0;
        return s.state;
        var game = get_value(st.$State.CURRENT_MODE).0;
        return game.state;
    }
    return null;
  }
}

class logic.script.$BaseApi extends hl.Class {

  dynamic function __constructor__(_: logic.script.Context) {
    this.ctx = ctx;
  }
}

