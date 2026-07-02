// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$GalaxyMode extends hl.Enum {
  var GALAXY: other;

  dynamic function PLANET(): other {
    return PLANET(reg0);
  }

  dynamic function SOLAR_SYSTEM(): other {
    return SOLAR_SYSTEM(reg0);
  }
}

class ui.win.menu.galaxy.$Galaxy extends hl.Class {
  var update__zoom_28431: shiro.debug.GenWatchObj;
  var update__fov_28478: shiro.debug.GenWatchObj;
  var update__wheelSpeed_28523: shiro.debug.GenWatchObj;
  var lastMode: other;
  var ref: domkit.CompGalaxy;

  dynamic function __constructor__() {
    this.currentTransitionTime = $Const.GalaxyTransitionTime;
    this.transitionDuration = $Const.GalaxyTransitionTime;
    this.fov = 25;
    this.zoom = 1;
    this.galaxyCameraZoomMin = -1;
    this.targetCameraTransform = new h3d.MatrixImpl@649();
    this.defaultCameraDistance = $Const.GalaxyCameraDefaultDistance / $Const.DISTANCE_TO_NANOPARSEC;
    this.cameraBounds = new h3d.col.Bounds@672();
    this.dragY = 0;
    this.dragX = 0;
    // alloc_array@333
    // <none>@334
    this.knownSystems = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.systems = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.sectors = <none>(alloc_array([missing expr], 0));
    this.wheelSpeed = 0;
    this.lastTimeClicked = 0;
    this.prevMode = null;
    // alloc_array@333
    // <none>@334
    this.path = <none>(alloc_array([missing expr], 0));
    this.alphas = {sectorName: 0, segment: 1, systemName: 1};
    // alloc_array@333
    // <none>@334
    this.areas = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.segments = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.bodies = <none>(alloc_array([missing expr], 0));
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.galaxy.$GalaxyHoverHud extends hl.Class {
  var ref: domkit.CompGalaxyHoverHud;

  dynamic function __constructor__(obj: ui.win.menu.galaxy.GalaxyBody, ui: h3d.scene.Object, color: ui.BaseUI, _: other) {
    this.initialized = false;
    // __constructor__@11063
    __constructor__(this, obj, ui);
    this.body = body;
    this.verticalAlign = [unknown enum variant];
    this.horizontalAlign = [unknown enum variant];
    this.cont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-hover-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-hover-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cont"});
    this.cont = tmp1.obj;
    // check@14
    var star = if (ui.win.menu.galaxy.$GalaxyStar.check(body)) {
      body;
    } else {
      null;
    };
    var size = 0;
    if (star != null) {
      var scale = star.star.scaleX;
      size = scale * 100 * $Const.GalaxyMap_StarHoverScale;
      if ($Const.GalaxyMap_StarHoverMinSize > size) {
        size = $Const.GalaxyMap_StarHoverMinSize;
      } else {
        if (size > $Const.GalaxyMap_StarHoverMaxSize) {
          size = $Const.GalaxyMap_StarHoverMaxSize;
        }
      }
    } else {
      var cam = body.galaxyMap.scene.scene.s3d.camera;
      // getAbsPos@3919
      // math_sqrt@15808
      var dist = math_sqrt(cam.pos.x - obj.getAbsPos()._41 * cam.pos.x - obj.getAbsPos()._41 + cam.pos.y - obj.getAbsPos()._42 * cam.pos.y - obj.getAbsPos()._42 + cam.pos.z - obj.getAbsPos()._43 * cam.pos.z - obj.getAbsPos()._43) * $Const.DISTANCE_TO_NANOPARSEC;
      var scaleOffset = 450 / dist;
      scale = body.obj.scaleX * scaleOffset;
      var bodyScale = $Const.GalaxyMap_PlanetHoverScale;
      // check@14
      if (ent.b.$Station.check(body.sp)) {
      }
      if (null != null) {
        bodyScale = $Const.GalaxyMap_StationHoverScale;
      } else {
        // check@14
        if (ent.$Planet.check(body.sp)) {
        }
        if (null != null) {
        }
        if (null) {
          bodyScale = $Const.GalaxyMap_AsteroidHoverScale;
        }
      }
      size = scale * 100 * bodyScale;
    }
    var screenRatio = $Game._inst.s2d.height / 1080;
    size = size * screenRatio;
    this.cont.posChanged = true;
    this.cont.x = size >> 1;
    this.cont.posChanged = true;
    this.cont.y = size >> 1;
    var color2 = if (color != null) {
      color;
    } else {
      16777215;
    };
    this.g = new h2d.Graphics@1092(this.cont);
    this.g.smooth = true;
    // beginFill@11089
    this.g.beginFill(color2, null);
    var startAngle = 0.15707963267948966;
    // drawPieInner@11101
    drawPieInner(this.g, 0, 0, size, size - 2, startAngle, 1.2566370614359172, null);
    // drawPieInner@11101
    drawPieInner(this.g, 0, 0, size, size - 2, startAngle + 1.5707963267948966, 1.2566370614359172, null);
    // drawPieInner@11101
    drawPieInner(this.g, 0, 0, size, size - 2, startAngle + 3.141592653589793, 1.2566370614359172, null);
    // drawPieInner@11101
    drawPieInner(this.g, 0, 0, size, size - 2, startAngle + 4.71238898038469, 1.2566370614359172, null);
    this.g.alpha = 0;
    // closure : fadeIn@19149
    this.onUpdate = this.fadeIn;
  }
}

class ui.win.menu.galaxy.$GalaxyTargetHud extends hl.Class {
  var ref: domkit.CompGalaxyTargetHud;

  dynamic function __constructor__(obj: ui.win.menu.galaxy.GalaxyBody, ui: h3d.scene.Object, _: ui.BaseUI) {
    // __constructor__@11063
    __constructor__(this, obj, ui);
    this.body = body;
    this.verticalAlign = [unknown enum variant];
    this.horizontalAlign = [unknown enum variant];
    this.playerPos = null;
    this.arrow = null;
    this.ship = null;
    this.missionTarget = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-target-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-target-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "player-pos"});
    this.playerPos = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TopArrow";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "arrow"});
    this.arrow = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "PlayerShip";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "ship"});
    this.ship = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "MissionTargetIcon";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "mission-target"});
    this.missionTarget = tmp.obj;
    this.ship.tipType = [unknown enum variant];
    this.arrow.tipType = [unknown enum variant];
    this.missionTarget.tipType = [unknown enum variant];
    // closure : showMissionInspector@19156
    this.missionTarget.onOver = this.showMissionInspector;
    // closure : hideMissionInspector@19157
    this.missionTarget.onOut = this.hideMissionInspector;
  }
}

