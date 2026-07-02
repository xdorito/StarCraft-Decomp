// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.$DeathInput extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = false;
    this.skillsVisibility = [unknown enum variant];
    // play@10120
    $Game._inst.me.persona.play("Death", null);
    // loadCache@11798
    // fromObject3D@14418
    // findFirstLocal3d@4781
    this.fx = get_loader().loadCache("assets/fx/Feedback/Screen/PersonaDeathEffect.fx", hrt.prefab.$Resource).reloadedVersion().<field23>(fromObject3D($Game._inst.s3d)).findFirstLocal3d(null);
    var camInfo = new ui.input.CameraInfo@2260();
    // loadFromCamera@13354
    camInfo.loadFromCamera($Game._inst.s3d.camera, true);
    // toMatrix@4363
    var basis = camInfo.rotation.toMatrix(null);
    // math_sqrt@15808
    new h3d.VectorImpl@664(basis._11, basis._12, basis._13).x = new h3d.VectorImpl@664(basis._11, basis._12, basis._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._11, basis._12, basis._13).y = new h3d.VectorImpl@664(basis._11, basis._12, basis._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._11, basis._12, basis._13).z = new h3d.VectorImpl@664(basis._11, basis._12, basis._13).z * 1 / math_sqrt(0);
    // rotateAxis@4160
    basis.rotateAxis(new h3d.VectorImpl@664(basis._11, basis._12, basis._13), -0.9424777960769379);
    // math_sqrt@15808
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).x = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).y = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).z = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).z * 1 / math_sqrt(0);
    // rotateAxis@4160
    basis.rotateAxis(new h3d.VectorImpl@664(basis._21, basis._22, basis._23), -1.2566370614359172);
    // initRotateMatrix@4349
    camInfo.rotation.initRotateMatrix(basis);
    camInfo.position.z = camInfo.position.z - 1.2;
    this.cameraFollowMode = Fixed(camInfo, false, $Const.FixedCameraTransitionLag_Death);
    while ($Game._inst.ui.windows.length > 0) {
      if ($Game._inst.ui.windows.length <= 0) {
        var w = null;
      }
      w = $Game._inst.ui.windows.array[0];
      0++;
    }
  }
}

class ui.input.DeathInput extends ui.input.Input {
  var fx: h3d.scene.Object;

  static function __constructor__(_: ui.input.DeathInput) {
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = false;
    this.skillsVisibility = [unknown enum variant];
    // play@10120
    $Game._inst.me.persona.play("Death", null);
    // loadCache@11798
    // fromObject3D@14418
    // findFirstLocal3d@4781
    this.fx = get_loader().loadCache("assets/fx/Feedback/Screen/PersonaDeathEffect.fx", hrt.prefab.$Resource).reloadedVersion().<field23>(fromObject3D($Game._inst.s3d)).findFirstLocal3d(null);
    var camInfo = new ui.input.CameraInfo@2260();
    // loadFromCamera@13354
    camInfo.loadFromCamera($Game._inst.s3d.camera, true);
    // toMatrix@4363
    var basis = camInfo.rotation.toMatrix(null);
    // math_sqrt@15808
    new h3d.VectorImpl@664(basis._11, basis._12, basis._13).x = new h3d.VectorImpl@664(basis._11, basis._12, basis._13).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._11, basis._12, basis._13).y = new h3d.VectorImpl@664(basis._11, basis._12, basis._13).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._11, basis._12, basis._13).z = new h3d.VectorImpl@664(basis._11, basis._12, basis._13).z * 1 / math_sqrt(0);
    // rotateAxis@4160
    basis.rotateAxis(new h3d.VectorImpl@664(basis._11, basis._12, basis._13), -0.9424777960769379);
    // math_sqrt@15808
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).x = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).x * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).y = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).y * 1 / math_sqrt(0);
    new h3d.VectorImpl@664(basis._21, basis._22, basis._23).z = new h3d.VectorImpl@664(basis._21, basis._22, basis._23).z * 1 / math_sqrt(0);
    // rotateAxis@4160
    basis.rotateAxis(new h3d.VectorImpl@664(basis._21, basis._22, basis._23), -1.2566370614359172);
    // initRotateMatrix@4349
    camInfo.rotation.initRotateMatrix(basis);
    camInfo.position.z = camInfo.position.z - 1.2;
    this.cameraFollowMode = Fixed(camInfo, false, $Const.FixedCameraTransitionLag_Death);
    while ($Game._inst.ui.windows.length > 0) {
      if ($Game._inst.ui.windows.length <= 0) {
        var w = null;
      }
      w = $Game._inst.ui.windows.array[0];
      0++;
    }
  }

  function tryCancel(): Bool {
    return false;
  }

  function isOverEnabled(_: ent.Entity): Bool {
    return false;
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if (null == null) {
    } else {
      // closure : <none>@26306
    }
    // getWindow@13701
    var resp = $Game._inst.ui.getWindow(ui.win.$RespawnSelector, null.<none>);
    if (null == null) {
    } else {
      // closure : <none>@42409
    }
    // getWindow@13701
    var timer = $Game._inst.ui.getWindow(ui.win.$RespawnTimer, null.<none>);
    // isDead@6975
    if (!$Game._inst.me.isDead()) {
      // cancel@13499
      this.cancel();
      if (resp != null) {
        if (resp != null) {
          if (resp.parent != null) {
            resp.parent.visible(resp);
          }
        }
      }
      if (timer != null) {
        if (timer != null) {
          if (timer.parent != null) {
            timer.parent.visible(timer);
          }
        }
      }
      return;
    }
    if (resp == null) {
      if (timer == null) {
      }
    }
  }

  function doRemove() {
    // doRemove@13501
    this.doRemove();
    if (this.fx != null) {
      if (this.fx != null) {
        if (this.fx.parent != null) {
          // removeChild@3915
          this.fx.parent.removeChild(this.fx);
        }
      }
    }
    this.fx = null;
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

