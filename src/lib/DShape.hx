// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$DShape extends hl.Class {

  dynamic function draw(shape: other, options: lib.debug.DOptions) {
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

  dynamic function setEnabled(enabled: Bool) {
    if ($Game._inst != null) {
      if ($Game._inst.debugShapeManager != null) {
        // setEnabled@12649
        $Game._inst.debugShapeManager.setEnabled(group, enabled);
      }
    }
  }

  dynamic function drawSTID(id: <none>, shape: other, options: lib.debug.DOptions) {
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

  dynamic function isEnabled(): Bool {
    if ($Game._inst != null) {
      if ($Game._inst.debugShapeManager != null) {
        // isEnabled@12648
        return $Game._inst.debugShapeManager.isEnabled(group);
      }
      return null;
    }
    return false;
  }

  dynamic function drawST(shape: other, options: lib.debug.DOptions) {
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

  dynamic function removeShapeId(options: lib.debug.DOptions) {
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

  dynamic function getDefaultOptions(): lib.debug.DOptions {
    return Default();
  }

  dynamic function savePrefs() {
    if ($Game._inst != null) {
      if ($Game._inst.debugShapeManager != null) {
        // savePrefs@12644
        $Game._inst.debugShapeManager.savePrefs();
      }
    }
  }
}