class ui.win.menu.galaxy.$GalaxyBody extends hl.Class {

  dynamic function __constructor__(sp: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    if (this.onClick == null) {
      // closure : onClick@19145
      this.onClick = this.onClick;
    }
    if (this.onOver == null) {
      // closure : onOver@19146
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@19147
      this.onOut = this.onOut;
    }
    this.inspectable = true;
    this.galaxyMap = galaxyMap;
    this.sp = sp;
    this.ditheringShader = new shaders.Dithering@978();
  }
}

class ui.win.menu.galaxy.$GalaxyStar extends hl.Class {

  dynamic function __constructor__(sp: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    // __constructor__@19167
    __constructor__(this, galaxyMap, sp);
  }
}

class ui.win.menu.galaxy.$GalaxyPlayer extends hl.Class {

  dynamic function __constructor__(ship: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    // __constructor__@19167
    __constructor__(this, galaxyMap, ship);
  }
}

class ui.win.menu.galaxy.$GalaxyPlanet extends hl.Class {

  dynamic function __constructor__(sp: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    // __constructor__@19167
    __constructor__(this, galaxyMap, sp);
  }
}

class ui.win.menu.galaxy.$GalaxyBackground extends hl.Class {
  var ref: domkit.CompGalaxyBackground;

  dynamic function __constructor__(name: h2d.Tile, parent: <none>, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.bmp = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-background", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-background", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bmp"});
    this.bmp = tmp.obj;
    // set_tile@10266
    this.bmp.blendMode = [unknown enum variant];
    // getSize@3090
    // getProperties@8284
    this.getProperties(this.bmp).offsetX = -this.bmp.getSize(null).xMax - this.bmp.getSize(null).xMin * 0.5;
    // getSize@3090
    // getProperties@8284
    this.getProperties(this.bmp).offsetY = -this.bmp.getSize(null).yMax - this.bmp.getSize(null).yMin * 0.5;
    this.name = name;
    // setId@3807
    this.dom.setId(name);
  }
}

class ui.win.menu.galaxy.$GalaxyBuilding extends hl.Class {

  dynamic function __constructor__(sp: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    // __constructor__@19167
    __constructor__(this, galaxyMap, sp);
  }
}

class ui.win.menu.galaxy.$SectorHud extends hl.Class {
  var ref: domkit.CompSectorHud;

  dynamic function __constructor__(disc: st.Sector, parent: Bool, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.sectorName = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("sector-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("sector-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sector-name"});
    this.sectorName = tmp.obj;
    if (disc) {
      // getName@11646
    }
    // set_text@8414
  }
}

// <failed to decompile class ui.win.menu.galaxy.Galaxy>

class ui.win.menu.galaxy.GalaxyBody extends lib.GameAccess {
  var sp: ent.SpaceObject;
  var obj: h3d.scene.Object;
  var hud: ui.comp.Hud;
  var gbHud: ui.win.menu.galaxy.GalaxyBodyHud;
  var targetHud: ui.win.menu.galaxy.GalaxyTargetHud;
  var hoverHud: ui.win.menu.galaxy.GalaxyHoverHud;
  var navigationHud: ui.win.menu.galaxy.GalaxyHoverHud;
  var galaxyMap: ui.win.menu.galaxy.Galaxy;
  var interact: h3d.scene.Interactive;
  var ditheringShader: shaders.Dithering;
  var inspectable: Bool;

  dynamic function onOver(_: hxd.Event) {}

  dynamic function onClick(_: other) {}

  dynamic function onOut(_: hxd.Event) {}

  static function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyBody, sp: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    if (this.onClick == null) {
      // closure : onClick@19145
      this.onClick = this.onClick;
    }
    if (this.onOver == null) {
      // closure : onOver@19146
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@19147
      this.onOut = this.onOut;
    }
    this.inspectable = true;
    this.galaxyMap = galaxyMap;
    this.sp = sp;
    this.ditheringShader = new shaders.Dithering@978();
  }

  function update(_: Float) {
    if (this.hoverHud != null) {
      // update@19148
      this.hoverHud.update(dt);
    }
    if (this.navigationHud != null) {
      // update@19148
      this.navigationHud.update(dt);
    }
  }

  function getInteractCollider(): h3d.col.Sphere {
    // getBounds@3903
    var bounds = this.obj.getBounds(null, this.obj);
    var r = bounds.xMax;
    r = 10000;
    return new h3d.col.Sphere@953(0, 0, 0, r);
  }

  function rebuild() {
    if (this.obj != null) {
      if (this.obj != null) {
        if (this.obj.parent != null) {
          // removeChild@3915
          this.obj.parent.removeChild(this.obj);
        }
      }
    }
    this.obj = this.getModel();
    // isOfType@387
    if (isOfType(this.sp, ent.b.$Station)) {
      // rotate@3947
      rotate(this.obj, 0, 0, -1.5707963267948966, null);
    }
    // addChild@3909
    this.galaxyMap.scene.scene.s3d.addChild(this.obj);
    var col = this.getInteractCollider();
    this.interact = new h3d.scene.Interactive@898(col, this.obj);
    if (this.obj.scaleX != this.obj.scaleX * this.getRadius()) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleX = this.obj.scaleX * this.getRadius();
    if (this.obj.scaleY != this.obj.scaleY * this.getRadius()) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleY = this.obj.scaleY * this.getRadius();
    if (this.obj.scaleZ != this.obj.scaleZ * this.getRadius()) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.scaleZ = this.obj.scaleZ * this.getRadius();
    if (true) {
      this.obj.flags = this.obj.flags || 1;
    } else {
      this.obj.flags = this.obj.flags && 1 ^ -1;
    }
    if (true) {
      if (this.obj.flags && 131072 != 0) {
        this.obj.flags = this.obj.flags || 262144;
      }
    }
    this.updatePosition();
    // check@14
    var mesh = if (h3d.scene.$Mesh.check(this.obj)) {
      this.obj;
    } else {
      null;
    };
    if (mesh != null) {
      // set_depthWrite@3495
    }
    // set_cursor@3994
    this.interact.propagateEvents = true;
    if (this.onClick == null) {
    } else {
      // closure : <none>@24148
    }
    this.interact.onClick = this.onClick.<none>;
    this.interact.onOver = this.onOver;
    this.interact.onOut = this.onOut;
    this.interact.enableRightButton = true;
    this.initHud();
    // isOfType@387
    if (!isOfType(this.obj, prefab.planet.$PlanetObject)) {
      while (this.obj.children(null, null).length > 0) {
        if (this.obj.children(null, null).length <= 0) {
          var m = null;
        }
        m = this.obj.children(null, null).array[0];
        0++;
        // addShader@3472
      }
    }
  }

