// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$App extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = h3d.$Engine.CURRENT;
    // <none>@334
    var engine = <none>(alloc_array([missing expr], 1));
    if (engine.length <= 0) {
    }
    if (engine.array[0] != null) {
      if (engine.length <= 0) {
      }
      this.engine = engine.array[0];
      if (engine.length <= 0) {
      }
      // closure : setup@2519
      engine.array[0].onReady = this.setup;
      // closure : setup@2519
      // delay@2867
    } else {
      // closure capture
      <construct0>().0 = engine;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@4900
      // start@4899
      start((_: other) -> {
        if (reg0.0.length <= 0) {
          // __expand@84
          reg0.0.__expand(0);
        }
        reg0.0.array[0] = new h3d.Engine@308();
        reg0.1.engine = new h3d.Engine@308();
        if (reg0.0.length <= 0) {
        }
        // closure : setup@2519
        reg0.0.array[0].onReady = reg0.1.setup;
        if (reg0.0.length <= 0) {
        }
        // init@2527
        reg0.0.array[0].init();
      });
    }
  }

  dynamic function staticHandler() {}
}

class hxd.App {
  var engine: h3d.Engine;
  var s3d: h3d.scene.Scene;
  var s2d: h2d.Scene;
  var sevents: hxd.SceneEvents;
  var isDisposed: Bool;
  var : other;

  static function __constructor__(_: hxd.App) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = h3d.$Engine.CURRENT;
    // <none>@334
    var engine = <none>(alloc_array([missing expr], 1));
    if (engine.length <= 0) {
    }
    if (engine.array[0] != null) {
      if (engine.length <= 0) {
      }
      this.engine = engine.array[0];
      if (engine.length <= 0) {
      }
      // closure : setup@2519
      engine.array[0].onReady = this.setup;
      // closure : setup@2519
      // delay@2867
    } else {
      // closure capture
      <construct0>().0 = engine;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@4900
      // start@4899
      start((_: other) -> {
        if (reg0.0.length <= 0) {
          // __expand@84
          reg0.0.__expand(0);
        }
        reg0.0.array[0] = new h3d.Engine@308();
        reg0.1.engine = new h3d.Engine@308();
        if (reg0.0.length <= 0) {
        }
        // closure : setup@2519
        reg0.0.array[0].onReady = reg0.1.setup;
        if (reg0.0.length <= 0) {
        }
        // init@2527
        reg0.0.array[0].init();
      });
    }
  }

  static function staticHandler() {}

  function onResize() {}

  function setScene(disposePrevious: other, _: other) {
    disposePrevious = if (disposePrevious == null) {
      true;
    } else {
      disposePrevious;
    };
    // check@14
    var new2D = if (h2d.$Scene.check(scene)) {
      scene;
    } else {
      null;
    };
    // check@14
    var new3D = if (h3d.scene.$Scene.check(scene)) {
      scene;
    } else {
      null;
    };
    if (new2D != null) {
      if (this.s2d == null) {
      } else {
        if (this.s2d. == null) {
          this.s2d. = this.s2d;
        }
      }
      // removeScene@3063
      this.sevents.removeScene(this.s2d);
      // addScene@3062
      this.sevents.addScene(scene, 0);
    } else {
      if (new3D != null) {
        if (this.s3d == null) {
        } else {
          if (this.s3d. == null) {
            this.s3d. = this.s3d;
          }
        }
        // removeScene@3063
        this.sevents.removeScene(this.s3d);
        // addScene@3062
        this.sevents.addScene(scene, null);
      }
    }
    if (disposePrevious) {
      if (new2D != null) {
        // dispose@3194
        this.s2d.dispose();
      } else {
        if (new3D != null) {
          // dispose@3973
          this.s3d.dispose();
        } else {
          // thrown@23
          throw thrown("Can't dispose previous scene")
        }
      }
    }
    if (new2D != null) {
      this.s2d = new2D;
    }
    if (new3D != null) {
      this.s3d = new3D;
    }
  }

  function setCurrent() {
    this.engine = h3d.$Engine.CURRENT;
    this.isDisposed = false;
    // closure : staticHandler@2509
    this.engine.onReady = () -> {
    };
    this.engine.onContextLost = () -> {
    };
    // closure : <none>@4901
    this.engine.onResized = this.<none>;
    // closure : mainLoop@2523
    // setLoop@4902
    setLoop(this.mainLoop);
  }

  function onContextLost() {
    if (this.s3d != null) {
      // onContextLost@3979
      this.s3d.onContextLost();
    }
  }

  function setScene2D(disposePrevious: h2d.Scene, _: other) {
    disposePrevious = if (disposePrevious == null) {
      true;
    } else {
      disposePrevious;
    };
    if (this.s2d == null) {
    } else {
      if (this.s2d. == null) {
        this.s2d. = this.s2d;
      }
    }
    // removeScene@3063
    this.sevents.removeScene(this.s2d);
    if (s2d == null) {
    } else {
      if (s2d. == null) {
        s2d. = s2d;
      }
    }
    // addScene@3062
    this.sevents.addScene(s2d, 0);
    if (disposePrevious) {
      // dispose@3194
      this.s2d.dispose();
    }
    this.s2d = s2d;
    // closure : mark@2518
    s2d.mark = this.mark;
  }

  function setScene3D(disposePrevious: h3d.scene.Scene, _: other) {
    disposePrevious = if (disposePrevious == null) {
      true;
    } else {
      disposePrevious;
    };
    if (this.s3d == null) {
    } else {
      if (this.s3d. == null) {
        this.s3d. = this.s3d;
      }
    }
    // removeScene@3063
    this.sevents.removeScene(this.s3d);
    if (s3d == null) {
    } else {
      if (s3d. == null) {
        s3d. = s3d;
      }
    }
    // addScene@3062
    this.sevents.addScene(s3d, null);
    if (disposePrevious) {
      // dispose@3973
      this.s3d.dispose();
    }
    this.s3d = s3d;
  }

  function render(_: h3d.Engine) {
    // render@3980
    this.s3d.render(e);
    // render@3198
    this.s2d.render(e);
  }

  function mark(_: <none>) {
    this.s3d.mark(name);
  }

  function setup() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var initDone = <none>(alloc_array([missing expr], 1));
    // closure : staticHandler@2509
    this.engine.onReady = () -> {
    };
    this.engine.onContextLost = () -> {
    };
    // closure capture
    <construct0>().0 = initDone;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@4903
    this.engine.onResized = (_: other) -> {
      if (reg0.1.s2d == null) {
        return;
      }
      // checkResize@3174
      reg0.1.s2d.checkResize();
      if (reg0.0.length <= 0) {
      }
      if (reg0.0.array[0]) {
        reg0.1.engine();
      }
    };
    this.s3d = new h3d.scene.Scene@899(null, null);
    this.s2d = new h2d.Scene@1077();
    // closure : mark@2518
    this.s2d.mark = this.mark;
    this.sevents = new hxd.SceneEvents@910(null);
    if (this.s2d == null) {
    } else {
      if (this.s2d. == null) {
        this.s2d. = this.s2d;
      }
    }
    // addScene@3062
    this.sevents.addScene(this.s2d, null);
    if (this.s3d == null) {
    } else {
      if (this.s3d. == null) {
        this.s3d. = this.s3d;
      }
    }
    // addScene@3062
    this.sevents.addScene(this.s3d, null);
    // closure capture
    <construct0>().0 = initDone;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@4904
    // loadAssets@2521
    this.loadAssets((_: other) -> {
      if (reg0.0.length <= 0) {
        // __expand@84
        reg0.0.__expand(0);
      }
      reg0.0.array[0] = true;
      reg0.1.isDisposed();
      skip();
      // mainLoop@2523
      reg0.1.mainLoop();
      // closure : mainLoop@2523
      // setLoop@4902
      setLoop(reg0.1.mainLoop);
      reg0.1.engine.driver.<field31>();
      initialize();
    });
  }

  function dispose() {
    // closure : staticHandler@2509
    this.engine.onResized = () -> {
    };
    // closure : staticHandler@2509
    this.engine.onContextLost = () -> {
    };
    this.isDisposed = true;
    if (this.s2d != null) {
      // dispose@3194
      this.s2d.dispose();
    }
    if (this.s3d != null) {
      // dispose@3973
      this.s3d.dispose();
    }
    if (this.sevents != null) {
      // dispose@3064
      this.sevents.dispose();
    }
  }

  function loadAssets(_: Function) {
    onLoaded();
  }

  function init() {}

  function mainLoop() {
    update();
    // checkEvents@3069
    this.sevents.checkEvents();
    if (this.isDisposed) {
      return;
    }
    this.update(hxd.$Timer.dt);
    if (this.isDisposed) {
      return;
    }
    var dt = hxd.$Timer.dt;
    if (this.s2d != null) {
      // setElapsedTime@3195
      this.s2d.setElapsedTime(dt);
    }
    if (this.s3d != null) {
      // setElapsedTime@3976
      this.s3d.setElapsedTime(dt);
    }
    if (this. == null) {
      this. = this;
    }
    // render@2562
  }

  function update(_: Float) {}
}

