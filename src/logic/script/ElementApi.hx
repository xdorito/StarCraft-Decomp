// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.script.ElementApi extends logic.script.BaseApi {
  var element: ent.Element;
  var lastLoadedShip: ent.Ship;

  static function __constructor__(ctx: logic.script.ElementApi, element: logic.script.Context, _: ent.Element) {
    // __constructor__@9794
    __constructor__(this, ctx);
    this.element = element;
  }

  function get_game(): Game {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      var g = get_value(st.$State.CURRENT_MODE).0;
      return g;
    }
    // thrown@23
    throw thrown("Can't access game in server")
  }

  function get_lctx(): logic.script.LocalContext {
    return this.element.parentState.elementsLocalContext;
  }

  function getKind(): <none> {
    return this.element.kind;
  }

  function activate() {
    this.element.inf();
  }

  function setActionDefault() {
    this.element.currentAction = null;
  }

  function remove() {
    // setStatus@9716
    this.element.setStatus([unknown enum variant]);
  }

  function enableCollide(_: Bool) {
    this.element.<field97>(b);
  }

  function setEnterLeaveToAnyPlayer() {
    this.element.enterLeaveBehavior = [unknown enum variant];
  }

  function showAction(_: other) {
    b = if (b == null) {
      true;
    } else {
      b;
    };
    if (b) {
      if (this.element.currentAction != null) {
      }
      if (null == "ActNone") {
        this.element.currentAction.action = null;
      }
    } else {
      // hideAction@9804
      this.hideAction();
    }
  }

  function hideAction() {
    if (this.element.currentAction == null) {
      this.element.currentAction = new dynobj@10325();
    }
    this.element.currentAction.action = "ActNone";
  }

  function setActionKind(_: <none>) {
    if (this.element.currentAction == null) {
      this.element.currentAction = new dynobj@10325();
    }
    this.element.currentAction.action = act;
  }

  function setAction(hideTip: other, _: other) {
    enabled = if (enabled == null) {
      true;
    } else {
      enabled;
    };
    hideTip = if (hideTip == null) {
      false;
    } else {
      hideTip;
    };
    if (this.element.currentAction == null) {
      this.element.currentAction = new dynobj@10325();
    }
    this.element.currentAction.enabled = enabled;
    this.element.currentAction.hideTip = hideTip;
  }

  function setObjectVisibility(visible: <none>, _: Bool) {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
        var obj = this.element.obj.cullingCollider(name);
        if (obj != null) {
          if (visible) {
            obj.flags = obj.flags || 2;
          } else {
            obj.flags = obj.flags && 2 ^ -1;
          }
        }
    }
  }

  function getReferenceElement(): logic.script.ElementApi {
    // wrapElement@9858
    return this.wrapElement(this.element.referenceElement);
  }

  function setReferenceElement(_: logic.script.ElementApi) {
    var cur = this.element.referenceElement;
    this.element.__host = null;
    if (el != null) {
    }
    // set_referenceElement@9674
    this.element.__host = this.element.__host;
    if (el != null) {
    }
    // closure : <none>@37548
    // netSyncReferenceElement@9761
    this.element.netSyncReferenceElement(cur, null, this.<none>);
  }

  function get(_: <none>): logic.script.ElementApi {
    // getElement@5639
    var elt = this.element.parentState.getElement(kind);
    if (elt == null) {
      // getElement@5639
      elt = this.element.parentState.<field93>().getElement(kind);
    }
    if (elt == null) {
      // string@388
      if (this.element.parentState.<field93>() == this.element.parentState) {
      } else {
        // string@388
        // __add__@21
      }
      // __add__@21
      // __add__@21
      if (kind == null) {
      }
      // __add__@21
      // __add__@21
      if (this.element.kind == null) {
      }
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(string(this.element.parentState) + " or " + string(this.element.parentState.<field93>()) + " have no element " + kind + " (referenced by " + this.element.kind + ")")
    }
    // wrapElement@9858
    return this.wrapElement(elt);
  }

  function useNetwork(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (!get_value(st.$State.CURRENT_MODE).0.host.syncingProperties) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.host.rpcObject != null) {
      }
    }
    if (!true) {
      // isGameplay@9677
    }
    if (this.element.isGameplay()) {
    }
    return !true;
  }

  function playFx(opts: <none>, params: other, _: haxe.ds.StringMap): gfx.FxHandler {
    // load@14468
    // toPrefab@11790
    var res = load(path).toPrefab();
    // fromPrefabRes@21634
    // playFx@5432
    return this.element.playFx(fromPrefabRes(res), opts, params);
  }

  function sfx(network: <none>, _: other): shiro.audio.SoundObject {
    if (network == null) {
      // useNetwork@9811
      network = this.useNetwork();
    }
    if (network) {
      // netSfx@9759
      this.element.netSfx(sound);
    } else {
      // playSfx@5433
      return this.element.playSfx(sound, null, null);
    }
    return null;
  }

  function triggerSync(_: other) {
    if (network == null) {
      // useNetwork@9811
      network = this.useNetwork();
    }
    if (network) {
      // netTriggerSync@9758
      this.element.netTriggerSync();
    } else {
      this.element.<field105>();
    }
  }

  function playAnim(loop: <none>, subObject: other, from: <none>, _: other) {
    var anim = if (name != null) {
      name;
    } else {
      "Default";
    };
    if (subObject == null) {
      new dynobj@10325()["loop"] = loop;
      // play@5437
      this.element.play(anim, new dynobj@10325());
      return;
    }
    var obj = this.element.obj.cullingCollider(subObject);
    if (obj == null) {
      return;
    }
    var file = this.element.<field85>(anim);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // toModel@11784
    // loadAnimation@13677
    anim = get_value(st.$State.CURRENT_MODE).0.cache.loadAnimation(file.toModel(), null, null);
    var animInstance = obj.flags(anim);
    if (loop != null) {
    }
    animInstance.loop = true;
    // closure : onAnimEvent@5441
    animInstance.onEvent = this.element.onAnimEvent;
    if (from != null) {
      animInstance.frameCount(animInstance.frameCount * from);
    }
  }

  function getTime(): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    return get_value(st.$State.CURRENT_MODE).0.state.time;
  }

  function getVar(_: <none>): Dynamic {
    var vars = this.element.persistVars;
    if (vars != null) {
      // hasField@15988
    }
    if (!hasField(vars, name)) {
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(string(this.element) + " has no var " + name)
    }
    // field@15987
    return field(vars, name);
  }

  function setVar(value: <none>, _: Dynamic) {
    var vars = this.element.persistVars;
    if (vars != null) {
      // hasField@15988
    }
    if (!hasField(vars, name)) {
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(string(this.element) + " has no var " + name)
    }
    // setField@15989
    setField(vars, name, value);
    // varsChanged@9823
  }

  function getScriptElement(_: other): logic.script.ElementApi {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // getScriptElementType@9820
    var id = this.getScriptElementType(opt);
    if (id == null) {
      return null;
    }
    // get@9810
    return this.get(id);
  }

  function getScriptElementType(_: other): <none> {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    var id = this.element.inf.props.scriptElement;
    if (id == null) {
      if (opt) {
        return null;
      }
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("refElementId not defined for " + string(this.element))
    }
    return id;
  }

  function isType(_: <none>): Bool {
    if (this.element.kind != id) {
      if (this.element.inf.props.baseElement != id) {
      }
    }
    if (this.element.inf.id != id) {
    }
    return true;
  }

  function getScriptItem(): <none> {
    return this.element.inf.props.scriptItem;
  }

  function varsChanged(_: Dynamic): Dynamic {
    // netSyncVariables@9762
    this.element.netSyncVariables(this.element.persistVars);
    return v;
  }

  function takeOff() {
    // hideDialog@9904
    var done = this.hideDialog();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    var status = get_value(st.$State.CURRENT_MODE).0.me.currentShip.status;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getService@12765
    // closure capture
    <construct0>().0 = done;
    // closure capture
    <construct0>().1 = status;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@37549
    // undock@16906
    get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$ShipPersona).undock(null, (b: other, _: Bool) -> {
      b.0();
      if (reg1) {
        // closeDialog@9903
        b.2.closeDialog();
        if (b.1.constructorIndex == 1) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game in server")
          }
          // playVO@13746
          get_value(st.$State.CURRENT_MODE).0.ui.playVO("DockOperator", "Undock", "NPC_VO_Operator");
        } else {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game in server")
          }
          // playSfx@9034
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game in server")
          }
          // startTakeOff@13525
          get_value(st.$State.CURRENT_MODE).0.shipCtrl.startTakeOff(true);
        }
      }
    });
  }

  function isFTOilAvailable(): Bool {
    // check@14
    var station = if (ent.b.$Station.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    if (station != null) {
      return true;
    }
    // check@14
    var landingPad = if (ent.b.$LandingPad.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    if (landingPad != null) {
      // check@14
      if (ent.$SpaceBase.check(landingPad.parentState)) {
      }
      // getAvailableFluidQuantity@17183
      var avail = null.getAvailableFluidQuantity("FToiL");
      if (avail > 0) {
      }
      return false;
    }
    return false;
  }

  function openBuyout() {
    // hideDialog@9904
    var done = this.hideDialog();
    if (this.element.inf.props.flags && 1 << 5 == 0) {
      // thrown@23
      throw thrown("Buyout should have flags.IsShop")
    }
    var view = new ui.win.elt.Buyout@12356(this.element);
    // closure capture
    <construct0>().0 = done;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37550
    view.onClose = (_: other) -> {
      reg0.0();
      // autoResetCam@9913
      reg0.1.autoResetCam();
    };
  }

  function openStorage() {
    // hideDialog@9904
    var done = this.hideDialog();
    // check@14
    var mainBase = if (ent.b.$MainBaseBuilding.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    if (mainBase != null) {
      // activate@26317
      mainBase.activate();
    } else {
      // getStation@9729
      var station = this.element.getStation();
      if (station != null) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game in server")
        }
        var st = if (get_value(st.$State.CURRENT_MODE).0.me.nameRef.corpo != null) {
          // getStorage@6714
          get_value(st.$State.CURRENT_MODE).0.me.nameRef.corpo.getStorage(station);
        } else {
          null;
        };
        if (st != null) {
        }
      }
    }
  }

  function openWorkshop(storageElement: <none>, _: other) {
    // hideDialog@9904
    var done = this.hideDialog();
    if (storageElement != null) {
    }
    // setPreviewer@21557
    new ui.win.elt.CraftView@13692(itemType, this.element, null).setPreviewer(this.element.obj.cullingCollider("ModelSpawn"));
    // closure capture
    <construct0>().0 = done;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37551
    new ui.win.elt.CraftView@13692(itemType, this.element, null).onClose = (_: other) -> {
      reg0.0();
      // autoResetCam@9913
      reg0.1.autoResetCam();
    };
  }

  function openScience() {
    // hideDialog@9904
    var done = this.hideDialog();
    var view = new ui.win.elt.ScienceView@18070(this.element);
    // closure capture
    <construct0>().0 = done;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37552
    view.onClose = (_: other) -> {
      reg0.0();
      // autoResetCam@9913
      reg0.1.autoResetCam();
    };
  }

  function updateScienceFx(_: other) {
    if (init == null) {
    }
    var fx = this.element.obj.cullingCollider("FX");
    var lab = this.element.obj.cullingCollider("Laboratory");
    var anchor = this.element.obj.cullingCollider("anchor");
    // isScienceStudying@9831
    var max = if (this.isScienceStudying()) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // getScienceActive@11410
      var item = get_value(st.$State.CURRENT_MODE).0.me.progress.getScienceActive();
      if (item != 0) {
        // get@1423
        var k = if (get(item) != null) {
          get(item).id;
        } else {
          null;
        };
        if (k == null) {
        }
      }
      null.yMax - null.yMin;
    } else {
      null.xMax - null.xMin;
    };
    // get@532
    var itemScale = if ($Data.item.byId.get(k).visual.craftViewScale != null) {
      $Data.item.byId.get(k).visual.craftViewScale;
    } else {
      1;
    };
    if (new gfx.ItemObject@16082(null, null).scaleX != itemScale * 0.6 / max) {
      if (true) {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 1;
      } else {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags && 1 ^ -1;
      }
      if (true) {
        if (new gfx.ItemObject@16082(null, null).flags && 131072 != 0) {
          new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 262144;
        }
      }
    }
    new gfx.ItemObject@16082(null, null).scaleX = itemScale * 0.6 / max;
    if (new gfx.ItemObject@16082(null, null).scaleY != itemScale * 0.6 / max) {
      if (true) {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 1;
      } else {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags && 1 ^ -1;
      }
      if (true) {
        if (new gfx.ItemObject@16082(null, null).flags && 131072 != 0) {
          new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 262144;
        }
      }
    }
    new gfx.ItemObject@16082(null, null).scaleY = itemScale * 0.6 / max;
    if (new gfx.ItemObject@16082(null, null).scaleZ != itemScale * 0.6 / max) {
      if (true) {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 1;
      } else {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags && 1 ^ -1;
      }
      if (true) {
        if (new gfx.ItemObject@16082(null, null).flags && 131072 != 0) {
          new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 262144;
        }
      }
    }
    new gfx.ItemObject@16082(null, null).scaleZ = itemScale * 0.6 / max;
    if (true) {
      new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 1;
    } else {
      new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags && 1 ^ -1;
    }
    if (true) {
      if (new gfx.ItemObject@16082(null, null).flags && 131072 != 0) {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 262144;
      }
    }
    // getBounds@3903
    if (new gfx.ItemObject@16082(null, null).z != -new gfx.ItemObject@16082(null, null).getBounds(null, null).zMin) {
      if (true) {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 1;
      } else {
        new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags && 1 ^ -1;
      }
      if (true) {
        if (new gfx.ItemObject@16082(null, null).flags && 131072 != 0) {
          new gfx.ItemObject@16082(null, null).flags = new gfx.ItemObject@16082(null, null).flags || 262144;
        }
      }
    }
    new gfx.ItemObject@16082(null, null).z = -new gfx.ItemObject@16082(null, null).getBounds(null, null).zMin;
    // addChild@3909
    anchor.addChild(new gfx.ItemObject@16082(null, null));
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // closure capture
    <construct0>().0 = anchor;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37553
    // waitUntil@10278
    get_value(st.$State.CURRENT_MODE).0.globalEvents.waitUntil((dt: other, _: Float) -> {
      // rotate@3947
      rotate(dt.0, 0, 0, 0.2 * reg1, null);
      // isScienceStudying@9831
      return !dt.1.isScienceStudying();
    });
    fx.flags = fx.flags || 2;
    // playAnim@9815
    playAnim(this, "Default", null, "Laboratory", null);
    if (false) {
      if (lab != null) {
        // stopAnimation@3892
        lab.stopAnimation(null);
      }
    }
    fx.flags = fx.flags && 2 ^ -1;
    if (lab != null) {
    }
    if (null != null) {
      null.loop = false;
    }
    // removeChildren@3916
    anchor.removeChildren();
    // hasScienceResult@9832
    if (this.hasScienceResult()) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // loadCache@11798
      // fromPrefabRes@21634
      // getFxHandler@13153
      if (get_value(st.$State.CURRENT_MODE).0.fx.getFxHandler(this.element, fromPrefabRes(get_loader().loadCache("assets/fx/Laboratory/Labo_Result.fx", hrt.prefab.$Resource))) == null) {
      }
    }
    if (false) {
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["loop"] = true;
      // playFx@5432
    }
  }

  function isScienceStudying(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getScienceActive@11410
    if (get_value(st.$State.CURRENT_MODE).0.me.progress.getScienceActive() != 0) {
    }
    return false;
  }

  function hasScienceResult(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // isScienceReady@11411
    return get_value(st.$State.CURRENT_MODE).0.me.progress.isScienceReady(null);
  }

  function openFarmZone(_: Int) {
    // hideDialog@9904
    var done = this.hideDialog();
    var view = new ui.win.b.ZoneConfig@19790(this.element, zoneId);
    view.onClose = done;
  }

  function resolveWindow(_: <none>): hl.Class {
    // string@388
    // __add__@21
    var path = "ui.win.elt." + string(name);
    // resolveClass@16335
    var win = resolveClass(path);
    if (win == null) {
      // string@388
      // __add__@21
      path = "ui.win." + string(name);
      // resolveClass@16335
      win = resolveClass(path);
    }
    if (win == null) {
      // string@388
      // __add__@21
      path = "ui.win.b." + string(name);
      // resolveClass@16335
      win = resolveClass(path);
    }
    if (win == null) {
      if (name == "Galaxy") {
        return ui.win.menu.galaxy.$Galaxy;
      }
      // __add__@21
      path = "ui.win.menu." + name;
      // resolveClass@16335
      win = resolveClass(path);
    }
    if (win == null) {
      // __add__@21
      // thrown@23
      throw thrown("Invalid window " + path)
    }
    return win;
  }

  function openWindow(_: <none>) {
    // resolveWindow@9834
    var win = this.resolveWindow(name);
    // hideDialog@9904
    var done = this.hideDialog();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.element;
    // <none>@334
    // alloc@626
    // createInstance@16368
    var view = createInstance(win, alloc(<none>(alloc_array([missing expr], 1)), true));
    view.onClose = done;
  }

  function lockControls(_: Bool) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    get_value(st.$State.CURRENT_MODE).0.ctrl.currentInput.allowControl = !b;
  }

  function closeWindow(_: <none>) {
    // resolveWindow@9834
    var win = this.resolveWindow(name);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getWindow@13701
    if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(win, null) != null) {
      if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(win, null) != null) {
        if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(win, null).parent != null) {
          get_value(st.$State.CURRENT_MODE).0.ui.getWindow(win, null).parent.visible(get_value(st.$State.CURRENT_MODE).0.ui.getWindow(win, null));
        }
      }
    }
  }

  function canUseElevator(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // usingElevator@13231
    if (get_value(st.$State.CURRENT_MODE).0.persoCtrl.usingElevator()) {
      return false;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.location.constructorIndex == 2) {
      // check@14
      var ent = if (ent.b.$InstanceEntrance.check(this.element.parentState)) {
        this.element.parentState;
      } else {
        null;
      };
      // get@809
      var inf = get(ent.instanceType);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // isInstanceComplete@11397
      if (get_value(st.$State.CURRENT_MODE).0.me.progress.isInstanceComplete(inf.id)) {
        // get_finishedInstance@838
        if (get_finishedInstance(inf.props) == null) {
          return false;
        }
      }
    }
    return true;
  }

  function openElevator(sideZ: <none>, _: other) {
    // canUseElevator@9838
    if (!this.canUseElevator()) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    switch (get_value(st.$State.CURRENT_MODE).0.me.persona.location.constructorIndex) {
      case 0:
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game in server")
        }
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Can't use elevator in " + string(get_value(st.$State.CURRENT_MODE).0.me.persona.location))
      case 2:
        // check@14
        var ent = if (ent.b.$InstanceEntrance.check(this.element.parentState)) {
          this.element.parentState;
        } else {
          null;
        };
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game in server")
        }
        // useInstanceEntranceElevator@13235
      case 3:
        if (dstElement != null) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game in server")
          }
          if (sideZ != null) {
          }
          // useInstanceInternalElevator@13234
        } else {
          // closure : <none>@37554
          // checkLeaveInstanceConfirmation@9864
          this.checkLeaveInstanceConfirmation((b: ent.b.InstanceBuilding) -> {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
            } else {
              // thrown@23
              throw thrown("Can't access game in server")
            }
            // useInstanceExitElevator@13236
          });
        }
    }
  }

  function openEncyclopedia(_: <none>) {
    // get@532
    var inf = $Data.item.byId.get(it);
    var know = inf.props.refKnowledge;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (know != null) {
      if (know == null) {
      } else {
        // getCache@17608
      }
    } else {
      if (it == null) {
      } else {
        // getCache@17608
      }
    }
    // openEncyclopedia@13723
  }

  function setElevatorVisible(b: <none>, _: Bool) {
    // remove@74
    if (!b) {
      // push@64
    }
  }

  function setElevatorEnable(b: <none>, _: Bool) {
    // remove@74
    if (!b) {
      // push@64
    }
  }

  function usingElevator(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // usingElevator@13231
    return get_value(st.$State.CURRENT_MODE).0.persoCtrl.usingElevator();
  }

  function canCreateShip(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getAttribute@6927
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // canAddShip@6719
    return get_value(st.$State.CURRENT_MODE).0.me.selfCorpo.canAddShip();
    return false;
  }

  function getShipObject(withDamage: ent.Ship, _: other): prefab.ShipObject {
    if (withDamage == null) {
    }
    var obj = new prefab.ShipObject@15186(ship.model, null, null, null);
    obj = new prefab.ShipObject@15186(null, null);
    if (true) {
      // getDamageRatio@8903
      // setDamage@23367
      obj.setDamage(ship.getDamageRatio());
    }
    return obj;
  }

  function getShipyardShip(): logic.script.ShipApi {
    // getShipyardAnchor@9847
    if (this.getShipyardAnchor().children.length == 0) {
      this.lastLoadedShip = null;
    }
    // check@14
    var b = if (ent.b.$Shipyard.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    if (b != null) {
    }
    if (null != null) {
    }
    // wrap@9777
    return this.ctx.wrap(logic.script.$ShipApi, this.lastLoadedShip);
  }

  function getShipyardAnchor(): h3d.scene.Object {
    if (this.element.parentState.setup == null) {
    }
    // getSystemPosition@11742
    var anchorPrefab = this.element.parentState.setup.getSystemPosition(11, null, null);
    // locatePrefab@5436
    var anchor = this.element.parentState.locatePrefab(anchorPrefab);
    return anchor;
  }

  function openShipEditor(_: logic.script.ShipApi) {
    // resetCamera@9915
    this.resetCamera();
    if (ship != null) {
    }
    if (null != null) {
    }
    this.lastLoadedShip = null;
    if (this.lastLoadedShip == null) {
      // getShipyardAnchor@9847
      if (this.getShipyardAnchor() != null) {
        // removeChildren@3916
        this.getShipyardAnchor().removeChildren();
      }
    }
    // load@14815
    var ctrl = load(this.element.parentState, this.lastLoadedShip);
    // closure : <none>@37555
    ctrl.onRefreshShip = this.<none>;
  }

  function hasPendingShipEditing(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing != null) {
    }
    return false;
  }

  function resumeShipEditing() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing == null) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    this.lastLoadedShip = get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.ship;
    // getShipyardAnchor@9847
    var anchor = this.getShipyardAnchor();
    if (anchor != null) {
      // removeChildren@3916
      anchor.removeChildren();
      if (this.lastLoadedShip != null) {
        // getShipObject@9845
        // addChild@3909
        anchor.addChild(this.getShipObject(this.lastLoadedShip, null));
      }
    }
    // getShipyardShip@9846
    // openShipEditor@9848
    this.openShipEditor(this.getShipyardShip());
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // check@14
    var editor = if (ui.input.editor.$EditorController.check(get_value(st.$State.CURRENT_MODE).0.ctrl)) {
      get_value(st.$State.CURRENT_MODE).0.ctrl;
    } else {
      null;
    };
    if (editor != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.equipmentStates == null) {
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.explorationSkills == null) {
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.combatSkills == null) {
      }
      // setShipData@14836
      editor.setShipData({combatSkills: get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.combatSkills.array, data: get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.data, equipmentStates: get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.equipmentStates.map, explorationSkills: get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.explorationSkills.array, ship: get_value(st.$State.CURRENT_MODE).0.me.currentShipEditing.ship});
    }
  }

  function refreshShipyardShip() {
    // loadShipToShipyard@9853
    this.loadShipToShipyard(this.lastLoadedShip, true, null);
  }

  function chooseShipyardShip() {
    // hideDialog@9904
    var done = this.hideDialog();
    // closure capture
    <construct0>().0 = done;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37556
  }

  function loadShipToShipyard(forceLoadOut: ent.Ship, onEnd: other, _: Function) {
    if (forceLoadOut == null) {
    }
    if (onEnd == null) {
      // closure : <none>@37557
      onEnd = () -> {
      };
    }
    if (ship != null) {
    }
    if (!false) {
      if (ship == this.lastLoadedShip) {
        onEnd();
        return;
      }
    }
    // getShipyardAnchor@9847
    var anchor = this.getShipyardAnchor();
    var zPos = anchor.z;
    var targetZ = zPos - 50;
    // closure capture
    <construct0>().0 = ship;
    // closure capture
    <construct0>().1 = onEnd;
    // closure capture
    <construct0>().2 = anchor;
    // closure capture
    <construct0>().3 = zPos;
    // closure capture
    <construct0>().4 = targetZ;
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@37558
    var loadIn = (_: other) -> {
      // play@16634
      // removeChildren@3916
      reg0.2.removeChildren();
      // getShipObject@9845
      // addChild@3909
      reg0.2.addChild(reg0.5.getShipObject(reg0.0, null));
      if (reg0.2.z != reg0.4) {
        if (true) {
          reg0.2.flags = reg0.2.flags || 1;
        } else {
          reg0.2.flags = reg0.2.flags && 1 ^ -1;
        }
        if (true) {
          if (reg0.2.flags && 131072 != 0) {
            reg0.2.flags = reg0.2.flags || 262144;
          }
        }
      }
      reg0.2.z = reg0.4;
      // alloc_bytes@14396
      alloc_bytes(8)[0 << 3] = 0;
      0++;
      // allocF64@57
      var t = allocF64(alloc_bytes(8), 1);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // closure capture
      <construct0>().0 = reg0.1;
      // closure capture
      <construct0>().1 = reg0.2;
      // closure capture
      <construct0>().2 = reg0.3;
      // closure capture
      <construct0>().3 = reg0.4;
      // closure capture
      <construct0>().4 = t;
      // closure : <none>@37559
      // waitUntil@10278
      get_value(st.$State.CURRENT_MODE).0.globalEvents.waitUntil((dt: other, _: Float) -> {
        if (dt.4.length <= 0) {
          // __expand@196
          dt.4.__expand(0);
        }
        dt.4.bytes[0 << 3] = dt.4.bytes[0 << 3] + 1.5 * reg1;
        if (dt.4.length <= 0) {
        }
        // easingOutSine@22910
        if (dt.1.z != dt.3 + dt.2 - dt.3 * easingOutSine(dt.4.bytes[0 << 3], null, null, null)) {
          if (true) {
            dt.1.flags = dt.1.flags || 1;
          } else {
            dt.1.flags = dt.1.flags && 1 ^ -1;
          }
          if (true) {
            if (dt.1.flags && 131072 != 0) {
              dt.1.flags = dt.1.flags || 262144;
            }
          }
        }
        dt.1.z = dt.3 + dt.2 - dt.3 * easingOutSine(dt.4.bytes[0 << 3], null, null, null);
        if (dt.4.length <= 0) {
        }
        if (dt.1.z != dt.2) {
          if (true) {
            dt.1.flags = dt.1.flags || 1;
          } else {
            dt.1.flags = dt.1.flags && 1 ^ -1;
          }
          if (true) {
            if (dt.1.flags && 131072 != 0) {
              dt.1.flags = dt.1.flags || 262144;
            }
          }
        }
        dt.1.z = dt.2;
        dt.0();
        return true;
        return false;
      });
    };
    // closure capture
    <construct0>().0 = anchor;
    // closure capture
    <construct0>().1 = zPos;
    // closure capture
    <construct0>().2 = targetZ;
    // closure capture
    <construct0>().3 = loadIn;
    // closure : <none>@37560
    var loadout = (_: other) -> {
      // play@16634
      // alloc_bytes@14396
      alloc_bytes(8)[0 << 3] = 0;
      0++;
      // allocF64@57
      var t = allocF64(alloc_bytes(8), 1);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // closure capture
      <construct0>().0 = reg0.0;
      // closure capture
      <construct0>().1 = reg0.1;
      // closure capture
      <construct0>().2 = reg0.2;
      // closure capture
      <construct0>().3 = reg0.3;
      // closure capture
      <construct0>().4 = t;
      // closure : <none>@37561
      // waitUntil@10278
      get_value(st.$State.CURRENT_MODE).0.globalEvents.waitUntil((dt: other, _: Float) -> {
        if (dt.4.length <= 0) {
          // __expand@196
          dt.4.__expand(0);
        }
        dt.4.bytes[0 << 3] = dt.4.bytes[0 << 3] + 1.5 * reg1;
        if (dt.4.length <= 0) {
        }
        // easingInSine@22909
        if (dt.0.z != dt.1 + dt.2 - dt.1 * easingInSine(dt.4.bytes[0 << 3], null, null, null)) {
          if (true) {
            dt.0.flags = dt.0.flags || 1;
          } else {
            dt.0.flags = dt.0.flags && 1 ^ -1;
          }
          if (true) {
            if (dt.0.flags && 131072 != 0) {
              dt.0.flags = dt.0.flags || 262144;
            }
          }
        }
        dt.0.z = dt.1 + dt.2 - dt.1 * easingInSine(dt.4.bytes[0 << 3], null, null, null);
        if (dt.4.length <= 0) {
        }
        dt.3();
        return true;
        return false;
      });
    };
    if (this.lastLoadedShip == null) {
    }
    if (false) {
      loadout();
    } else {
      loadIn();
    }
    this.lastLoadedShip = ship;
  }

  function enterStation(_: Int) {
    // check@14
    var sta = if (ent.b.$Station.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    if (sta != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      if (get_value(st.$State.CURRENT_MODE).0.me.currentShip == null) {
      }
    }
    if (true) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getService@12765
    // closure : <none>@37562
    // dockTo@16905
    get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$ShipPersona).dockTo(sta, index, (b: Bool) -> {
      if (b) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game in server")
        }
        // playVO@13746
        get_value(st.$State.CURRENT_MODE).0.ui.playVO("DockOperator", "Dock", "NPC_VO_Operator");
      }
    });
  }

  function getRestoreFees(_: other): Float {
    actualCost = if (actualCost == null) {
      false;
    } else {
      actualCost;
    };
    if (actualCost) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // getSpecialCost@9730
      return this.element.getSpecialCost(get_value(st.$State.CURRENT_MODE).0.me, 6, null).value;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getSpecialCost@9730
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getSpecialCost@9730
    return this.element.getSpecialCost(get_value(st.$State.CURRENT_MODE).0.me, 3, null).value + this.element.getSpecialCost(get_value(st.$State.CURRENT_MODE).0.me, 5, null).value;
  }

  function canRetrieveShip(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getRetrievableShips@6996
    var rShips = get_value(st.$State.CURRENT_MODE).0.me.getRetrievableShips(null);
    if (rShips.length > 0) {
    }
    return false;
  }

  function retrieveShip() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    var player = get_value(st.$State.CURRENT_MODE).0.me;
    // getRetrievableShips@6996
    var rShips = player.getRetrievableShips(null);
    // hideDialog@9904
    var done = this.hideDialog();
    // closure capture
    <construct0>().0 = player;
    // closure capture
    <construct0>().1 = done;
    // closure : <none>@37563
  }

  function wrapElement(_: ent.Element): logic.script.ElementApi {
    if (elt == null) {
      return null;
    }
    var api = if (elt.script != null) {
      elt.script.api;
    } else {
      null;
    };
    if (api != null) {
      return api;
    }
    // wrap@9777
    return this.ctx.wrap(logic.script.$ElementApi, elt);
  }

  function wait(callb: Float, _: Function) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // wait@10277
    get_value(st.$State.CURRENT_MODE).0.globalEvents.wait(delay, callb);
  }

  function enterShip(_: Function) {
    if (this.element.parentState.elementsLocalContext.targetShip == null) {
      // thrown@23
      throw thrown("No target ship")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip == this.element.parentState.elementsLocalContext.targetShip) {
      callb();
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getService@12765
    // closure : <none>@37565
    // enterShip@16903
    get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$ShipPersona).enterShip(this.element.parentState.elementsLocalContext.targetShip, callb.<none>);
  }

  function leaveShip() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    var ship = get_value(st.$State.CURRENT_MODE).0.me.currentShip;
    if (ship == null) {
      return;
    }
    switch (ship.status.constructorIndex) {
      case 1:
      case 2:
    }
    if (true) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // exit@13508
      get_value(st.$State.CURRENT_MODE).0.shipCtrl.exit(null);
    }
  }

  function enterInstance() {
    // check@14
    var ent = if (ent.b.$InstanceEntrance.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    // enterInstance@9662
    ent.enterInstance(null, null);
  }

  function leaveInstance() {
    // closure : <none>@37566
    // checkLeaveInstanceConfirmation@9864
    this.checkLeaveInstanceConfirmation((b: ent.b.InstanceBuilding) -> {
      // leaveInstance@9633
      b.leaveInstance(null, null);
    });
  }

  function checkLeaveInstanceConfirmation(_: Function) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.persona.location.constructorIndex == 3) {
      var b = get_value(st.$State.CURRENT_MODE).0.me.persona.location.0;
      var msg = if (b.state.constructorIndex == 1) {
        null;
      } else {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game in server")
        }
        if (get_value(st.$State.CURRENT_MODE).0.me.progress.backup != null) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game in server")
          }
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game in server")
          }
          if (get_value(st.$State.CURRENT_MODE).0.me.storage == null) {
          } else {
            if (get_value(st.$State.CURRENT_MODE).0.me.storage. == null) {
              get_value(st.$State.CURRENT_MODE).0.me.storage. = get_value(st.$State.CURRENT_MODE).0.me.storage;
            }
          }
          if (get_value(st.$State.CURRENT_MODE).0.me.progress.backup.storage == null) {
          } else {
            if (get_value(st.$State.CURRENT_MODE).0.me.progress.backup.storage. == null) {
              get_value(st.$State.CURRENT_MODE).0.me.progress.backup.storage. = get_value(st.$State.CURRENT_MODE).0.me.progress.backup.storage;
            }
          }
          // isSame@37262
        }
        if (true) {
          null;
        } else {
          // get_instance@9585
          // getSkillText@20775
          getSkillText("GameplayInstance", "ConfirmLeave", {name: b.get_instance().name});
        };
      };
      if (msg != null) {
        // closure capture
        <construct0>().0 = onConfirm;
        // closure capture
        <construct0>().1 = b;
        // closure : <none>@37567
      } else {
        onConfirm(b);
      }
    }
  }

  function completeInstance() {
    if (this.ctx.player.persona.location.constructorIndex == 3) {
      var b = this.ctx.player.persona.location.0;
      // finishInstance@9631
      b.finishInstance();
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // playSfx@13683
    }
  }

  function isInstanceComplete(_: <none>): Bool {
    if (k == null) {
      switch (this.ctx.player.persona.location.constructorIndex) {
        case 1:
          var st = this.ctx.player.persona.location.0;
          var room = this.ctx.player.persona.location.1;
          if (st.soInf.props != null) {
            if (st.soInf.props.floors.length <= room && 63) {
            }
          }
          var inf = if (null != null) {
            // get_instance@781
            get_instance(null);
          } else {
            null;
          };
          if (inf != null) {
            k = inf.id;
          }
        case 2:
          // check@14
          var ent = if (ent.b.$InstanceEntrance.check(this.element.parentState)) {
            this.element.parentState;
          } else {
            null;
          };
          if (ent != null) {
            // get@809
            if (get(ent.instanceType) != null) {
            }
            k = null;
          }
        case 3:
          var e = this.ctx.player.persona.location.0;
          // get@809
          if (get(e.instanceType) != null) {
          }
          k = null;
          if (e.state == [unknown enum variant]) {
            return true;
          }
      }
    }
    if (k == null) {
      return false;
    }
    // isInstanceComplete@11397
    return this.ctx.player.progress.isInstanceComplete(k);
  }

  function getInstancePersistVar(_: <none>): Dynamic {
    if (this.ctx.player.persona.location.constructorIndex == 3) {
      var e = this.ctx.player.persona.location.0;
      var vars = this.ctx.player.progress.currentInstanceVars;
      if (vars != null) {
        // get_instance@9585
        // toInt@812
      }
      if (vars.inst != toInt(e.get_instance().guid)) {
        return null;
      }
      // field@15987
      return field(vars.vars, name);
    }
    return null;
  }

  function setInstancePersistVar(value: <none>, _: Dynamic) {
    if (this.ctx.player.persona.location.constructorIndex == 3) {
      var e = this.ctx.player.persona.location.0;
      var vars = this.ctx.player.progress.currentInstanceVars;
      if (vars != null) {
        // get_instance@9585
        // toInt@812
      }
      if (vars.inst != toInt(e.get_instance().guid)) {
        this.ctx.player.progress.__host = null;
        vars = new hxbit.ObjProxy_Oinst_Data_InstanceGuid_vars_Dynamic@1143(vars.inst, new dynobj@10325());
        this.ctx.player.progress.__host = this.ctx.player.progress.__host;
      }
      // setField@15989
      setField(vars.vars, name, value);
      // setInstancePersistVar@11540
      this.ctx.player.progress.setInstancePersistVar(name, value);
    }
  }

  function getLocationHeat(): Float {
    return this.element.parentState.<field102>();
  }

  function open() {
    // isOpen@9882
    if (this.isOpen()) {
      return;
    }
    // setStatus@9716
    this.element.setStatus([unknown enum variant]);
  }

  function show() {
    // isHidden@9883
    if (!this.isHidden()) {
      return;
    }
    // setStatus@9716
    this.element.setStatus([unknown enum variant]);
  }

  function hide() {
    // isHidden@9883
    if (this.isHidden()) {
      return;
    }
    // setStatus@9716
    this.element.setStatus([unknown enum variant]);
  }

  function pickup(_: logic.script.ElementApi) {
    el = if (el != null) {
      el.element;
    } else {
      this.element;
    };
    if (el != null) {
      // pickupElement@10136
      this.ctx.player.persona.pickupElement(el);
    }
  }

  function getPosition(): h3d.VectorImpl {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getAbsPos@3919
    return new h3d.VectorImpl@664(this.element.obj.getAbsPos()._41 - get_value(st.$State.CURRENT_MODE).0.s3d.x, this.element.obj.getAbsPos()._42 - get_value(st.$State.CURRENT_MODE).0.s3d.y, this.element.obj.getAbsPos()._43 - get_value(st.$State.CURRENT_MODE).0.s3d.z);
  }

  function getOrient(): h3d.VectorImpl {
    // getAbsPos@3919
    // getDirection@4186
    return this.element.obj.getAbsPos().getDirection();
  }

  function teleportTo(orient: h3d.VectorImpl, _: h3d.VectorImpl) {
    if (pos == null) {
      // getPosition@9874
      pos = this.getPosition();
    }
    if (orient == null) {
      // getOrient@9875
      orient = this.getOrient();
    }
    var q = new h3d.Quat@656(null, null, null, null);
    if ([missing expr].constructorIndex == 1) {
    } else {
      throw [missing expr]
    }
    q = new h3d.Quat@656(orient, [missing expr].0.s3d.camera.up);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    // _setPosOrient@8809
    get_value(st.$State.CURRENT_MODE).0.me.persona._setPosOrient(get_value(st.$State.CURRENT_MODE).0.me.persona.locationId, {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: pos.x, y: pos.y, z: pos.z});
  }

  function drop() {
    // dropElement@10195
    this.ctx.player.persona.dropElement(null);
  }

  function _getInHandElement(): ent.Element {
    if (this.ctx.player.persona.inHandItem == null) {
      return null;
    }
    if (this.ctx.player.persona.inHandItem.constructorIndex == 1) {
      var e = this.ctx.player.persona.inHandItem.0;
      return e;
    }
    return null;
  }

  function getInHandElement(): logic.script.ElementApi {
    // _getInHandElement@9878
    var e = this._getInHandElement();
    // wrapElement@9858
    return this.wrapElement(e);
  }

  function isVisible(): Bool {
    if (this.element.status == [unknown enum variant]) {
    }
    return false;
  }

  function close() {
    // isOpen@9882
    if (!this.isOpen()) {
      return;
    }
    // setStatus@9716
    this.element.setStatus([unknown enum variant]);
  }

  function isOpen(): Bool {
    if (this.element.status == [unknown enum variant]) {
    }
    return false;
  }

  function isHidden(): Bool {
    if (this.element.status == [unknown enum variant]) {
    }
    return false;
  }

  function isEmpty(): Bool {
    // check@14
    var chest = if (ent.$Chest.check(this.element)) {
      this.element;
    } else {
      null;
    };
    if (chest != null) {
      // isEmpty@27333
      return chest.isEmpty();
    }
    return true;
  }

  function toggle(_: other) {
    if (b == null) {
      // isOpen@9882
      b = !this.isOpen();
    }
    if (b) {
      // open@9870
      this.open();
    } else {
      // close@9881
      this.close();
    }
  }

  function isDisabled(): Bool {
    if (this.element.status == [unknown enum variant]) {
    }
    return false;
  }

  function disable() {
    if (this.element.status != [unknown enum variant]) {
      // setStatus@9716
      this.element.setStatus([unknown enum variant]);
    }
  }

  function enable() {
    if (this.element.status == [unknown enum variant]) {
      // setStatus@9716
      this.element.setStatus([unknown enum variant]);
    }
  }

  function isPlayerDead(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // isDead@6975
    return get_value(st.$State.CURRENT_MODE).0.me.isDead();
  }

  function killPlayer() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getMaxHealth@10050
    // takeDamages@10022
    get_value(st.$State.CURRENT_MODE).0.me.persona.takeDamages(get_value(st.$State.CURRENT_MODE).0.me.persona.getMaxHealth());
  }

  function hitPlayer(_: Float) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // takeDamages@10022
    get_value(st.$State.CURRENT_MODE).0.me.persona.takeDamages(v);
  }

  function healPlayer(_: Int) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // healDamages@10023
    get_value(st.$State.CURRENT_MODE).0.me.persona.healDamages(v, null);
  }

  function setHeat(_: Float) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // setIncomingHeat@10455
    get_value(st.$State.CURRENT_MODE).0.me.persona.systems.setIncomingHeat(v);
  }

  function damages(target: Float, _: other) {
    // getGlobalBounds@9688
    var b = this.element.getGlobalBounds();
    var cl = if (target == null) {
      ent.$UnitFps;
    } else {
      if (target) {
        ent.$Persona;
      } else {
        ent.$Roaming;
      };
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (null == null) {
    } else {
      // closure : <none>@37568
    }
    // getEntities@4954
    var units = get_value(st.$State.CURRENT_MODE).0.getEntities(cl, null.<none>, null);
    // alloc_array@333
    // <none>@334
    while (units.length > 0) {
      if (units.length <= 0) {
      }
      0++;
      // push@64
    }
    units = <none>(alloc_array([missing expr], 0));
    while (units.length > 0) {
      if (units.length <= 0) {
        var u = null;
      }
      u = units.array[0];
      0++;
      // takeDamages@10022
      u.takeDamages(v);
    }
  }

  function openNumpad(onValidate: <none>, _: Function) {
    var win = new ui.win.elt.Numpad@16774(code);
    win.onValidate = onValidate;
  }

  function setMusicMood(_: <none>) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // setMusicMood@13162
    get_value(st.$State.CURRENT_MODE).0.audioContext.setMusicMood(mood);
  }

  function getItemsContent(): hl.types.ArrayObj {
    // check@14
    var chest = if (ent.$Chest.check(this.element)) {
      this.element;
    } else {
      null;
    };
    if (chest == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    var c = new haxe.iterators.ArrayIterator@8845([missing expr]);
    while (c.hasNext()) {
      c = c.next();
      // getKind@6667
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function giveContent() {
    // check@14
    var chest = if (ent.$Chest.check(this.element)) {
      this.element;
    } else {
      null;
    };
    if (chest != null) {
      // playerTakeAll@27348
      chest.playerTakeAll();
    }
  }

  function hasTorchlightEquipped(): Bool {
    // _getInHandElement@9878
    var e = this._getInHandElement();
    // isOfType@387
    return isOfType(e, ent.e.$Torchlight);
  }

  function fillBattery() {
    // _getInHandElement@9878
    var e = this._getInHandElement();
    // check@14
    if (ent.e.$Torchlight.check(e)) {
    }
    if (null != null) {
      // fillBattery@27452
      null.fillBattery();
    }
  }

  function hasActiveLight(): Bool {
    // _getInHandElement@9878
    var e = this._getInHandElement();
    // check@14
    var torchlight = if (ent.e.$Torchlight.check(e)) {
      e;
    } else {
      null;
    };
    if (torchlight != null) {
    }
    if (null != null) {
    }
    if (false != null) {
    }
    if (false) {
    }
    return false;
  }

  function getDialog(): ui.win.Dialog {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (null == null) {
    } else {
      // closure : <none>@18950
    }
    // getWindow@13701
    return get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Dialog, null.<none>);
  }

  function closeDialog() {
    // getDialog@9902
    if (this.getDialog() != null) {
      if (this.getDialog() != null) {
        if (this.getDialog().parent != null) {
          this.getDialog().parent.visible(this.getDialog());
        }
      }
    }
  }

  function hideDialog(): Function {
    // getDialog@9902
    var dlg = this.getDialog();
    if (dlg != null) {
      // set_visible@10235
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // hasCustomCamera@13209
    var hasPrevCam = get_value(st.$State.CURRENT_MODE).0.ctrl.hasCustomCamera();
    // closure capture
    <construct0>().0 = dlg;
    // closure capture
    <construct0>().1 = hasPrevCam;
    // closure : <none>@37569
    return (_: other) -> {
      if (!reg0.1) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game in server")
        }
        // resetCustomCamera@13210
        get_value(st.$State.CURRENT_MODE).0.ctrl.resetCustomCamera();
      }
      if (reg0.0 != null) {
        // set_visible@10235
        // resume@18937
        reg0.0.resume();
      }
    };
  }

  function talk(_: Dynamic) {
    if (dialog != null) {
      // getDialog@9687
      var dlg = this.element.getDialog(dialog, null);
      if (dlg.text == "") {
        return;
      }
    }
    dialog = new ui.win.Dialog@11652(this.element, dialog);
    this.element.<field103>(dialog);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // hasCustomCamera@13209
    var hasCam = get_value(st.$State.CURRENT_MODE).0.ctrl.hasCustomCamera();
    // closure capture
    <construct0>().0 = dialog;
    // closure capture
    <construct0>().1 = hasCam;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@37570
    dialog.onClose = (_: other) -> {
      reg0.2.element.<field104>(reg0.0);
      if (!reg0.1) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game in server")
        }
        // resetCustomCamera@13210
        get_value(st.$State.CURRENT_MODE).0.ctrl.resetCustomCamera();
      }
    };
  }

  function setDialogClose(_: Function) {
    // getDialog@9902
    var dlg = this.getDialog();
    if (dlg != null) {
      var prev = dlg.onClose;
      // closure capture
      <construct0>().0 = callb;
      // closure capture
      <construct0>().1 = prev;
      // closure : <none>@37571
      dlg.onClose = (_: other) -> {
        reg0.0();
        reg0.1();
      };
    }
  }

  function intercom(_: Dynamic) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (null == null) {
    } else {
      // closure : <none>@15766
    }
    // getWindow@13701
    if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Intercom, null.<none>) != null) {
      if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Intercom, null.<none>) != null) {
        if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Intercom, null.<none>).parent != null) {
          get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Intercom, null.<none>).parent.visible(get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.$Intercom, null.<none>));
        }
      }
    }
    if (this.element.kind == null) {
    }
    if (dialog == null) {
    }
    // getDialog@9687
    new dynobj@10325()["portrait"] = this.element.kind;
  }

  function setDialog(_: <none>) {
    // getDialog@9687
    this.element.parentState.elementsLocalContext.dialog.current = this.element.getDialog(d, null).id;
  }

  function setDialogVar(value: <none>, _: Dynamic) {
    // set@533
    this.element.parentState.elementsLocalContext.dialog.vars.set(name, value);
  }

  function setDialogVisible(b: <none>, _: Bool) {
    // set@533
    this.element.parentState.elementsLocalContext.dialog.choicesVisibility.set(d, b);
  }

  function setDialogEnable(b: <none>, errorMessage: Bool, _: <none>) {
    // set@533
    this.element.parentState.elementsLocalContext.dialog.choicesEnabled.set(d, b);
    if (errorMessage != null) {
      // getDialog@9687
      var msg = this.element.getDialog(errorMessage, null).text;
      // set@533
      this.element.parentState.elementsLocalContext.dialog.choicesErrors.set(d, msg);
    }
  }

  function usedDialog(_: <none>): Bool {
    var dlg = this.element.dialogUsed;
    if (dlg != null) {
      // get@532
    }
    if (dlg.get(d)) {
    }
    return false;
  }

  function autoResetCam() {
    // isOfType@387
    if (!isOfType(this.element, ent.$Npc)) {
      // resetCamera@9915
      this.resetCamera();
    }
  }

  function setCamera(showPlayer: <none>, _: other) {
    var inf = null;
    if (cameraName == null) {
      // check@14
      var npc = if (ent.$Npc.check(this.element)) {
        this.element;
      } else {
        null;
      };
      if (npc != null) {
        // createCamInfo@22637
        inf = npc.createCamInfo();
      }
    } else {
      if (this.element.parentState != null) {
        inf = this.element.parentState.<field97>(cameraName);
      }
    }
    if (inf != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      if (showPlayer == null) {
      }
      // setCustomCamera@13208
      get_value(st.$State.CURRENT_MODE).0.ctrl.setCustomCamera(inf, showPlayer);
    }
  }

  function resetCamera() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // resetCustomCamera@13210
    get_value(st.$State.CURRENT_MODE).0.ctrl.resetCustomCamera();
  }

  function getSpaceBase(): ent.SpaceBase {
    // check@14
    var bb = if (ent.b.$BaseBuilding.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    if (bb != null) {
      // check@14
      if (ent.$SpaceBase.check(bb.parentState)) {
      }
    }
    if (null != null) {
      return null;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getLocalBase@6910
    return get_value(st.$State.CURRENT_MODE).0.me.getLocalBase();
  }

  function showBaseRenamePrompt() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // closure : <none>@37572
    // ask@13691
    ask(get_value(st.$State.CURRENT_MODE).0.ui, "ChooseBaseName", this.<none>, null, null, null);
  }

  function abandonBase() {
    // getSpaceBase@9916
    // abandon@17242
    this.getSpaceBase().abandon();
  }

  function canAbandonBase(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // getService@12765
    // getSpaceBase@9916
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // checkAbandonBase@16918
    if (get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$Deploy).checkAbandonBase(this.getSpaceBase(), get_value(st.$State.CURRENT_MODE).0.me) == null) {
    }
    return false;
  }

  function isBaseAbandonned(): Bool {
    // getSpaceBase@9916
    return false;
  }

  function showTechXP() {}

  function startConnectorPlacement() {
    // check@14
    var building = if (ent.b.$BaseBuilding.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    if (building != null) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      get_value(st.$State.CURRENT_MODE).0.ctrl.debugBox(new ui.input.persona.ConnectorPlacement@32296(building));
    }
  }

  function landingToPad() {
    // check@14
    var pad = if (ent.b.$LandingPad.check(this.element.parentState)) {
      this.element.parentState;
    } else {
      null;
    };
    if (pad == null) {
      // thrown@23
      throw thrown("Not a landing pad")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.ctrl == get_value(st.$State.CURRENT_MODE).0.shipCtrl) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // getService@12765
      // closure : <none>@37582
      // landPad@16907
      get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$ShipPersona).landPad(pad, (b: Bool) -> {
        if (b) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game in server")
          }
          // exit@13508
          get_value(st.$State.CURRENT_MODE).0.shipCtrl.exit(null);
        }
      });
    }
  }

  function startMission() {
    var did = if (this.element.parentState.elementsLocalContext.dialog != null) {
      this.element.parentState.elementsLocalContext.dialog.current;
    } else {
      null;
    };
    if (did != null) {
      // playerMissionOperation@9768
      this.element.playerMissionOperation([unknown enum variant], did, null);
    }
  }

  function endMission(_: other) {
    success = if (success == null) {
      true;
    } else {
      success;
    };
    var did = if (this.element.parentState.elementsLocalContext.dialog != null) {
      this.element.parentState.elementsLocalContext.dialog.current;
    } else {
      null;
    };
    if (did != null) {
      // playerMissionOperation@9768
      this.element.playerMissionOperation([unknown enum variant], did, success);
    }
  }

  function missionInventoryComplete(_: <none>): Bool {
    // fromKind@1972
    // resolveMission@11400
    var m = this.ctx.player.progress.resolveMission(fromKind(mid));
    if (m == null) {
      return false;
    }
    // get_inf@12920
    if (this.ctx.player.storage == null) {
    } else {
      if (this.ctx.player.storage. == null) {
        this.ctx.player.storage. = this.ctx.player.storage;
      }
    }
    if (m.get_inf().values.item == null) {
    } else {
      // getCache@17608
    }
    // get_inf@12920
    if (m.get_inf().values.count == null) {
    }
    // contains@27573
    return contains(this.ctx.player.storage, getCache(m.get_inf().values.item), m.get_inf().values.count);
  }
}