  function setAlpha(_: Float) {
    this.hud.alpha = alpha;
    this.ditheringShader.amount__ = 1 - alpha;
  }

  function updatePosition() {
    var gscale = $Const.GalaxyGlobalScale;
    var sscale = $Const.GalaxySystemScale;
    var pos.x = this.sp.<field45>().x * gscale + this.sp.x * sscale;
    var pos.y = this.sp.<field45>().y * gscale + this.sp.y * sscale;
    var pos.z = this.sp.<field45>().z * gscale + this.sp.z * sscale;
    var system = this.sp.<field45>();
    var sPos.x = system.x * gscale;
    var sPos.y = system.y * gscale;
    var sPos.z = system.z * gscale;
    var dir.x = sPos.x - pos.x;
    var dir.y = sPos.y - pos.y;
    var dir.z = sPos.z - pos.z;
    var s = $Const.SolarSystemScaleDistanceToStar;
    if (this.obj.x != pos.x + dir.x * 1 - s) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = pos.x + dir.x * 1 - s;
    if (this.obj.y != pos.y + dir.y * 1 - s) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = pos.y + dir.y * 1 - s;
    if (this.obj.z != pos.z + dir.z * 1 - s) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = pos.z + dir.z * 1 - s;
  }

  function initHud() {
    this.hud = new ui.comp.Hud@925(this.obj, this.galaxyMap.innerUi);
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    // toLowerCase@1
    // __add__@21
    // addClass@3794
    this.hud.dom.addClass("galaxy-" + getClassName(getClass(this.sp)).split(".").pop().toLowerCase());
    this.hud.followVisibility = true;
    this.hud.verticalAlign = [unknown enum variant];
    this.hud.horizontalAlign = [unknown enum variant];
    this.gbHud = new ui.win.menu.galaxy.SimpleGalaxyBodyHud@15800(this, this.hud);
    this.targetHud = new ui.win.menu.galaxy.GalaxyTargetHud@11775(this, this.obj, this.galaxyMap.innerUi);
    // set_playerPosAlpha@19154
    // set_missionTargetAlpha@19155
    if (this.hoverHud != null) {
      if (this.hoverHud != null) {
        if (this.hoverHud.parent != null) {
          this.hoverHud.parent.visible(this.hoverHud);
        }
      }
    }
    this.hoverHud = null;
    if (this.navigationHud != null) {
      if (this.navigationHud != null) {
        if (this.navigationHud.parent != null) {
          this.navigationHud.parent.visible(this.navigationHud);
        }
      }
    }
    this.navigationHud = null;
  }

  function getRadius(): Float {
    return 1;
  }

  function getModel(): h3d.scene.Object {
    return null;
  }

  function getName(): <none> {
    return this.sp.<field86>();
  }

  function getLabelIcon(): other {
    // get@532
    return $Data.icon.byId.get("DefaultLabelIcon").icon;
  }

  function canInspect(): Bool {
    return this.inspectable;
  }

  function isVisible(_: other): Bool {
    switch (mode.constructorIndex) {
      case 0:
        return false;
        var s = mode.0;
        if (this.sp.<field45>() == s) {
        }
        return false;
        var p = mode.0;
        if (this.sp.planet == p) {
        }
        return false;
    }
    return false;
  }

  function isKnown(): Bool {
    // isDiscovered@11312
    return $Game._inst.me.progress.isDiscovered(this.sp);
  }

  function toggleHoverHud(immediate: Bool, _: other) {
    if (immediate == null) {
    }
    if (b) {
      if (this.hoverHud != null) {
        if (this.hoverHud != null) {
          if (this.hoverHud.parent != null) {
            this.hoverHud.parent.visible(this.hoverHud);
          }
        }
      }
      this.hoverHud = new ui.win.menu.galaxy.GalaxyHoverHud@11776(this, this.obj, this.galaxyMap.innerUi, null);
    } else {
      if (false) {
        if (this.hoverHud != null) {
          if (this.hoverHud != null) {
            if (this.hoverHud.parent != null) {
              this.hoverHud.parent.visible(this.hoverHud);
            }
          }
        }
        this.hoverHud = null;
      } else {
        if (this.hoverHud != null) {
        }
      }
    }
  }

  function toggleNavigationHud(_: Bool) {
    if (b) {
      if (this.navigationHud != null) {
        if (this.navigationHud != null) {
          if (this.navigationHud.parent != null) {
            this.navigationHud.parent.visible(this.navigationHud);
          }
        }
      }
      this.navigationHud = new ui.win.menu.galaxy.GalaxyHoverHud@11776(this, this.obj, this.galaxyMap.innerUi, $Const.GalaxySegmentPathColor);
    } else {
      if (this.navigationHud != null) {
      }
    }
  }
}

class ui.win.menu.galaxy.GalaxyTargetHud extends ui.comp.Hud {
  var body: ui.win.menu.galaxy.GalaxyBody;
  var playerPosAlpha: Float;
  var missionTargetAlpha: Float;
  var playerPos: h2d.Flow;
  var arrow: ui.comp.Icon;
  var ship: ui.comp.Icon;
  var missionTarget: ui.comp.Icon;
  static var ref: domkit.CompGalaxyTargetHud;

  static function __constructor__(body: ui.win.menu.galaxy.GalaxyTargetHud, obj: ui.win.menu.galaxy.GalaxyBody, ui: h3d.scene.Object, _: ui.BaseUI) {
    // __constructor__@11063
    __constructor__(this, obj, ui);
    this.body = body;
    this.verticalAlign = [unknown enum variant];
    this.horizontalAlign = [unknown enum variant];
    this.playerPos = null;
    this.arrow = null;
    this.ship = null;
    this.missionTarget = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-target-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-target-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "player-pos"});
    this.playerPos = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TopArrow";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "arrow"});
    this.arrow = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "PlayerShip";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "ship"});
    this.ship = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "MissionTargetIcon";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "mission-target"});
    this.missionTarget = tmp.obj;
    this.ship.tipType = [unknown enum variant];
    this.arrow.tipType = [unknown enum variant];
    this.missionTarget.tipType = [unknown enum variant];
    // closure : showMissionInspector@19156
    this.missionTarget.onOver = this.showMissionInspector;
    // closure : hideMissionInspector@19157
    this.missionTarget.onOut = this.hideMissionInspector;
  }

  function set_playerPosAlpha(_: Float): Float {
    this.playerPos.alpha = a;
    // syncVisibility@19158
    this.syncVisibility();
    return this.playerPos.alpha;
  }

  function set_missionTargetAlpha(_: Float): Float {
    this.missionTarget.alpha = a;
    // set_visible@3102
    // syncVisibility@19158
    this.syncVisibility();
    return this.missionTarget.alpha;
  }

  function showMissionInspector() {
    if (this.missionTarget.visible) {
      // toggleMissionInspector@19070
      this.body.galaxyMap.toggleMissionInspector(this.body, true);
    }
  }

  function hideMissionInspector() {
    if (this.missionTarget.visible) {
      // toggleMissionInspector@19070
      this.body.galaxyMap.toggleMissionInspector(this.body, false);
    }
  }

  function syncVisibility() {
    if (this.missionTarget.alpha <= 0) {
    }
    if (this.playerPos.alpha <= 0) {
    }
    // set_visible@3102
  }
}

