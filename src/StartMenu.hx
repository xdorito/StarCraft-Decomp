// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $StartMenu extends hl.Class {
  var START_MEM_STATS: other;

  dynamic function __constructor__() {
    // __constructor__@2510
    __constructor__(this);
    initQualityPrefs();
    // applyWindowChanges@14404
    applyWindowChanges(this);
  }
}

class StartMenu extends hxd.App {
  var ui: ui.BaseUI;
  var cache: h3d.prim.ModelCache;
  var ambiance: rfx.AmbianceManager;
  static var START_MEM_STATS: other;

  static function __constructor__(_: StartMenu) {
    // __constructor__@2510
    __constructor__(this);
    initQualityPrefs();
    // applyWindowChanges@14404
    applyWindowChanges(this);
  }

  function init() {
    var renderer = new gfx.Renderer@10392();
    // set_renderer@3967
    if ($StartMenu.START_MEM_STATS == null) {
      // stats@2687
      $StartMenu.START_MEM_STATS = this.engine.mem.stats(true);
    }
    // initSpacecraftGlobals@14517
    renderer.initSpacecraftGlobals();
    this.ui = new ui.BaseUI@2216(this.s2d);
    this.cache = new h3d.prim.ModelCache@2279();
    // loadCache@11798
    var pre = get_loader().loadCache("prefabs/mainmenu/Mainmenubackground.prefab", hrt.prefab.$Resource);
    // loadPrefab@13681
    // getMaterials@3899
    while (this.s3d.getMaterials(null, null).length > 0) {
      if (this.s3d.getMaterials(null, null).length <= 0) {
        var m = null;
      }
      m = this.s3d.getMaterials(null, null).array[0];
      0++;
      // set_staticShadows@4573
    }
    // get@4782
    // applyTo@13370
    pre.reloadedVersion().get(hrt.prefab.l3d.$Camera, null).applyTo(this.s3d.camera);
    this.ambiance = new rfx.AmbianceManager@2340(this.s3d);
    // loadCache@11798
    // setAmbiance@13121
    this.ambiance.setAmbiance(get_loader().loadCache("prefabs/lighting/MainMenu.prefab", hrt.prefab.$Resource), null);
    var menu = new ui.win.menu.MainMenu@10868(this);
    // computeStatic@3978
    this.s3d.computeStatic();
    // set@533
    new haxe.ds.StringMap@137().set("State", "MainMenu");
    // setParams@8257
    shiro.audio.$Audio.MUSIC.setParams(new haxe.ds.StringMap@137());
  }

  function onResize() {
    if (this.ui != null) {
      // onResize@13710
      this.ui.onResize();
    }
  }

  function update(_: Float) {
    // update@2524
    this.update(dt);
    this.ui.s2d(dt);
    // update@15810
    update(dt);
  }

  function dispose() {
    // dispose@2520
    this.dispose();
    // dispose@13684
    this.ui.dispose();
    // dispose@13671
    this.cache.dispose();
  }
}