class logic.script.$ElementApi extends hl.Class {

  dynamic function __constructor__(element: logic.script.Context, _: ent.Element) {
    // __constructor__@9794
    __constructor__(this, ctx);
    this.element = element;
  }
}

class logic.script.$LocalContext extends hl.Class {

  dynamic function __constructor__(_: ent.Building) {
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    this.elevatorConfig = {disabled: <none>(alloc_array([missing expr], 0)), hidden: <none>(alloc_array([missing expr], 0))};
    this.building = b;
  }
}

class logic.script._ElementApi.$DialogID_Impl_ extends hl.Class {

  dynamic function toString(): <none> {
    return this;
  }
}

static function <none>(ret: logic.script.ElementApi, _: ent.Element) {
  ret.element.__host = null;
  // set_referenceElement@9674
  ret.element.__host = ret.element.__host;
}

static function <none>(b: other, _: Bool) {
  b.0();
  if (reg1) {
    // closeDialog@9903
    b.2.closeDialog();
    if (b.1.constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // playVO@13746
      get_value(st.$State.CURRENT_MODE).0.ui.playVO("DockOperator", "Undock", "NPC_VO_Operator");
    } else {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // playSfx@9034
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game in server")
      }
      // startTakeOff@13525
      get_value(st.$State.CURRENT_MODE).0.shipCtrl.startTakeOff(true);
    }
  }
}