class ui.win.menu.galaxy.GalaxyHoverHud extends ui.comp.Hud {
  var body: ui.win.menu.galaxy.GalaxyBody;
  var g: h2d.Graphics;
  var initialized: Bool;
  var onUpdate: Function;
  var cont: h2d.Flow;
  static var ref: domkit.CompGalaxyHoverHud;

  static function __constructor__(body: ui.win.menu.galaxy.GalaxyHoverHud, obj: ui.win.menu.galaxy.GalaxyBody, ui: h3d.scene.Object, color: ui.BaseUI, _: other) {
    this.initialized = false;
    // __constructor__@11063
    __constructor__(this, obj, ui);
    this.body = body;
    this.verticalAlign = [unknown enum variant];
    this.horizontalAlign = [unknown enum variant];
    this.cont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-hover-hud", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-hover-hud", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp1 = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cont"});
    this.cont = tmp1.obj;
    // check@14
    var star = if (ui.win.menu.galaxy.$GalaxyStar.check(body)) {
      body;
    } else {
      null;
    };
    var size = 0;
    if (star != null) {
      var scale = star.star.scaleX;
      size = scale * 100 * $Const.GalaxyMap_StarHoverScale;
      if ($Const.GalaxyMap_StarHoverMinSize > size) {
        size = $Const.GalaxyMap_StarHoverMinSize;
      } else {
        if (size > $Const.GalaxyMap_StarHoverMaxSize) {
          size = $Const.GalaxyMap_StarHoverMaxSize;
        }
      }
    } else {
      var cam = body.galaxyMap.scene.scene.s3d.camera;
      // getAbsPos@3919
      // math_sqrt@15808
      var dist = math_sqrt(cam.pos.x - obj.getAbsPos()._41 * cam.pos.x - obj.getAbsPos()._41 + cam.pos.y - obj.getAbsPos()._42 * cam.pos.y - obj.getAbsPos()._42 + cam.pos.z - obj.getAbsPos()._43 * cam.pos.z - obj.getAbsPos()._43) * $Const.DISTANCE_TO_NANOPARSEC;
      var scaleOffset = 450 / dist;
      scale = body.obj.scaleX * scaleOffset;
      var bodyScale = $Const.GalaxyMap_PlanetHoverScale;
      // check@14
      if (ent.b.$Station.check(body.sp)) {
      }
      if (null != null) {
        bodyScale = $Const.GalaxyMap_StationHoverScale;
      } else {
        // check@14
        if (ent.$Planet.check(body.sp)) {
        }
        if (null != null) {
        }
        if (null) {
          bodyScale = $Const.GalaxyMap_AsteroidHoverScale;
        }
      }
      size = scale * 100 * bodyScale;
    }
    var screenRatio = $Game._inst.s2d.height / 1080;
    size = size * screenRatio;
    this.cont.posChanged = true;
    this.cont.x = size >> 1;
    this.cont.posChanged = true;
    this.cont.y = size >> 1;
    var color2 = if (color != null) {
      color;
    } else {
      16777215;
    };
    this.g = new h2d.Graphics@1092(this.cont);
    this.g.smooth = true;
    // beginFill@11089
    this.g.beginFill(color2, null);
    var startAngle = 0.15707963267948966;
    // drawPieInner@11101
    drawPieInner(this.g, 0, 0, size, size - 2, startAngle, 1.2566370614359172, null);
    // drawPieInner@11101
    drawPieInner(this.g, 0, 0, size, size - 2, startAngle + 1.5707963267948966, 1.2566370614359172, null);
    // drawPieInner@11101
    drawPieInner(this.g, 0, 0, size, size - 2, startAngle + 3.141592653589793, 1.2566370614359172, null);
    // drawPieInner@11101
    drawPieInner(this.g, 0, 0, size, size - 2, startAngle + 4.71238898038469, 1.2566370614359172, null);
    this.g.alpha = 0;
    // closure : fadeIn@19149
    this.onUpdate = this.fadeIn;
  }

  function update(_: Float) {
    if (!this.initialized) {
      this.initialized = true;
      return;
    }
    if (this.onUpdate != null) {
      this.onUpdate(dt);
    }
  }

  function fadeIn(_: Float) {
    if (this.g.alpha == 1) {
      this.onUpdate = null;
      return;
    }
    this.g.alpha = this.g.alpha + 1 - this.g.alpha * dt * 30;
    this.g.alpha = 1;
    this.g.posChanged = true;
    this.g.scaleX = 1 + 0.5 * 1 - this.g.alpha;
    this.g.posChanged = true;
    this.g.scaleY = 1 + 0.5 * 1 - this.g.alpha;
    this.g.posChanged = true;
    this.g.rotation = -0.9424777960769379 * 1 - this.g.alpha;
  }

  function fadeOut(_: Float) {
    if (this.g.alpha == 0) {
      this.onUpdate = null;
      if (this.parent != null) {
        this.parent.visible(this);
      }
      return;
    }
    this.g.alpha = this.g.alpha - dt * 10;
    this.g.alpha = 0;
    this.g.posChanged = true;
    this.g.scaleX = 1 + 0.5 * 1 - this.g.alpha;
    this.g.posChanged = true;
    this.g.scaleY = 1 + 0.5 * 1 - this.g.alpha;
    this.g.posChanged = true;
    this.g.rotation = -0.9424777960769379 * 1 - this.g.alpha;
  }

  function stopFx() {
    // closure : fadeOut@19150
    this.onUpdate = this.fadeOut;
  }
}

class ui.win.menu.galaxy.GalaxyStar extends ui.win.menu.galaxy.GalaxyBody {
  var star: h3d.scene.Object;

