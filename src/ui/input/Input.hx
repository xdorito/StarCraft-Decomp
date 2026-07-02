// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.Input {
  var overTargetRule: other;
  var autoStop: Bool;
  var allowControl: Bool;
  var allowRotate: Bool;
  var alwaysActive: Bool;
  var skillsVisibility: other;
  var cameraMode: other;
  var cameraFollowMode: other;
  var interactionDistance: Float;
  var cancelOnMove: Bool;
  var cursor: other;
  var active: Bool;
  var repeatable: Bool;
  var uiElements: hl.types.ArrayObj;
  var uiComponents: hl.types.ArrayObj;
  var targetLocked: Bool;

  dynamic function onRemoved() {}

  static function __constructor__(_: ui.input.Input) {
    if (this.onRemoved == null) {
      // closure : onRemoved@13497
      this.onRemoved = this.onRemoved;
    }
    this.targetLocked = false;
    // alloc_array@333
    // <none>@334
    this.uiComponents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.uiElements = <none>(alloc_array([missing expr], 0));
    this.repeatable = false;
    this.active = false;
    this.cursor = [unknown enum variant];
    this.cancelOnMove = true;
    this.cameraFollowMode = [unknown enum variant];
    this.cameraMode = [unknown enum variant];
    this.skillsVisibility = [unknown enum variant];
    this.alwaysActive = false;
    this.allowRotate = false;
    this.allowControl = false;
    this.autoStop = true;
    this.overTargetRule = [unknown enum variant];
    this.init();
  }

  function get_game(): Game {
    return $Game._inst;
  }

  function onCdbReload() {}

  function set_targetLocked(_: Bool): Bool {
    if (v == this.targetLocked) {
      return v;
    }
    this.targetLocked = v;
    return v;
  }

  function init() {
    // removeHuds@13495
    this.removeHuds();
  }

  function addUI(_: h2d.Object) {
    // addChild@3103
    $Game._inst.ui.root.addChild(elt);
    // push@64
  }

  function addHud(elt: h3d.scene.Object, _: h2d.Object) {
    var hud = new ui.comp.Hud@925(target, $Game._inst.ui);
    // addChild@3103
    hud.addChild(elt);
    // push@64
    if (elt.dom != null) {
      // addObject@12397
      $Game._inst.ui.style.addObject(elt);
      // push@64
    }
  }

  function tryActivate() {
    if (this.active) {
      // thrown@23
      throw thrown("assert")
    }
    if (this.activate()) {
      this.active = true;
      this.onActivate(true);
    }
  }

  function onActivate(_: Bool) {}

  function isOverEnabled(_: ent.Entity): Bool {
    return true;
  }

  function allowInteract(_: ent.Entity): Bool {
    // check@14
    var spaceObject = if (ent.$SpaceObject.check(e)) {
      e;
    } else {
      null;
    };
    if (spaceObject != null) {
      return spaceObject.<field89>($Game._inst.me);
    }
    return true;
  }

  function setTarget(_: ent.Entity): Bool {
    return false;
  }

  function activate(): Bool {
    return true;
  }

  function deactivate() {
    this.active = false;
    this.onActivate(false);
  }

  function removeHuds() {
    while (this.uiElements.length > 0) {
      if (this.uiElements.length <= 0) {
        var u = null;
      }
      u = this.uiElements.array[0];
      0++;
      if (u != null) {
        if (u.parent != null) {
          u.parent.visible(u);
        }
      }
    }
    while (this.uiComponents.length > 0) {
      if (this.uiComponents.length <= 0) {
        u = null;
      }
      u = this.uiComponents.array[0];
      0++;
      // removeObject@12398
      $Game._inst.ui.style.removeObject(u);
    }
    // alloc_array@333
    // <none>@334
    this.uiElements = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.uiComponents = <none>(alloc_array([missing expr], 0));
  }

  function remove() {
    // removeHuds@13495
    this.removeHuds();
    this.doRemove();
    this.onRemoved();
  }

  function clearTarget() {
    if ($Game._inst.ctrl.currentInput == this) {
      if ($Game._inst.ctrl.currentOverEntity != null) {
        // set_currentOverEntity@13187
      }
    }
  }

  function cancel() {
    if ($Game._inst.ctrl.currentInput == this) {
      $Game._inst.ctrl.debugBox(null);
    }
  }

  function tryCancel(): Bool {
    return true;
  }

  function doRemove() {}

  function actionDefault() {}

  function updateKeys(_: Float) {}

  function update(_: Float) {}
}

class ui.input.$CameraFollowMode extends hl.Enum {
  var FPS: other;
  var TPS: other;

  dynamic function Longitudinal(_: Float, _: Float, _: other): other {
    return Longitudinal(reg0, reg1, reg2, reg3);
  }

  dynamic function Fixed(_: Bool, _: other): other {
    return Fixed(reg0, reg1, reg2);
  }
}

class ui.input.$Input extends hl.Class {

  dynamic function __constructor__() {
    if (this.onRemoved == null) {
      // closure : onRemoved@13497
      this.onRemoved = this.onRemoved;
    }
    this.targetLocked = false;
    // alloc_array@333
    // <none>@334
    this.uiComponents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.uiElements = <none>(alloc_array([missing expr], 0));
    this.repeatable = false;
    this.active = false;
    this.cursor = [unknown enum variant];
    this.cancelOnMove = true;
    this.cameraFollowMode = [unknown enum variant];
    this.cameraMode = [unknown enum variant];
    this.skillsVisibility = [unknown enum variant];
    this.alwaysActive = false;
    this.allowRotate = false;
    this.allowControl = false;
    this.autoStop = true;
    this.overTargetRule = [unknown enum variant];
    this.init();
  }
}