static function <none>(_: other) {
  reg0.0();
  // autoResetCam@9913
  reg0.1.autoResetCam();
}

static function <none>(_: other) {
  reg0.0();
  // autoResetCam@9913
  reg0.1.autoResetCam();
}

static function <none>(_: other) {
  reg0.0();
  // autoResetCam@9913
  reg0.1.autoResetCam();
}

static function <none>(dt: other, _: Float): Bool {
  // rotate@3947
  rotate(dt.0, 0, 0, 0.2 * reg1, null);
  // isScienceStudying@9831
  return !dt.1.isScienceStudying();
}

static function <none>(b: ent.b.InstanceBuilding) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game in server")
  }
  // useInstanceExitElevator@13236
}

static function <none>(ship: logic.script.ElementApi, _: ent.Ship) {
  ship.lastLoadedShip = reg1;
  // getShipyardAnchor@9847
  var anchor = ship.getShipyardAnchor();
  if (anchor != null) {
    // removeChildren@3916
    anchor.removeChildren();
    if (reg1 != null) {
      // getShipObject@9845
      // addChild@3909
      anchor.addChild(ship.getShipObject(ship.lastLoadedShip, null));
    }
  }
}

static function <none>(ship: other, _: ent.Ship) {
  // loadShipToShipyard@9853
  ship.1.loadShipToShipyard(reg1, null, ship.0);
}