  static function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyStar, sp: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    // __constructor__@19167
    __constructor__(this, galaxyMap, sp);
  }

  function rebuild() {
    // rebuild@19132
    this.rebuild();
    // set_cursor@3994
    this.star = this.obj.cullingCollider("FXRoot");
  }

  function updatePosition() {
    var gscale = $Const.GalaxyGlobalScale;
    if (this.obj.x != this.sp.x * gscale) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.x = this.sp.x * gscale;
    if (this.obj.y != this.sp.y * gscale) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.y = this.sp.y * gscale;
    if (this.obj.z != this.sp.z * gscale) {
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
    this.obj.z = this.sp.z * gscale;
  }

  function getInteractCollider(): h3d.col.Sphere {
    return new h3d.col.Sphere@953(0, 0, 0, 100000);
  }

  function getRadius(): Float {
    if (this.sp.inf.props.starSize != null) {
    }
    return $Const.GalaxyStarScale * 1;
  }

  function getModel(): h3d.scene.Object {
    var inf = this.sp.inf;
    // get_star@1168
    var star = if (get_star(inf.props) != null) {
      get_star(inf.props);
    } else {
      // get@532
      $Data.planetGen.byId.get("DefaultStar");
    };
    if (star.files.length <= star.files.length - 1) {
    }
    var file = star.files.array[star.files.length - 1].file;
    // load@14468
    // toPrefab@11790
    // loadPrefab@13681
    var obj = $Game._inst.cache.loadPrefab(load(file).toPrefab(), null, null);
    obj.name = this.sp.<field86>();
    return obj;
  }

  function canInspect(): Bool {
    // canInspect@19140
    if (!this.canInspect()) {
      return false;
    }
    if (this.galaxyMap.currentMode == [unknown enum variant]) {
    }
    return false;
  }

  function getLabelIcon(): other {
    // get@532
    return $Data.icon.byId.get("StarLabelIcon").icon;
  }

  function isVisible(_: other): Bool {
    switch (mode.constructorIndex) {
      case 0:
        // isSystemVisible@19062
        return this.galaxyMap.isSystemVisible(this.sp);
        var s = mode.0;
        if (s == this.sp) {
        }
        return false;
        return false;
    }
    return false;
  }

  function initHud() {
    // initHud@19135
    this.initHud();
    if (this.gbHud != null) {
      if (this.gbHud.parent != null) {
        this.gbHud.parent.visible(this.gbHud);
      }
    }
    this.gbHud = new ui.win.menu.galaxy.DetailedGalaxyBodyHud@14285(this, this.hud);
    // addClass@3794
    this.gbHud.colWidth().dom.addClass("star");
  }

  function starScale(_: Float) {
    var rnd = new hxd.Rand@940(this.sp.__uid);
    rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
    rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    scale = scale * 1 + rnd.seed << 16 + rnd.seed2 % 10007 / 10007 * 0.5;
    if (this.star.scaleX != scale) {
      if (true) {
        this.star.flags = this.star.flags || 1;
      } else {
        this.star.flags = this.star.flags && 1 ^ -1;
      }
      if (true) {
        if (this.star.flags && 131072 != 0) {
          this.star.flags = this.star.flags || 262144;
        }
      }
    }
    this.star.scaleX = scale;
    if (this.star.scaleY != scale) {
      if (true) {
        this.star.flags = this.star.flags || 1;
      } else {
        this.star.flags = this.star.flags && 1 ^ -1;
      }
      if (true) {
        if (this.star.flags && 131072 != 0) {
          this.star.flags = this.star.flags || 262144;
        }
      }
    }
    this.star.scaleY = scale;
    if (this.star.scaleZ != scale) {
      if (true) {
        this.star.flags = this.star.flags || 1;
      } else {
        this.star.flags = this.star.flags && 1 ^ -1;
      }
      if (true) {
        if (this.star.flags && 131072 != 0) {
          this.star.flags = this.star.flags || 262144;
        }
      }
    }
    this.star.scaleZ = scale;
    if (true) {
      this.star.flags = this.star.flags || 1;
    } else {
      this.star.flags = this.star.flags && 1 ^ -1;
    }
    if (true) {
      if (this.star.flags && 131072 != 0) {
        this.star.flags = this.star.flags || 262144;
      }
    }
  }
}

class ui.win.menu.galaxy.GalaxyPlayer extends ui.win.menu.galaxy.GalaxyBody {
  var bodyHud: ui.win.menu.galaxy.PlayerGalaxyBodyHud;

  static function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyPlayer, ship: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    // __constructor__@19167
    __constructor__(this, galaxyMap, ship);
  }

  function get_ship(): ent.Ship {
    // check@14
    if (ent.$Ship.check(this.sp)) {
    }
    return null;
  }

  function get_persona(): ent.Persona {
    // check@14
    if (ent.$Persona.check(this.sp)) {
    }
    return null;
  }

  function initHud() {
    // initHud@19135
    this.initHud();
    if (this.gbHud != null) {
      if (this.gbHud.parent != null) {
        this.gbHud.parent.visible(this.gbHud);
      }
    }
    this.bodyHud = new ui.win.menu.galaxy.PlayerGalaxyBodyHud@15526(this.hud);
  }

  function rebuild() {
    // rebuild@19132
    this.rebuild();
    // set_cursor@3994
  }

  function getModel(): h3d.scene.Object {
    var obj = new h3d.scene.Object@653(null);
    obj.name = this.sp.<field86>();
    return obj;
  }

  function getName(): <none> {
    return $Texts.ship_ship;
  }

  function canInspect(): Bool {
    return false;
  }

  function update(_: Float) {
    // update@19130
    this.update(dt);
    // updatePosition@23764
    this.updatePosition();
    // check@14
    if (ent.$Ship.check(this.sp)) {
    }
    if (null == null) {
      return;
    }
    switch (this.galaxyMap.currentMode.constructorIndex) {
      case 0:
        // check@14
        if (ent.$Ship.check(this.sp)) {
        }
        // isOuterSpace@9112
        if (null.isOuterSpace(null)) {
          // syncRotationWithShip@23763
          this.syncRotationWithShip();
        }
      case 1:
        // syncRotationWithShip@23763
        this.syncRotationWithShip();
    }
  }

  function syncRotationWithShip() {
    // check@14
    if (ent.$Ship.check(this.sp)) {
    }
    var rot = new h3d.Quat@656(null, null, null, null);
    rot = new h3d.Quat@656(new h3d.VectorImpl@664(null.rotateX, null.rotateY, null.rotateZ), new h3d.VectorImpl@664(null.rotateUpX, null.rotateUpY, null.rotateUpZ));
    if (null.tiltX == 0) {
    }
    if (null.tiltY != 0) {
      // multiply@4352
      rot.multiply(rot, new h3d.Quat@656(null.tiltX, null.tiltY, 0));
    }
    // setRotationQuat@3953
    this.obj.setRotationQuat(rot);
    // toEuler@4353
    this.bodyHud.ico.image.posChanged = true;
    this.bodyHud.ico.image.rotation = rot.toEuler().z;
  }

  function updatePosition() {
    // check@14
    if (ent.$Ship.check(this.sp)) {
    }
    if (null != null) {
      // isOuterSpace@9112
    }
    if (null) {
      var gscale = $Const.GalaxyGlobalScale;
      // check@14
      if (ent.$Ship.check(this.sp)) {
      }
      // isOfType@387
      if (isOfType(null, ent.$System)) {
      }
      var pos.x = new h3d.VectorImpl@664(null.x + null.rotateZ().x, null.y + null.rotateZ().y, null.z + null.rotateZ().z).x * gscale;
      var pos.y = new h3d.VectorImpl@664(null.x + null.rotateZ().x, null.y + null.rotateZ().y, null.z + null.rotateZ().z).y * gscale;
      var pos.z = new h3d.VectorImpl@664(null.x + null.rotateZ().x, null.y + null.rotateZ().y, null.z + null.rotateZ().z).z * gscale;
      if (this.obj.x != pos.x) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.x = pos.x;
      if (this.obj.y != pos.y) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.y = pos.y;
      if (this.obj.z != pos.z) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.z = pos.z;
    } else {
      // updatePosition@19134
      this.updatePosition();
    }
  }
}

