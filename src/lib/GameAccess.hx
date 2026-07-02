// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.GameAccess {

  function get_game(): Game {
    return $Game._inst;
  }

  function get_s3d(): h3d.scene.Scene {
    return $Game._inst.s3d;
  }

  function get_me(): st.Player {
    return $Game._inst.me;
  }

  function get_cache(): h3d.prim.ModelCache {
    return $Game._inst.cache;
  }
}