static function <none>() {}

static function <none>(dt: other, _: Float): Bool {
  if (dt.4.length <= 0) {
    // __expand@196
    dt.4.__expand(0);
  }
  dt.4.bytes[0 << 3] = dt.4.bytes[0 << 3] + 1.5 * reg1;
  if (dt.4.length <= 0) {
  }
  // easingOutSine@22910
  if (dt.1.z != dt.3 + dt.2 - dt.3 * easingOutSine(dt.4.bytes[0 << 3], null, null, null)) {
    if (true) {
      dt.1.flags = dt.1.flags || 1;
    } else {
      dt.1.flags = dt.1.flags && 1 ^ -1;
    }
    if (true) {
      if (dt.1.flags && 131072 != 0) {
        dt.1.flags = dt.1.flags || 262144;
      }
    }
  }
  dt.1.z = dt.3 + dt.2 - dt.3 * easingOutSine(dt.4.bytes[0 << 3], null, null, null);
  if (dt.4.length <= 0) {
  }
  if (dt.1.z != dt.2) {
    if (true) {
      dt.1.flags = dt.1.flags || 1;
    } else {
      dt.1.flags = dt.1.flags && 1 ^ -1;
    }
    if (true) {
      if (dt.1.flags && 131072 != 0) {
        dt.1.flags = dt.1.flags || 262144;
      }
    }
  }
  dt.1.z = dt.2;
  dt.0();
  return true;
  return false;
}