class ui.win.menu.galaxy.GalaxyPlanet extends ui.win.menu.galaxy.GalaxyBody {

  static function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyPlanet, sp: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    // __constructor__@19167
    __constructor__(this, galaxyMap, sp);
  }

  function rebuild() {
    // rebuild@19132
    this.rebuild();
    // check@14
    var planetObject = if (prefab.planet.$PlanetObject.check(this.obj)) {
      this.obj;
    } else {
      null;
    };
    if (planetObject == null) {
      return;
    }
    planetObject.forcedFlatten = true;
    planetObject.clampDepth = 0;
    // updateDepth@7339
    planetObject.updateDepth();
  }

  function setAlpha(_: Float) {
    // check@14
    var planetObject = if (prefab.planet.$PlanetObject.check(this.obj)) {
      this.obj;
    } else {
      null;
    };
    if (planetObject != null) {
      planetObject.flags = planetObject.flags && 2 ^ -1;
      // setAlpha@7407
      planetObject.setAlpha(alpha);
      // setAlpha@19133
      this.setAlpha(alpha);
      return;
    }
    // setAlpha@19133
    this.setAlpha(alpha);
  }

  function getRadius(): Float {
    // check@14
    var planet = if (ent.$Planet.check(this.sp)) {
      this.sp;
    } else {
      null;
    };
    // getSize@7218
    if (planet.<field92>()) {
    }
    var size = planet.getSize() * $Const.GalaxyPlanetScale;
    var rnd = new hxd.Rand@940(this.sp.__uid);
    rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
    rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    size = size * 1 + rnd.seed << 16 + rnd.seed2 % 10007 / 10007 * $Const.PlanetSizeGalaxyMapVariation;
    return size;
  }

  function getModel(): h3d.scene.Object {
    // check@14
    var planet = if (ent.$Planet.check(this.sp)) {
      this.sp;
    } else {
      null;
    };
    if (planet.<field92>()) {
      // check@14
      if (ent.$Asteroid.check(planet)) {
      }
      // getMapObject@22575
      return null.getMapObject();
    }
    var r = planet.data();
    // loadPrefab@13681
    return $Game._inst.cache.loadPrefab(r.<field1>(hrt.prefab.$Resource), null, null);
  }

  function getLabelIcon(): other {
    // check@14
    if (ent.$Planet.check(this.sp)) {
    }
    if (null.planetObj == null) {
    }
    // get@532
    return $Data.icon.byId.get("PlanetLabelIcon").icon;
  }

  function isVisible(_: other): Bool {
    switch (mode.constructorIndex) {
      case 0:
        return false;
        var s = mode.0;
        // contains@73
        return s.planets.array.contains(this.sp);
        var p = mode.0;
        if (p == this.sp) {
        }
        return false;
    }
    return false;
  }

  function initHud() {
    // initHud@19135
    this.initHud();
    if (this.gbHud != null) {
      if (this.gbHud.parent != null) {
        this.gbHud.parent.visible(this.gbHud);
      }
    }
    this.gbHud = new ui.win.menu.galaxy.DetailedGalaxyBodyHud@14285(this, this.hud);
    // addClass@3794
    this.gbHud.colWidth().dom.addClass("star");
  }
}

class ui.win.menu.galaxy.GalaxyBuilding extends ui.win.menu.galaxy.GalaxyBody {

  static function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyBuilding, sp: ui.win.menu.galaxy.Galaxy, _: ent.SpaceObject) {
    // __constructor__@19167
    __constructor__(this, galaxyMap, sp);
  }

  function getModel(): h3d.scene.Object {
    // check@14
    var building = if (ent.$Building.check(this.sp)) {
      this.sp;
    } else {
      null;
    };
    if (building.inf.visual.mapModel != null) {
    }
    // load@14468
    // toPrefab@11790
    // loadPrefab@13681
    var obj = $Game._inst.cache.loadPrefab(load(building.inf.visual.model).toPrefab(), null, null);
    obj.name = this.sp.<field86>();
    return obj;
  }

  function rebuild() {
    // rebuild@19132
    this.rebuild();
    // set_cursor@3994
  }

  function isVisible(_: other): Bool {
    switch (mode.constructorIndex) {
      case 0:
        return false;
        var s = mode.0;
        // contains@73
        return s.buildings.array.contains(this.sp);
        return false;
    }
    return false;
  }

  function initHud() {
    // initHud@19135
    this.initHud();
    if (this.gbHud != null) {
      if (this.gbHud.parent != null) {
        this.gbHud.parent.visible(this.gbHud);
      }
    }
    this.gbHud = new ui.win.menu.galaxy.DetailedGalaxyBodyHud@14285(this, this.hud);
  }
}

static function <none>(_: Function, _: st.ItemBase): Bool {
  return reg0(reg1);
}

static function <none>(b: ui.win.menu.galaxy.GalaxyBody): Bool {
  // isOfType@387
  return isOfType(b, ui.win.menu.galaxy.$GalaxyStar);
}

static function <none>(_: ui.win.menu.galaxy.Galaxy) {
  // showPath@19099
  reg0.showPath(reg0.lastShip.pathToTargetSystem);
}

static function <none>(_: ui.win.menu.galaxy.Galaxy) {
  // updateBackgrounds@19056
  reg0.updateBackgrounds();
}