static function <none>(_: other) {
  if (reg0.0.length <= 0) {
    // __expand@84
    reg0.0.__expand(0);
  }
  reg0.0.array[0] = new h3d.Engine@308();
  reg0.1.engine = new h3d.Engine@308();
  if (reg0.0.length <= 0) {
  }
  // closure : setup@2519
  reg0.0.array[0].onReady = reg0.1.setup;
  if (reg0.0.length <= 0) {
  }
  // init@2527
  reg0.0.array[0].init();
}

static function <none>(_: hxd.App) {
  if (reg0.s2d == null) {
    return;
  }
  // checkResize@3174
  reg0.s2d.checkResize();
  reg0.engine();
}

static function <none>(_: other) {
  if (reg0.1.s2d == null) {
    return;
  }
  // checkResize@3174
  reg0.1.s2d.checkResize();
  if (reg0.0.length <= 0) {
  }
  if (reg0.0.array[0]) {
    reg0.1.engine();
  }
}

static function <none>(_: other) {
  if (reg0.0.length <= 0) {
    // __expand@84
    reg0.0.__expand(0);
  }
  reg0.0.array[0] = true;
  reg0.1.isDisposed();
  skip();
  // mainLoop@2523
  reg0.1.mainLoop();
  // closure : mainLoop@2523
  // setLoop@4902
  setLoop(reg0.1.mainLoop);
  reg0.1.engine.driver.<field31>();
  initialize();
}