static function <none>(_: other) {
  // play@16634
  // removeChildren@3916
  reg0.2.removeChildren();
  // getShipObject@9845
  // addChild@3909
  reg0.2.addChild(reg0.5.getShipObject(reg0.0, null));
  if (reg0.2.z != reg0.4) {
    if (true) {
      reg0.2.flags = reg0.2.flags || 1;
    } else {
      reg0.2.flags = reg0.2.flags && 1 ^ -1;
    }
    if (true) {
      if (reg0.2.flags && 131072 != 0) {
        reg0.2.flags = reg0.2.flags || 262144;
      }
    }
  }
  reg0.2.z = reg0.4;
  // alloc_bytes@14396
  alloc_bytes(8)[0 << 3] = 0;
  0++;
  // allocF64@57
  var t = allocF64(alloc_bytes(8), 1);
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game in server")
  }
  // closure capture
  <construct0>().0 = reg0.1;
  // closure capture
  <construct0>().1 = reg0.2;
  // closure capture
  <construct0>().2 = reg0.3;
  // closure capture
  <construct0>().3 = reg0.4;
  // closure capture
  <construct0>().4 = t;
  // closure : <none>@37559
  // waitUntil@10278
  get_value(st.$State.CURRENT_MODE).0.globalEvents.waitUntil((dt: other, _: Float) -> {
    if (dt.4.length <= 0) {
      // __expand@196
      dt.4.__expand(0);
    }
    dt.4.bytes[0 << 3] = dt.4.bytes[0 << 3] + 1.5 * reg1;
    if (dt.4.length <= 0) {
    }
    // easingOutSine@22910
    if (dt.1.z != dt.3 + dt.2 - dt.3 * easingOutSine(dt.4.bytes[0 << 3], null, null, null)) {
      if (true) {
        dt.1.flags = dt.1.flags || 1;
      } else {
        dt.1.flags = dt.1.flags && 1 ^ -1;
      }
      if (true) {
        if (dt.1.flags && 131072 != 0) {
          dt.1.flags = dt.1.flags || 262144;
        }
      }
    }
    dt.1.z = dt.3 + dt.2 - dt.3 * easingOutSine(dt.4.bytes[0 << 3], null, null, null);
    if (dt.4.length <= 0) {
    }
    if (dt.1.z != dt.2) {
      if (true) {
        dt.1.flags = dt.1.flags || 1;
      } else {
        dt.1.flags = dt.1.flags && 1 ^ -1;
      }
      if (true) {
        if (dt.1.flags && 131072 != 0) {
          dt.1.flags = dt.1.flags || 262144;
        }
      }
    }
    dt.1.z = dt.2;
    dt.0();
    return true;
    return false;
  });
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.4.length <= 0) {
    // __expand@196
    dt.4.__expand(0);
  }
  dt.4.bytes[0 << 3] = dt.4.bytes[0 << 3] + 1.5 * reg1;
  if (dt.4.length <= 0) {
  }
  // easingInSine@22909
  if (dt.0.z != dt.1 + dt.2 - dt.1 * easingInSine(dt.4.bytes[0 << 3], null, null, null)) {
    if (true) {
      dt.0.flags = dt.0.flags || 1;
    } else {
      dt.0.flags = dt.0.flags && 1 ^ -1;
    }
    if (true) {
      if (dt.0.flags && 131072 != 0) {
        dt.0.flags = dt.0.flags || 262144;
      }
    }
  }
  dt.0.z = dt.1 + dt.2 - dt.1 * easingInSine(dt.4.bytes[0 << 3], null, null, null);
  if (dt.4.length <= 0) {
  }
  dt.3();
  return true;
  return false;
}