static function <none>(_: other) {
  // get_game@8357
  // isDown@4951
  var leftHeld = reg0.1.get_game().isDown("Left");
  // get_game@8357
  // isDown@4951
  var rightHeld = reg0.1.get_game().isDown("Right");
  // get_game@8357
  // isDown@4951
  var upHeld = reg0.1.get_game().isDown("Forward");
  // get_game@8357
  // isDown@4951
  var downHeld = reg0.1.get_game().isDown("Backward");
  var dx = 0;
  var dy = 0;
  if (leftHeld) {
    dx--;
  }
  if (rightHeld) {
    dx++;
  }
  if (upHeld) {
    dy++;
  }
  if (downHeld) {
    dy--;
  }
  if (dx == 0) {
  }
  var pressed = if (dy == 0) {
    false;
  } else {
    true;
  };
  if (pressed) {
    // getCameraDistance@19086
    // math_tan@16703
    var speed = reg0.1.getCameraDistance() * math_tan(reg0.1.scene.scene.s3d.camera.fovY / 180 * 3.141592653589793 / 2) * $Const.GalaxyCameraMoveSpeed;
    // cameraPan@19082
    reg0.1.cameraPan(dx * speed * reg0.0, dy * speed * reg0.0);
  }
}

// <failed to decompile function <none>@23772>

static function <none>(_: other) {
  if (reg0.1.transitionUpdate != null) {
    reg0.1.transitionUpdate(1);
  }
  reg0.1.transitionUpdate = null;
  reg0.1.currentTransitionTime = reg0.1.transitionDuration;
  reg0.0();
}

static function <none>(t: Float) {}

static function <none>() {}

static function <none>(t: ui.win.menu.galaxy.Galaxy, _: Float) {
  while (t.bodies.length > 0) {
    if (t.bodies.length <= 0) {
      var b = null;
    }
    b = t.bodies.array[0];
    0++;
    // isOfType@387
    if (!isOfType(b, ui.win.menu.galaxy.$GalaxyStar)) {
      // outQuint@19074
      b.gbHud(1 - t.outQuint(reg1 * 2));
    }
    // inQuint@19075
    b.gbHud.iconsAlpha = t.inQuint(reg1 * 2);
    if (t.lastShip.cinematicSystem != null) {
    }
    if (t.lastShip.currentSystem == b.sp) {
      // isOuterSpace@9112
      if (!t.lastShip.isOuterSpace(null)) {
        // inQuint@19075
      }
    }
    // set_playerPosAlpha@19154
    while (t.missions.length > 0) {
      if (t.missions.length <= 0) {
      }
      0++;
      if (t.missions.array[0].target != null) {
      }
      if (null == b.sp) {
        break;
      }
    }
    if (true) {
      // inQuint@19075
    }
    // set_missionTargetAlpha@19155
  }
}

static function <none>(_: ui.win.menu.galaxy.Galaxy) {
  while (reg0.bodies.length > 0) {
    if (reg0.bodies.length <= 0) {
      var b = null;
    }
    b = reg0.bodies.array[0];
    0++;
    // check@14
    if (ui.win.menu.galaxy.$GalaxyStar.check(b)) {
      var galaxyStar = b;
    }
    galaxyStar = null;
    if (galaxyStar != null) {
      // isSystemVisible@19062
      if (reg0.isSystemVisible(galaxyStar.sp)) {
        galaxyStar.obj.flags = galaxyStar.obj.flags || 2;
      }
      galaxyStar.obj.flags = galaxyStar.obj.flags && 2 ^ -1;
      // set_visible@3102
    }
  }
  reg0.galaxyOverlay = new ui.win.menu.galaxy.GalaxyOverlay@11769(reg0, reg0.mapOverlay);
  if (reg0.listTargetModes != null) {
  }
  if (reg0.listTargetModes.length > 0) {
    var next = if (reg0.listTargetModes.length <= 0) {
      null;
    } else {
      reg0.listTargetModes.array[0];
    };
    // remove@74
    // changeMode@19065
    reg0.changeMode(next, false);
  } else {
    if (reg0.targetSpaceObject != null) {
      // zoomOn@19058
      reg0.zoomOn(reg0.targetSpaceObject, null);
      reg0.targetSpaceObject = null;
    }
  }
}

static function <none>(t: other, _: Float) {
  switch (t.0.constructorIndex) {
    case 0:
      while (t.1.bodies.length > 0) {
        if (t.1.bodies.length <= 0) {
          var b = null;
        }
        b = t.1.bodies.array[0];
        0++;
        // isOfType@387
        if (!isOfType(b, ui.win.menu.galaxy.$GalaxyStar)) {
          // inQuint@19075
          b.gbHud(t.1.inQuint(reg1));
        }
        // outQuint@19074
        b.gbHud.iconsAlpha = 1 - t.1.outQuint(reg1);
      }
    case 2:
      var planet = t.0.0;
      // getGalaxyBody@19052
      var planetBody = t.1.getGalaxyBody(planet);
      // getRotationQuat@3952
      var q = new h3d.Quat@656(planetBody.obj.getRotationQuat().x, planetBody.obj.getRotationQuat().y, planetBody.obj.getRotationQuat().z, planetBody.obj.getRotationQuat().w);
      q = new h3d.Quat@656();
      // setRotationQuat@3953
      planetBody.obj.setRotationQuat(q);
      while (t.1.bodies.length > 0) {
        if (t.1.bodies.length <= 0) {
          b = null;
        }
        b = t.1.bodies.array[0];
        0++;
        if (b == planetBody) {
          // inQuint@19075
          b.hud.alpha = t.1.inQuint(reg1);
          continue;
        }
        // inQuint@19075
        b.gbHud(t.1.inQuint(reg1));
      }
  }
  while (t.1.bodies.length > 0) {
    if (t.1.bodies.length <= 0) {
      b = null;
    }
    b = t.1.bodies.array[0];
    0++;
    // check@14
    if (ent.b.$Station.check(b.sp)) {
      var station = b.sp;
    }
    station = null;
    if (station != null) {
      if (t.1.lastShip.status.constructorIndex == 1) {
        b = t.1.lastShip.status.0;
        var dockingAccess = t.1.lastShip.status.1;
        if (b == station) {
          var inStation = true;
        }
        inStation = false;
      }
      inStation = false;
    }
    inStation = false;
    if (t.1.lastShip.planet != b.sp) {
    }
    if (inStation) {
      // isOuterSpace@9112
      if (!t.1.lastShip.isOuterSpace(null)) {
        // inQuint@19075
      }
    }
    // set_playerPosAlpha@19154
    while (t.1.missions.length > 0) {
      if (t.1.missions.length <= 0) {
      }
      0++;
      if (t.1.missions.array[0].target == b.sp) {
        break;
      }
    }
    if (true) {
      // inQuint@19075
    }
    // set_missionTargetAlpha@19155
    // check@14
    if (ent.$Planet.check(b.sp)) {
    }
    if (null != null) {
    }
    if (null) {
      if (b.obj.cullingCollider("FarFog") != null) {
        // setAlpha@22560
        setAlpha(b.obj.cullingCollider("FarFog"), reg1, null);
      }
    }
  }
}

