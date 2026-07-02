// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.Npc extends ent.Element {
  var pose: <none>;
  var locomotion: logic.LocomotionController;
  var isRotating: Bool;
  var talkAnim: h3d.anim.BlendSpace2D;
  var metering: fmod.MeteringDsp;
  static var ACTION_BLEND_DURATION: Float;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.Npc) {}

  static function __constructor__(kind: ent.Npc, parent: <none>, _: ent.Building) {
    this.isRotating = false;
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // getClass@15771
    if (getClass(this) == ent.$Npc) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function isSitPose(pose: <none>): Bool {
    // indexOf@5
    if (pose.indexOf("Sit", null) != -1) {
    }
    return false;
  }

  function setObject(prefab: h3d.scene.Object, _: hrt.prefab.Object3D) {
    // setObject@9698
    this.setObject(obj, prefab);
    // check@14
    var npcObj = if (prefab.$NpcObject.check(obj)) {
      obj;
    } else {
      null;
    };
    if (npcObj != null) {
      var npcPrefab = prefab;
      this.pose = npcPrefab.pose;
      if (npcPrefab.locomotion) {
        this.locomotion = new logic.LocomotionController@1152(npcObj);
        if (this.pose != null) {
          // indexOf@5
          if (this.pose.indexOf("Sit", null) != -1) {
            // __add__@21
            new dynobj@10325()["blendDuration"] = ent.$Npc.ACTION_BLEND_DURATION;
            // setAction@10380
            this.locomotion.setAction("Pose" + this.pose, new dynobj@10325());
          } else {
            // __add__@21
            new dynobj@10325()["boneName"] = "B_Chest";
            new dynobj@10325()["blendDuration"] = ent.$Npc.ACTION_BLEND_DURATION;
            // setAction@10380
            this.locomotion.setAction("Pose" + this.pose, new dynobj@10325());
          }
        }
      }
    }
  }

  function makeHud(): h2d.Object {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var icon = <none>(alloc_array([missing expr], 1));
    // closure : <none>@28072
    // iterDialogs@22636
    this.iterDialogs(icon.<none>);
    if (icon.length <= 0) {
    }
    if (icon.array[0] == null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // hasNpcTarget@12885
    }
    if (false) {
      if (icon.length <= 0) {
        // __expand@84
        icon.__expand(0);
      }
      icon.array[0] = "NpcMissionTarget";
    }
    if (icon.length <= 0) {
    }
    if (icon.array[0] != null) {
      if (icon.length <= 0) {
      }
      return new ui.comp.Icon@1164(icon.array[0], null, null);
    }
    if (this.inf.props.npcNameTag != null) {
      var txt = new ui.comp.FmtText@1123(null);
      // set_text@8414
      return txt;
    }
    // makeHud@5398
    return this.makeHud();
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    if (this.hud != null) {
      this.hud.depthMask = true;
    }
  }

  function hasPhysics(): Bool {
    if (this.obj != null) {
      if (this.obj.flags && 2 != 0) {
      }
    }
    if (null != null) {
    }
    if (null) {
    }
    return false;
  }

  function registerPhysics(modeMesh: logic.CollisionManager, _: Bool) {
    var radius = 0.25;
    var height = 1.8;
    var shape = new shiro.physics.collision.shapes.CapsuleShape@5683(radius, height / 2);
    // getRotation@5384
    // toMatrix@4363
    var mat = this.getRotation().toMatrix(null);
    mat._41 = this.x;
    mat._42 = this.y;
    mat._43 = this.z;
    // translate@4157
    mat.translate(0, 0, height / 2);
    // appendShape@5350
  }

  function enableCollide(_: Bool) {
    // enableCollide@9696
    this.enableCollide(b);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    get_value(st.$State.CURRENT_MODE).0.physics.dirty = true;
  }

  function getInteraction(): other {
    // getInteraction@9685
    var act = this.getInteraction();
    if (act != null) {
      if (act.action == null) {
        act.action = "ActTalk";
      }
      if (this.inf.props.actionMaxDistance != null) {
      }
      act.maxDistance = $Const.PersonaNpcTalkDistance;
      if (act.action == "ActTalk") {
        if (act.details == null) {
          act.details = this.inf.props.name;
        }
      }
    }
    return act;
  }

  function getInteractiveCollider(): h3d.col.Collider {
    var r = 0.3;
    return new h3d.col.Capsule@5682(new h3d.VectorImpl@664(0, 0, r / 2), new h3d.VectorImpl@664(0, 0, 1.8 - r / 2), r);
  }

  function onDialogStart(_: ui.win.Dialog) {
    // onDialogStart@9710
    this.onDialogStart(dlg);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // hasCustomCamera@13209
    if (!get_value(st.$State.CURRENT_MODE).0.ctrl.hasCustomCamera()) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // createCamInfo@22637
      // setCustomCamera@13208
      get_value(st.$State.CURRENT_MODE).0.ctrl.setCustomCamera(this.createCamInfo(), null);
    }
    // talk@22640
    this.talk();
  }

  function onDialogEnd(_: ui.win.Dialog) {
    // onDialogEnd@9711
    this.onDialogEnd(dlg);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // resetCustomCamera@13210
    get_value(st.$State.CURRENT_MODE).0.ctrl.resetCustomCamera();
    // endTalk@22641
    this.endTalk();
  }

  function triggerSync() {
    // triggerSync@9714
    this.triggerSync();
    // initHud@22625
    this.initHud(null);
  }

  function update(_: Float) {
    // update@9709
    this.update(dt);
    // updateOrient@22642
    this.updateOrient(dt);
    if (this.talkAnim != null) {
      var talking = if (this.metering != null) {
        // getOutputVolume@16631
        var volume = this.metering.getOutputVolume();
        volume;
      } else {
        -1;
      };
      // set_x@10391
    }
  }

  function resolveAnim(_: <none>): hxd.res.Any {
    if (a == null) {
    }
    // __add__@21
    // __add__@21
    // load@14468
    return load("assets/Characters/Anims/Anim_" + a + ".fbx");
  }

  function iterDialogs(_: Function) {
    if (this.inf.dialog.length == 0) {
      return;
    }
    // hasFunction@9788
    var hasChoices = this.script.hasFunction("onChoices");
    var ctx = if (hasChoices) {
      new ui.win.DialogContext@1013();
    } else {
      null;
    };
    var visited = new haxe.ds.StringMap@137();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var checkRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = callb;
    // closure capture
    <construct0>().1 = hasChoices;
    // closure capture
    <construct0>().2 = ctx;
    // closure capture
    <construct0>().3 = visited;
    // closure capture
    <construct0>().4 = checkRec;
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@28083
    if (checkRec.length <= 0) {
      // __expand@84
      checkRec.__expand(0);
    }
    checkRec.array[0] = (dlg: other, _: other) -> {
      if (reg1 != null) {
        // exists@534
      }
      if (dlg.3.exists(reg1.id)) {
        return;
      }
      // set@533
      dlg.3.set(reg1.id, true);
      if (dlg.1) {
        dlg.2.current = reg1.id;
        // set@533
        dlg.5.script.interp.variables.set("currentDialog", reg1.id);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // call@9789
        if (dlg.2.current != reg1.id) {
          if (dlg.4.length <= 0) {
          }
          // getDialog@9687
          dlg.4.array[0](dlg.5.getDialog(dlg.2.current, true));
          return;
        }
      }
      while (reg1.choices.length > 0) {
        reg19++;
        if (reg1.choices.length <= 0) {
          var c = null;
        }
        c = reg1.choices.array[0];
        if (dlg.1) {
          // get@532
          if (dlg.2.choicesEnabled.get(c.target) != null) {
          }
        }
        if (dlg.2.choicesEnabled.get(c.target) != false) {
          // get@532
          if (dlg.2.choicesVisibility.get(c.target) != null) {
          }
          if (dlg.2.choicesVisibility.get(c.target) != false) {
            if (dlg.0(c)) {
              if (dlg.4.length <= 0) {
              }
              // getDialog@9687
              dlg.4.array[0](dlg.5.getDialog(c.target, true));
            }
          }
        }
      }
    };
    var prev = this.parentState.elementsLocalContext.dialog;
    this.parentState.elementsLocalContext.dialog = ctx;
    var start = if (this.inf.dialog.length <= 0) {
      null;
    } else {
      this.inf.dialog.array[0];
    };
    if (checkRec.length <= 0) {
    }
    checkRec.array[0](start);
    this.parentState.elementsLocalContext.dialog = prev;
  }

  function createCamInfo(): ui.input.CameraInfo {
    // getAbsPos@3919
    // clone@4182
    var absPos = this.obj.getAbsPos().clone();
    var up = new h3d.VectorImpl@664(absPos._31, absPos._32, absPos._33);
    // math_sqrt@15808
    up.x = up.x * 1 / math_sqrt(0);
    up.y = up.y * 1 / math_sqrt(0);
    up.z = up.z * 1 / math_sqrt(0);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var dir = new h3d.VectorImpl@664(get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.x - absPos._41, get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.y - absPos._42, get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.z - absPos._43);
    dir.z = 0;
    // lookAtX@28084
    var m = lookAtX(dir, up, null);
    m._41 = absPos._41;
    m._42 = absPos._42;
    m._43 = absPos._43;
    var front = new h3d.VectorImpl@664(m._11, m._12, m._13);
    // math_sqrt@15808
    front.x = front.x * 1 / math_sqrt(0);
    front.y = front.y * 1 / math_sqrt(0);
    front.z = front.z * 1 / math_sqrt(0);
    var right.x = m._21;
    var right.y = m._22;
    var right.z = m._23;
    // math_sqrt@15808
    right.x = right.x * 1 / math_sqrt(0);
    right.y = right.y * 1 / math_sqrt(0);
    right.z = right.z * 1 / math_sqrt(0);
    // getBounds@3903
    var offset.x = front.x * $Const.NpcDialogCameraOffsetX + right.x * $Const.NpcDialogCameraOffsetY + up.x * this.obj.getBounds(null, null).zMax - this.obj.getBounds(null, null).zMin + $Const.NpcDialogCameraOffsetZ;
    var offset.y = front.y * $Const.NpcDialogCameraOffsetX + right.y * $Const.NpcDialogCameraOffsetY + up.y * this.obj.getBounds(null, null).zMax - this.obj.getBounds(null, null).zMin + $Const.NpcDialogCameraOffsetZ;
    var offset.z = front.z * $Const.NpcDialogCameraOffsetX + right.z * $Const.NpcDialogCameraOffsetY + up.z * this.obj.getBounds(null, null).zMax - this.obj.getBounds(null, null).zMin + $Const.NpcDialogCameraOffsetZ;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var pos.x = absPos._41 + offset.x - get_value(st.$State.CURRENT_MODE).0.s3d.x;
    var pos.y = absPos._42 + offset.y - get_value(st.$State.CURRENT_MODE).0.s3d.y;
    var pos.z = absPos._43 + offset.z - get_value(st.$State.CURRENT_MODE).0.s3d.z;
    var rot = new h3d.Quat@656(null, null, null, null);
    rot = new h3d.Quat@656($Const.NpcDialogCameraRoll * 3.141592653589793 / 180, $Const.NpcDialogCameraPitch * 3.141592653589793 / 180, $Const.NpcDialogCameraYaw * 3.141592653589793 / 180);
    var camInfo = new ui.input.CameraInfo@2260();
    camInfo.position.x = pos.x;
    camInfo.position.y = pos.y;
    camInfo.position.z = pos.z;
    // initDirection@4347
    camInfo.rotation.initDirection(front, up);
    // multiply@4352
    camInfo.rotation.multiply(camInfo.rotation, rot);
    camInfo.fov = $Const.NpcDialogCameraFov;
    camInfo.near = $Const.NpcDialogCameraNear;
    camInfo.far = $Const.NpcDialogCameraFar;
    return camInfo;
  }

  function canOrient(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.ctrl.currentOverEntity != this) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // closure : <none>@28085
      if (this.<none> == null) {
      } else {
        // closure : <none>@18950
      }
      // getWindow@13701
      if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Dialog, this.<none>.<none>) != null) {
      }
    }
    if (true) {
      // indexOf@5
    }
    if (this.pose.indexOf("Sit", null) == -1) {
    }
    return false;
  }

  function inDialog(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // closure : <none>@28086
    if (this.<none> == null) {
    } else {
      // closure : <none>@18950
    }
    // getWindow@13701
    if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Dialog, this.<none>.<none>) != null) {
    }
    return false;
  }

  function talk() {
    // check@14
    var npcObj = if (prefab.$NpcObject.check(this.obj)) {
      this.obj;
    } else {
      null;
    };
    if (npcObj != null) {
      npcObj.allowBlink = false;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // loadCache@11798
      // loadAnimation@13677
      var lipSyncAnim = get_value(st.$State.CURRENT_MODE).0.cache.loadAnimation(get_loader().loadCache("assets/Characters/Anims/Anim_Lipsync.fbx", hxd.res.$Model), null, null);
      [missing expr][0] = new h3d.anim.BlendSpace2DPoint@20302(-1, -1, npcObj.exprAnim, false);
      [missing expr][1] = new h3d.anim.BlendSpace2DPoint@20302(-1, 1, npcObj.exprAnim, false);
      [missing expr][2] = new h3d.anim.BlendSpace2DPoint@20302(1, -1, lipSyncAnim, false);
      [missing expr][3] = new h3d.anim.BlendSpace2DPoint@20302(1, 1, lipSyncAnim, false);
      this.talkAnim = npcObj.face.flags([missing expr]);
    }
    if (this.metering != null) {
    }
    this.metering = this.metering;
    if (this.metering != null) {
    }
  }

  function endTalk() {
    // check@14
    var npcObj = if (prefab.$NpcObject.check(this.obj)) {
      this.obj;
    } else {
      null;
    };
    if (npcObj != null) {
      npcObj.allowBlink = true;
    }
    this.talkAnim = null;
    if (this.metering != null) {
      // disable@16629
      this.metering.disable();
    }
    this.metering = null;
  }

  function updateOrient(_: Float) {
    if (this.obj != null) {
      if (this.locomotion != null) {
        // getAbsPos@3919
        // clone@4182
        var absPos = this.obj.getAbsPos().clone();
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.ctrl.currentOverEntity != this) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // closure : <none>@28087
          if (this.<none> == null) {
          } else {
            // closure : <none>@18950
          }
          // getWindow@13701
          if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Dialog, this.<none>.<none>) != null) {
          }
        }
        var absA = if (true) {
          // indexOf@5
          if (this.pose.indexOf("Sit", null) == -1) {
            var pos.x = 0;
            var pos.y = 0;
            var pos.z = 0;
            pos.x = absPos._41;
            pos.y = absPos._42;
            pos.z = absPos._43;
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            } else {
              // thrown@23
              throw thrown("Can't access game on server")
            }
            var cpos = get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos;
            var _this.x = cpos.x - pos.x;
            var _this.y = cpos.y - pos.y;
            var _this.z = cpos.z - pos.z;
            _this.z = 0;
          } else {
            // math_sqrt@15808
          }
          // math_atan2@16707
          var a = math_atan2(absPos._12 * 1 / math_sqrt(0) * _this.z - absPos._13 * 1 / math_sqrt(0) * _this.y * 0 + absPos._13 * 1 / math_sqrt(0) * _this.x - absPos._11 * 1 / math_sqrt(0) * _this.z * 0 + absPos._11 * 1 / math_sqrt(0) * _this.y - absPos._12 * 1 / math_sqrt(0) * _this.x * 1, _this.x * absPos._11 * 1 / math_sqrt(0) + _this.y * absPos._12 * 1 / math_sqrt(0) + _this.z * absPos._13 * 1 / math_sqrt(0));
          -a;
        } else {
          a;
        };
        if (!this.isRotating) {
          this.isRotating = true;
        } else {
          if (this.isRotating) {
            this.isRotating = false;
          }
        }
        var rspeed = if (this.isRotating) {
          absA * $Const.NpcDialogTurnSpeed * dt;
        } else {
          0;
        };
        // rotate@3947
        rotate(this.obj, 0, 0, rspeed, null);
        this.locomotion.rotationSpeed = rspeed;
        this.locomotion.enableHeadLook = true;
        this.locomotion.headLookPoint.x = cpos.x;
        this.locomotion.headLookPoint.y = cpos.y;
        this.locomotion.headLookPoint.z = cpos.z;
      } else {
        this.locomotion.rotationSpeed = 0;
        this.locomotion.enableHeadLook = false;
      }
      // update@10378
      this.locomotion.update(dt);
    }
  }

  function getCLID(): Int {
    return ent.$Npc.__clid;
  }

  function unserializeInit() {
    // unserializeInit@9744
    this.unserializeInit();
    this.isRotating = false;
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@9745
    this.unserialize(__ctx);
    // doUnserialize@22621
    doUnserialize(__ctx, this);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@9771
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@9772
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@9773
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@9742
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

static function <none>(c: hl.types.ArrayObj, _: other): Bool {
  if (reg1.props.specialAction != null) {
  }
  if (reg1.props.specialAction == 0) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // isMissionLocked@11392
  }
  if (false) {
    if (c.length <= 0) {
      // __expand@84
      c.__expand(0);
    }
    c.array[0] = "NpcHasMission";
  }
  if (c.length <= 0) {
  }
  if (c.array[0] == null) {
  }
  return false;
}