static function <none>(_: other) {
  // play@16634
  // alloc_bytes@14396
  alloc_bytes(8)[0 << 3] = 0;
  0++;
  // allocF64@57
  var t = allocF64(alloc_bytes(8), 1);
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game in server")
  }
  // closure capture
  <construct0>().0 = reg0.0;
  // closure capture
  <construct0>().1 = reg0.1;
  // closure capture
  <construct0>().2 = reg0.2;
  // closure capture
  <construct0>().3 = reg0.3;
  // closure capture
  <construct0>().4 = t;
  // closure : <none>@37561
  // waitUntil@10278
  get_value(st.$State.CURRENT_MODE).0.globalEvents.waitUntil((dt: other, _: Float) -> {
    if (dt.4.length <= 0) {
      // __expand@196
      dt.4.__expand(0);
    }
    dt.4.bytes[0 << 3] = dt.4.bytes[0 << 3] + 1.5 * reg1;
    if (dt.4.length <= 0) {
    }
    // easingInSine@22909
    if (dt.0.z != dt.1 + dt.2 - dt.1 * easingInSine(dt.4.bytes[0 << 3], null, null, null)) {
      if (true) {
        dt.0.flags = dt.0.flags || 1;
      } else {
        dt.0.flags = dt.0.flags && 1 ^ -1;
      }
      if (true) {
        if (dt.0.flags && 131072 != 0) {
          dt.0.flags = dt.0.flags || 262144;
        }
      }
    }
    dt.0.z = dt.1 + dt.2 - dt.1 * easingInSine(dt.4.bytes[0 << 3], null, null, null);
    if (dt.4.length <= 0) {
    }
    dt.3();
    return true;
    return false;
  });
}