static function <none>(_: other) {
  reg0.0.systemOverlay = new ui.win.menu.galaxy.SolarSystemOverlay@11767(reg0.1, reg0.0, reg0.0.mapOverlay);
  while (reg0.0.bodies.length > 0) {
    if (reg0.0.bodies.length <= 0) {
      var b = null;
    }
    b = reg0.0.bodies.array[0];
    0++;
    // isOfType@387
    if (isOfType(b, ui.win.menu.galaxy.$GalaxyStar)) {
      // set_cursor@3994
    }
    // isKnown@19142
    if (b.isKnown()) {
    }
    // set_cursor@3994
  }
  if (reg0.0.listTargetModes != null) {
  }
  if (reg0.0.listTargetModes.length > 0) {
    var next = if (reg0.0.listTargetModes.length <= 0) {
      null;
    } else {
      reg0.0.listTargetModes.array[0];
    };
    // remove@74
    // changeMode@19065
    reg0.0.changeMode(next, false);
  } else {
    if (reg0.0.targetSpaceObject != null) {
      // zoomOn@19058
      reg0.0.zoomOn(reg0.0.targetSpaceObject, null);
      reg0.0.targetSpaceObject = null;
    }
  }
}

static function <none>(t: other, _: Float) {
  // inOutCubic@19073
  // setRotation@3948
  t.2.obj.setRotation(0, 0, t.0.inOutCubic(reg1) * t.3);
  // check@14
  if (ent.$Planet.check(t.2.sp)) {
  }
  if (null != null) {
  }
  if (null) {
    if (t.2.obj.cullingCollider("FarFog") != null) {
      // setAlpha@22560
      setAlpha(t.2.obj.cullingCollider("FarFog"), 1 - reg1, null);
    }
  }
  while (t.0.bodies.length > 0) {
    if (t.0.bodies.length <= 0) {
      var b = null;
    }
    b = t.0.bodies.array[0];
    0++;
    if (b.sp == t.1) {
      // set_cursor@3994
    }
    if (b == t.2) {
      // outQuint@19074
      b.hud.alpha = 1 - t.0.outQuint(reg1);
      if (t.0.lastShip.planet == b.sp) {
        // outQuint@19074
        // set_playerPosAlpha@19154
      }
      while (t.0.missions.length > 0) {
        if (t.0.missions.length <= 0) {
        }
        0++;
        if (t.0.missions.array[0].target == b.sp) {
          break;
        }
      }
      if (true) {
        // outQuint@19074
        // set_missionTargetAlpha@19155
      }
      continue;
    }
    // outQuint@19074
    b.gbHud(1 - t.0.outQuint(reg1));
  }
}

static function <none>(_: other) {
  reg0.0.currentPlanetBody = reg0.1;
  while (reg0.0.bodies.length > 0) {
    if (reg0.0.bodies.length <= 0) {
      var b = null;
    }
    b = reg0.0.bodies.array[0];
    0++;
    // set_visible@3102
    // set_playerPosAlpha@19154
    // set_missionTargetAlpha@19155
  }
  reg0.0.planetOverlay = new ui.win.menu.galaxy.PlanetOverlay@11765(reg0.1, reg0.0, reg0.0.mapOverlay);
  if (reg0.0.listTargetModes != null) {
  }
  if (reg0.0.listTargetModes.length > 0) {
    var next = if (reg0.0.listTargetModes.length <= 0) {
      null;
    } else {
      reg0.0.listTargetModes.array[0];
    };
    // remove@74
    // changeMode@19065
    reg0.0.changeMode(next, false);
  } else {
    if (reg0.0.targetSpaceObject != null) {
      // zoomOn@19058
      reg0.0.zoomOn(reg0.0.targetSpaceObject, null);
      reg0.0.targetSpaceObject = null;
    }
  }
}

static function <none>(_: ui.win.menu.galaxy.Galaxy) {
  if (reg0.hoveredBody != null) {
    // isOfType@387
    if (isOfType(reg0.hoveredBody, ui.win.menu.galaxy.$GalaxyStar)) {
      var obj = reg0.hoveredBody.sp;
      // get_game@8357
      // isDiscovered@11312
      if (!reg0.get_game().me.progress.isDiscovered(obj)) {
        return;
      }
      var sys = obj;
      // changeMode@19065
      reg0.changeMode(SOLAR_SYSTEM(sys), null);
    }
  }
}

static function <none>() {}

static function <none>(_: ui.win.menu.galaxy.Galaxy) {
  if (reg0.hoveredBody != null) {
    // isOfType@387
    if (isOfType(reg0.hoveredBody, ui.win.menu.galaxy.$GalaxyPlanet)) {
      var obj = reg0.hoveredBody.sp;
      // get_game@8357
      // isDiscovered@11312
      if (!reg0.get_game().me.progress.isDiscovered(obj)) {
        return;
      }
      var planet = obj;
      // changeMode@19065
      reg0.changeMode(PLANET(planet), null);
    }
  }
}

static function <none>(_: ui.win.menu.galaxy.Galaxy) {
  // changeMode@19065
  reg0.changeMode([unknown enum variant], null);
}

static function <none>(b: ui.win.menu.galaxy.GalaxyBody): Bool {
  // isOfType@387
  return isOfType(b, ui.win.menu.galaxy.$GalaxyStar);
}

static function <none>(e: other, _: hxd.Event) {
  if (!reg1.cancel) {
    if (e.1.galaxyOverlay != null) {
      // showSegmentInspector@19184
      e.1.galaxyOverlay.showSegmentInspector(e.0);
    }
  }
}

static function <none>(e: ui.win.menu.galaxy.Galaxy, _: hxd.Event) {
  if (e.galaxyOverlay != null) {
    // hideSegmentInspector@19185
    e.galaxyOverlay.hideSegmentInspector();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.GalaxyBackground {
  return new ui.win.menu.galaxy.GalaxyBackground@15536(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: hxd.Event) {
  reg0(reg1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.SectorHud {
  return new ui.win.menu.galaxy.SectorHud@15591(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

