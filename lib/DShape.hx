// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.DShape {

  static function draw(id: <none>, shape: other, options: lib.debug.DOptions) {
    if (options == null) {
      options = Default();
    }
    if ($Game._inst != null) {
      if ($Game._inst.debugShapeManager != null) {
        // draw@12647
        $Game._inst.debugShapeManager.draw(id, shape, options);
      }
    }
  }

  static function setEnabled(group: Int, enabled: Bool) {
    if ($Game._inst != null) {
      if ($Game._inst.debugShapeManager != null) {
        // setEnabled@12649
        $Game._inst.debugShapeManager.setEnabled(group, enabled);
      }
    }
  }

  static function drawSTID(st: st.State, id: <none>, shape: other, options: lib.debug.DOptions) {
    if (options == null) {
      options = Default();
    }
    if ($Game._inst != null) {
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      var uid = "" + id + "_" + string(st.__uid);
      if ($Game._inst.debugShapeManager != null) {
        // draw@12647
        $Game._inst.debugShapeManager.draw(uid, shape, options);
      }
    }
  }

  static function isEnabled(group: Int): Bool {
    if ($Game._inst != null) {
      if ($Game._inst.debugShapeManager != null) {
        // isEnabled@12648
        return $Game._inst.debugShapeManager.isEnabled(group);
      }
      return null;
    }
    return false;
  }

  static function drawST(st: st.State, shape: other, options: lib.debug.DOptions) {
    if (options == null) {
      options = Default();
    }
    if ($Game._inst != null) {
      // string@388
      // __add__@21
      var uid = "" + string(st.__uid);
      if ($Game._inst.debugShapeManager != null) {
        // draw@12647
        $Game._inst.debugShapeManager.draw(uid, shape, options);
      }
    }
  }

  static function removeShapeId(id: <none>, options: lib.debug.DOptions) {
    if (options == null) {
      options = Default();
    }
    if ($Game._inst != null) {
      if ($Game._inst.debugShapeManager != null) {
        // removeShapeId@12646
        $Game._inst.debugShapeManager.removeShapeId(id, options);
      }
    }
  }

  static function getDefaultOptions(): lib.debug.DOptions {
    return Default();
  }

  static function savePrefs() {
    if ($Game._inst != null) {
      if ($Game._inst.debugShapeManager != null) {
        // savePrefs@12644
        $Game._inst.debugShapeManager.savePrefs();
      }
    }
  }
}