static function <none>(b: Bool) {
  if (b) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // playVO@13746
    get_value(st.$State.CURRENT_MODE).0.ui.playVO("DockOperator", "Dock", "NPC_VO_Operator");
  }
}

static function <none>(result: other, _: other) {
  switch (reg1.constructorIndex) {
    case 0:
      if (result.2.status.constructorIndex == 1) {
        var station = result.2.status.0;
        var access = result.2.status.1;
        // getName@8993
        var sn = result.2.getName();
        if (access.room && 63 == 63) {
          // notify@6924
          notify(result.0, "Ship", "RetrievedStored", {name: sn}, null);
        } else {
          // toDockName@27375
          // notify@6924
          notify(result.0, "Ship", "RetrievedAtDock", {dock: toDockName(access.room, station), name: sn}, null);
        }
      } else {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Retrieved ship is not at station");
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Retrieved ship is not at station", false, new dynobj@10325(), null, null);
      }
    case 1:
      // notifyError@6920
      result.0.notifyError(InvalidAction("Ship", "CantRetrieveTooFar", null));
    case 2:
      // notifyError@6920
      result.0.notifyError(InvalidAction("GenericMessage", "OperationFailed", null));
    case 3:
      // notifyError@6920
      result.0.notifyError(InvalidAction("GenericMessage", "OperationFailed", null));
  }
  result.1();
}