static function <none>(dlg: other, _: other) {
  if (reg1 != null) {
    // exists@534
  }
  if (dlg.3.exists(reg1.id)) {
    return;
  }
  // set@533
  dlg.3.set(reg1.id, true);
  if (dlg.1) {
    dlg.2.current = reg1.id;
    // set@533
    dlg.5.script.interp.variables.set("currentDialog", reg1.id);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // call@9789
    if (dlg.2.current != reg1.id) {
      if (dlg.4.length <= 0) {
      }
      // getDialog@9687
      dlg.4.array[0](dlg.5.getDialog(dlg.2.current, true));
      return;
    }
  }
  while (reg1.choices.length > 0) {
    reg19++;
    if (reg1.choices.length <= 0) {
      var c = null;
    }
    c = reg1.choices.array[0];
    if (dlg.1) {
      // get@532
      if (dlg.2.choicesEnabled.get(c.target) != null) {
      }
    }
    if (dlg.2.choicesEnabled.get(c.target) != false) {
      // get@532
      if (dlg.2.choicesVisibility.get(c.target) != null) {
      }
      if (dlg.2.choicesVisibility.get(c.target) != false) {
        if (dlg.0(c)) {
          if (dlg.4.length <= 0) {
          }
          // getDialog@9687
          dlg.4.array[0](dlg.5.getDialog(c.target, true));
        }
      }
    }
  }
}

static function <none>(w: ent.Npc, _: ui.win.Dialog): Bool {
  if (reg1.element.kind != w.kind) {
  }
  if (reg1.element.inf.props.baseElement != w.kind) {
  }
  return true;
}

static function <none>(w: ent.Npc, _: ui.win.Dialog): Bool {
  if (reg1.element.kind != w.kind) {
  }
  if (reg1.element.inf.props.baseElement != w.kind) {
  }
  return true;
}

static function <none>(w: ent.Npc, _: ui.win.Dialog): Bool {
  if (reg1.element.kind != w.kind) {
  }
  if (reg1.element.inf.props.baseElement != w.kind) {
  }
  return true;
}