static function <none>(ship: other, _: ent.Ship) {
  if (reg1 == null) {
    ship.1();
    return;
  }
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game in server")
  }
  // closure capture
  <construct0>().0 = ship.0;
  // closure capture
  <construct0>().1 = ship.1;
  // closure capture
  <construct0>().2 = reg1;
  // closure : <none>@37564
  // retrieveShip@7122
  get_value(st.$State.CURRENT_MODE).0.me.retrieveShip(reg1, (result: other, _: other) -> {
    switch (reg1.constructorIndex) {
      case 0:
        if (result.2.status.constructorIndex == 1) {
          var station = result.2.status.0;
          var access = result.2.status.1;
          // getName@8993
          var sn = result.2.getName();
          if (access.room && 63 == 63) {
            // notify@6924
            notify(result.0, "Ship", "RetrievedStored", {name: sn}, null);
          } else {
            // toDockName@27375
            // notify@6924
            notify(result.0, "Ship", "RetrievedAtDock", {dock: toDockName(access.room, station), name: sn}, null);
          }
        } else {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Retrieved ship is not at station");
          if (null != null) {
          }
          if (null != null) {
          }
          // toString@14286
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 102;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace(toString(callStack()));
          shiro.online.$Log.maxErrorCount = 10;
          if (null == null) {
          }
          // fillExtra@14389
          fillExtra(new dynobj@10325());
          // aggregate@14390
          aggregate("stats.errors.sum", 1);
          // logError@14303
          logError("spacecraft", getVersion(), "Retrieved ship is not at station", false, new dynobj@10325(), null, null);
        }
      case 1:
        // notifyError@6920
        result.0.notifyError(InvalidAction("Ship", "CantRetrieveTooFar", null));
      case 2:
        // notifyError@6920
        result.0.notifyError(InvalidAction("GenericMessage", "OperationFailed", null));
      case 3:
        // notifyError@6920
        result.0.notifyError(InvalidAction("GenericMessage", "OperationFailed", null));
    }
    result.1();
  });
}

static function <none>(b: Function, _: Bool) {
  if (!reg1) {
    return;
  }
  b();
}

static function <none>(b: ent.b.InstanceBuilding) {
  // leaveInstance@9633
  b.leaveInstance(null, null);
}

static function <none>(v: other, _: Bool) {
  if (reg1) {
    v.0(v.1);
  }
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  if (!reg0.1) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // resetCustomCamera@13210
    get_value(st.$State.CURRENT_MODE).0.ctrl.resetCustomCamera();
  }
  if (reg0.0 != null) {
    // set_visible@10235
    // resume@18937
    reg0.0.resume();
  }
}

static function <none>(_: other) {
  reg0.2.element.<field104>(reg0.0);
  if (!reg0.1) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // resetCustomCamera@13210
    get_value(st.$State.CURRENT_MODE).0.ctrl.resetCustomCamera();
  }
}

static function <none>(_: other) {
  reg0.0();
  reg0.1();
}

static function <none>(success: ent.SpaceBase, _: Bool) {
  if (!reg1) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // notify@6924
    notify(get_value(st.$State.CURRENT_MODE).0.me, "Base", "InvalidName", null, null);
    return;
  }
  // initHud@5400
  success.initHud(null);
}

static function <none>(name: logic.script.ElementApi, _: <none>) {
  // getSpaceBase@9916
  var sBase = name.getSpaceBase();
  // closure : <none>@37573
  // rename@17244
  sBase.rename(reg1, sBase.<none>);
}

static function <none>(b: Bool) {
  if (b) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game in server")
    }
    // exit@13508
    get_value(st.$State.CURRENT_MODE).0.shipCtrl.exit(null);
  }
}

