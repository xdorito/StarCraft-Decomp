// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.GlobalHuds extends ui.Window {
  var previewDropWeight: Float;
  var incomingHeat: Float;
  var temperatureContainer: h2d.Flow;
  var temperatureIcon: ui.comp.Icon;
  var temperatureValue: ui.comp.Attribute;
  var temperatureProtect: h2d.Flow;
  var temperatureEquip: ui.comp.ItemIcon;
  var temperatureProtValue: ui.comp.FmtText;
  var sector: ui.comp.FmtText;
  var where: h2d.Flow;
  var locationTxt: ui.comp.FmtText;
  var resInfos: ui.win.ship.ResourcesInfos;
  var target: h2d.Flow;
  var targetTxt: ui.comp.FmtText;
  var radioactivityContainer: h2d.Flow;
  var radioactivityComp: ui.comp.Attribute;
  var radioactivityProtect: h2d.Flow;
  var radioactivityEquip: ui.comp.ItemIcon;
  var radioactivityProtValue: ui.comp.FmtText;
  var asteroidContainer: h2d.Flow;
  var serverMessage: h2d.Flow;
  var serverMessageText: ui.comp.FmtText;
  var hazardWidget: ui.win.ship.HazardWidget;
  var heatWidget: ui.win.ship.HeatWidget;
  var crushing: h2d.Flow;
  var crushingWidget: ui.comp.ProgressBar;
  var pressureVal: ui.comp.FmtText;
  var fps: ui.comp.FmtText;
  var center: h2d.Flow;
  var targetPoint: h2d.Bitmap;
  var crosshair: h2d.Bitmap;
  var interactProgress: ui.comp.RadialFillIcon;
  var ftlGroup: h2d.Flow;
  var ftlSight: ui.comp.FxUi;
  var ftlUsage: h2d.Flow;
  var ftlUsageProgress: ui.comp.ProgressBar;
  var ftlChargeProgress: ui.comp.FmtText;
  var ftlKeyHint: ui.comp.FmtText;
  var interact: h2d.Flow;
  var interactKey: ui.comp.FmtText;
  var interactText: ui.comp.FmtText;
  var interactDetails: ui.comp.FmtText;
  var interactError: ui.comp.FmtText;
  var teleportGroup: h2d.Flow;
  var teleportInfo: ui.comp.FmtText;
  var sendFeedback: ui.comp.Button;
  var storageGroup: h2d.Flow;
  var storage: ui.comp.FmtText;
  var storeGauge: ui.comp.ProgressBar;
  var credits: ui.comp.FmtText;
  var missionCount: ui.comp.FmtText;
  var chatHud: ui.win.ChatHud;
  static var ref: domkit.CompGlobalHuds;

  static function __constructor__(_: ui.win.GlobalHuds) {
    this.incomingHeat = 0;
    this.previewDropWeight = 0;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    this.name = "GlobalHuds";
    // init@10236
    this.init();
    this.temperatureContainer = null;
    this.temperatureIcon = null;
    this.temperatureValue = null;
    this.temperatureProtect = null;
    this.temperatureEquip = null;
    this.temperatureProtValue = null;
    this.sector = null;
    this.where = null;
    this.locationTxt = null;
    this.resInfos = null;
    this.target = null;
    this.targetTxt = null;
    this.radioactivityContainer = null;
    this.radioactivityComp = null;
    this.radioactivityProtect = null;
    this.radioactivityEquip = null;
    this.radioactivityProtValue = null;
    this.asteroidContainer = null;
    this.serverMessage = null;
    this.serverMessageText = null;
    this.hazardWidget = null;
    this.heatWidget = null;
    this.crushing = null;
    this.crushingWidget = null;
    this.pressureVal = null;
    this.fps = null;
    this.center = null;
    this.targetPoint = null;
    this.crosshair = null;
    this.interactProgress = null;
    this.ftlGroup = null;
    this.ftlSight = null;
    this.ftlUsage = null;
    this.ftlUsageProgress = null;
    this.ftlChargeProgress = null;
    this.ftlKeyHint = null;
    this.interact = null;
    this.interactKey = null;
    this.interactText = null;
    this.interactDetails = null;
    this.interactError = null;
    this.teleportGroup = null;
    this.teleportInfo = null;
    this.sendFeedback = null;
    this.storageGroup = null;
    this.storage = null;
    this.storeGauge = null;
    this.credits = null;
    this.missionCount = null;
    this.chatHud = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("global-huds", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("global-huds", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "location"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "effects left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "temperature";
    new dynobj@10325()["id"] = "temperatureContainer";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.temperatureContainer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TemperatureNormal";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "temperatureIcon";
    new dynobj@10325()["id"] = "temperatureIcon";
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.temperatureIcon = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Temperature";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "temperatureValue"});
    this.temperatureValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "temperatureProtect";
    new dynobj@10325()["id"] = "temperatureProtect";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.temperatureProtect = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "temperatureEquip"});
    this.temperatureEquip = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "temperatureProtValue"});
    this.temperatureProtValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "place"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "sector"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sector"});
    this.sector = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "where";
    new dynobj@10325()["id"] = "where";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.where = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "locationTxt"});
    this.locationTxt = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("resources-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "resInfos"});
    this.resInfos = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "target";
    new dynobj@10325()["id"] = "target";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.target = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "targetTxt"});
    this.targetTxt = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "oil"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "effects right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "radioactivity";
    new dynobj@10325()["id"] = "radioactivityContainer";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.radioactivityContainer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Radioactivity";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Radioactivity";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "radioactivityComp"});
    this.radioactivityComp = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "radioactivityProtect";
    new dynobj@10325()["id"] = "radioactivityProtect";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.radioactivityProtect = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "radioactivityEquip"});
    this.radioactivityEquip = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "radioactivityProtValue"});
    this.radioactivityProtValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "asteroid";
    new dynobj@10325()["id"] = "asteroidContainer";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.asteroidContainer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "AsteroidLabelIcon";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "serverMessage";
    new dynobj@10325()["id"] = "serverMessage";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.serverMessage = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "serverMessageText"});
    this.serverMessageText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "hazards"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("hazard-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hazardWidget"});
    this.hazardWidget = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("heat-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "heatWidget"});
    this.heatWidget = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "crushing";
    new dynobj@10325()["id"] = "crushing";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.crushing = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "crushing-widget";
    new dynobj@10325()["id"] = "crushing-widget";
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.crushingWidget = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "pressure"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "pressureVal"});
    this.pressureVal = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "fps"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "fps"});
    this.fps = tmp.obj;
    if ($Const.WATERMARK != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "watermark"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "center";
    new dynobj@10325()["id"] = "center";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.center = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "crossGroup"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "targetPoint";
    new dynobj@10325()["id"] = "targetPoint";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.targetPoint = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "crosshair";
    new dynobj@10325()["id"] = "crosshair";
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.crosshair = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    // loadCache@11798
    // toTile@7803
    // center@8465
    alloc_array([missing expr], 2)[1] = get_loader().loadCache("ui/comps/progress/HoldCircularProgress.png", hxd.res.$Image).toTile().center();
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "interactProgress";
    new dynobj@10325()["id"] = "interactProgress";
    // createNew@3842
    tmp = createNew("radial-fill-icon", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.interactProgress = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ftlGroup"});
    this.ftlGroup = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ftl-sight";
    new dynobj@10325()["id"] = "ftl-sight";
    // createNew@3842
    tmp = createNew("fx-ui", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ftlSight = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ftl-usage";
    new dynobj@10325()["id"] = "ftl-usage";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ftlUsage = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ftlUsageProgress"});
    this.ftlUsageProgress = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "ftl-charge-progress";
    new dynobj@10325()["class"] = "ftl-text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ftlChargeProgress = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "ftl-key-hint";
    new dynobj@10325()["class"] = "ftl-text";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.ftlKeyHint = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "interact"});
    this.interact = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "interactKey"});
    this.interactKey = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "interactText"});
    this.interactText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "interactDetails"});
    this.interactDetails = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "interactError"});
    this.interactError = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "teleportGroup"});
    this.teleportGroup = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "teleportInfo"});
    this.teleportInfo = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "colright"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "storage_group";
    new dynobj@10325()["id"] = "storageGroup";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.storageGroup = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Storage";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "storage"});
    this.storage = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small";
    new dynobj@10325()["id"] = "storeGauge";
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.storeGauge = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "credits_group"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Credits";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "credits"});
    this.credits = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "colleft"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "missions"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "missionCount";
    new dynobj@10325()["id"] = "missionCount";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.missionCount = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_game@8357
    // getKeyCode@4949
    // set_text@8414
    // alloc_array@333
    // get_game@8357
    alloc_array([missing expr], 1)[0] = this.get_game().ui.chat;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("chat-hud", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "chatHud"});
    this.chatHud = tmp.obj;
    // setTargetCursor@14028
    this.setTargetCursor(null);
    // setPointCursor@14027
    this.setPointCursor(null);
    // get_game@8357
    // getKeyCode@4949
    // set_text@8414
    // set_visible@3102
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // set_visible@3102
    if (this.fps.visible) {
      var f = fps();
      // fmtPrecision@505
      // set_text@8414
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    var system = if (this.get_game().me.persona.cinematicSystem != null) {
      this.get_game().me.persona.cinematicSystem;
    } else {
      this.get_game().me.persona.currentSystem;
    };
    var shownSystem = system;
    var planet = null;
    var location = null;
    // get_game@8357
    switch (this.get_game().me.persona.location.constructorIndex) {
      case 0:
        // get_game@8357
        if (this.get_game().me.currentShip == null) {
          location = "INVALID LOC";
        } else {
          // get_game@8357
          planet = this.get_game().me.currentShip.planet;
          if (planet == null) {
            // get_game@8357
            // isOuterSpace@9112
            if (this.get_game().me.currentShip.isOuterSpace(null)) {
              // get_game@8357
              // isInFTL@9071
              if (!this.get_game().me.currentShip.isInFTL()) {
                shownSystem = null;
              }
            }
          }
        }
      case 1:
        var st = this.get_game().me.persona.location.0;
        var room = this.get_game().me.persona.location.1;
        // getName@5656
        location = st.getName();
      case 2:
        var p = this.get_game().me.persona.location.0;
        planet = p;
      case 3:
        var b = this.get_game().me.persona.location.0;
        planet = b.planet;
        // getName@9587
        location = b.getName();
    }
    if (location == null) {
      if (planet != null) {
      }
      if (null != null) {
      } else {
        if (shownSystem != null) {
          // getName@5534
        }
      }
      if (null != null) {
      }
      location = null;
    }
    if (location != null) {
    }
    if (location != null) {
      // set_text@8414
    }
    // getName@11646
    // set_text@8414
    // get_game@8357
    var ship = this.get_game().me.currentShip;
    if (ship != null) {
    }
    if (null != null) {
      if (ship.sequence == null) {
      }
    }
    if (ship.targetSystem != null) {
      var path = ship.pathToTargetSystem;
      var navigationFtlCost = 0;
      while (path.length - 1 > 0) {
        var i = 0;
        i++;
        if (path.length <= i) {
          var from = null;
        }
        from = path.array[i];
        if (path.length <= i + 1) {
          var to = null;
        }
        to = path.array[i + 1];
        // getTravelCost@9101
        navigationFtlCost = navigationFtlCost + ship.getTravelCost(from, to);
      }
      if (planet == null) {
        // isOuterSpace@9112
      }
      if (!ship.isOuterSpace(null)) {
      }
      // getName@5534
      // set_text@8414
    }
    // getHud@5399
    var systemHud = shownSystem.getHud(ui.comp.hud.$SpaceObjectHud);
    if (shownSystem == null) {
    }
    if (systemHud == null) {
      // initHud@5532
      shownSystem.initHud(null);
    } else {
      if (shownSystem != null) {
        if (systemHud != null) {
          // removeHud@5401
          shownSystem.removeHud();
        }
      }
    }
    // regularUpdate@14033
    this.chatHud.regularUpdate();
    // updateRadioactivity@14020
    this.updateRadioactivity();
    // updateTemperature@14021
    this.updateTemperature();
    // updateAsteroid@14019
    this.updateAsteroid();
    // updateStorage@14022
    this.updateStorage();
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    } else {
      // getCurrentPlanet@10092
    }
    // update@14134
    this.resInfos.update(this.get_game().me.persona.getCurrentPlanet());
    var count = 0;
    // get_game@8357
    // getMissions@6966
    while (this.get_game().me.getMissions(null).length > 0) {
      if (this.get_game().me.getMissions(null).length <= 0) {
        var m = null;
      }
      m = this.get_game().me.getMissions(null).array[0];
      0++;
      if (m.flags.value && 2 == 0) {
        count++;
      }
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
  }

  function updateAsteroid() {
    // get_game@8357
    var ship = this.get_game().me.currentShip;
    if (ship != null) {
      if (ship.planet != null) {
      }
    }
    if (ship.planet.<field92>()) {
    }
  }

  function updateRadioactivity() {
    // get_game@8357
    var persona = this.get_game().me.persona;
    // getIncomingRadioactivity@10420
    var incomingRad = persona.systems.getIncomingRadioactivity();
    // set_value@14125
    // getFirstProtectionToBeDepleted@10419
    var equipment = persona.systems.getFirstProtectionToBeDepleted("RadioactivityProtection");
    if (equipment == null) {
    } else {
      // set@14115
      this.radioactivityEquip.set(equipment.<field13>());
      // getDurability@6676
      var maxDurability = equipment.getDurability();
      // getRemainingDurability@10501
      var pc = 100 * equipment.getRemainingDurability() / maxDurability;
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
  }

  function updateTemperature() {
    // get_game@8357
    var planet = if (this.get_game().me.currentShip != null) {
      this.get_game().me.currentShip.planet;
    } else {
      // getCurrentPlanet@10092
      this.get_game().me.persona.getCurrentPlanet();
    };
    if (planet != null) {
    }
    if (planet.<field92>()) {
      // get_game@8357
      var ship = this.get_game().me.currentShip;
      if (ship != null) {
      }
      if (ship.systems.externalTemperature != 0) {
        // convertTemperature@20781
        // set_value@14125
      }
    } else {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      // getOrbitCoordinates@5495
      var coord = planet.getOrbitCoordinates(this.get_game().me.persona);
      // getTemperature@7232
      var temp = planet.getTemperature(coord.lat, coord.lon, coord.alt);
      // get_game@8357
      this.incomingHeat = this.incomingHeat + $Const.PersonaTemperatureDisplayLag * this.get_game().me.persona.systems.incomingHeat - this.incomingHeat;
      // convertTemperature@20781
      // set_value@14125
      var baseColdProtection = $Const.PersonaBaseColdProtection;
      var baseHeatProtection = $Const.PersonaBaseHeatProtection;
      // get_game@8357
      // getFirstProtectionToBeDepleted@10419
      if (this.get_game().me.persona.systems.getFirstProtectionToBeDepleted("ColdProtection") != null) {
        // set@14115
        this.temperatureEquip.set(this.get_game().me.persona.systems.getFirstProtectionToBeDepleted("ColdProtection").<field13>());
        // getDurability@6676
        // getRemainingDurability@10501
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
      // get_game@8357
      // getFirstProtectionToBeDepleted@10419
      if (this.get_game().me.persona.systems.getFirstProtectionToBeDepleted("HeatProtection") != null) {
        // set@14115
        this.temperatureEquip.set(this.get_game().me.persona.systems.getFirstProtectionToBeDepleted("HeatProtection").<field13>());
        // getDurability@6676
        // getRemainingDurability@10501
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
    }
  }

  function updateStorage() {
    // get_game@8357
    // getStorageAccess@6928
    var caps = this.get_game().me.getStorageAccess().getCapacities();
    if (caps.max == st.$Storage.INFINITE_CAPACITY) {
      // get_game@8357
      if (this.get_game().me.lastShip != null) {
      }
      var prev = if (null != null) {
        null.<field46>();
      } else {
        null;
      };
      if (prev != null) {
        caps.max = prev.max;
      }
    }
    caps.current = caps.current - this.previewDropWeight;
    var isInf = if (caps.max == st.$Storage.INFINITE_CAPACITY) {
      true;
    } else {
      false;
    };
    // itos@24
    // __alloc__@16
    // __add__@21
    // padZero@19835
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    // get@532
    // __add__@21
    // set_text@8414
    if (isInf) {
    }
    // progressTo@8696
    this.storeGauge.progressTo(caps.current / caps.max, 10000, null);
    // toggleClass@3797
    this.storageGroup.dom.toggleClass("overweight", false);
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // get_game@8357
    // get_game@8357
    if (this.get_game().ctrl != this.get_game().shipCtrl) {
      this.targetPoint.alpha = 1;
    } else {
      // get_game@8357
      // deadZoneDistance@13533
      var d = this.get_game().shipCtrl.deadZoneDistance() - 1;
      var k = d * dt * $Const.ShipControlTargetPointFadeSpeed;
      this.targetPoint.alpha = this.targetPoint.alpha + k;
      this.targetPoint.alpha = 0;
      this.targetPoint.alpha = 1;
    }
    // get_game@8357
    var rem = this.get_game().me.selfCorpo.__credits / 100 + this.get_game().me.selfCorpo.__credits % 100 / 100 * 100 % 100;
    // get_game@8357
    // itos@24
    // __alloc__@16
    // __add__@21
    // padZero@19835
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // set_text@8414
    // get_game@8357
    if (this.get_game().state.currentGlobalMessage == null) {
    } else {
      // get_game@8357
      // get@532
      if (this.get_game().state.currentGlobalMessage.map.get(getLang()) != null) {
      } else {
        // get_game@8357
        // get@532
      }
      // set_text@8414
    }
    // get_game@8357
    var ship = this.get_game().me.currentShip;
    // get_game@8357
    // check@14
    var overSystem = if (ent.$System.check(this.get_game().ctrl.currentOverEntity)) {
      this.get_game().ctrl.currentOverEntity;
    } else {
      null;
    };
    // get_game@8357
    // check@14
    var overPathway = if (ent.b.$PathwayPoint.check(this.get_game().ctrl.currentOverEntity)) {
      this.get_game().ctrl.currentOverEntity;
    } else {
      null;
    };
    if (ship != null) {
      if (overSystem == null) {
      }
      if (overPathway != null) {
        // get_game@8357
        // getSkillKeyName@13874
        var skill = this.get_game().ui.skillBar.getSkillKeyName("Travel");
        if (skill != null) {
        }
        // toggleClass@3797
        this.ftlGroup.dom.toggleClass("visible", false);
        var usedRatio = ship.systems.ftoilAdjust;
        // set_value@8689
      }
      // set_overValue@8692
    }
    // toggleClass@3797
    this.ftlGroup.dom.toggleClass("under", false);
    var targetSystem = if (overSystem != null) {
      overSystem;
    } else {
      // getTargetSystem@5609
      overPathway.getTargetSystem();
    };
    if (overPathway != null) {
    }
    // checkPlayerTravelTo@11039
    var error = checkPlayerTravelTo(ship, targetSystem, false);
    var locked = if (error != null) {
      true;
    } else {
      false;
    };
    // toggleClass@3797
    this.ftlSight.dom.toggleClass("cant-travel", locked);
    if (skill != null) {
      if (!locked) {
      }
    }
    if (!this.ftlChargeProgress.visible) {
      // set_visible@3102
      // set_text@8414
    } else {
      // set_visible@3102
    }
    if (!$Main.PREFS.keepCrosshair) {
      // removeClass@3796
      this.ftlGroup.dom.removeClass("visible");
    }
    if (ship != null) {
    }
    if (null != null) {
      if (ship.systems.heatState == [unknown enum variant]) {
      }
      // toggleClass@3797
      this.heatWidget.dom.toggleClass("overheat", false);
      if (ship.systems.heatState == [unknown enum variant]) {
      }
      // toggleClass@3797
      this.heatWidget.dom.toggleClass("freeze", false);
    }
    // set_cold@14106
    // getOverheatProgress@10636
    // getFreezeProgress@10637
    // set_progress@14105
    // convertTemperature@20781
    // math_round@16697
    // set_temperature@14107
    // getPlanetHazardKind@10640
    // set_planetKind@14111
    // getHazardProgress@10639
    // set_progress@14110
    var isUnderwater = if (ship.planet == null) {
      false;
    } else {
      // isUnderwater@23398
      isUnderwater(new h3d.VectorImpl@664(ship.x, ship.y, ship.z), ship.planet, null);
    };
    if (ship.hull <= 0) {
    }
    if (!isUnderwater) {
    }
    // toggleClass@3797
    this.crushing.dom.toggleClass("active", true);
    // set_value@8689
    // getAltitude@5502
    var alt = ship.getAltitude();
    var pressure = if (!isUnderwater) {
      -1;
    } else {
      // getPressure@7233
      ship.planet.getPressure(alt);
    };
    // math_floor@619
    // itos@24
    // __alloc__@16
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // toggleClass@3797
    this.pressureVal.dom.toggleClass("overpressure", false);
  }

  function setInteraction(_: other) {
    if (int != null) {
    }
    if (int.action == "ActNone") {
      return;
    }
    // get@532
    // set_text@8414
    if (int.details != null) {
    }
    // set_visible@3102
    if (int.details != null) {
      // __add__@21
      // __add__@21
      // set_text@8414
    }
    if (int.error != null) {
    }
    // set_visible@3102
    if (int.error != null) {
      // set_text@8414
    }
    if (int.error == null) {
      if (int.enabled != null) {
      }
    }
    if (int.enabled != false) {
    }
    // toggleClass@3797
    this.interact.dom.toggleClass("disabled", true);
  }

  function setInteractProgress(_: Float) {
    progress = 0;
    progress = 1;
    // set_progress@14087
  }

  function setTargetPos(y: Float, _: Float) {
    this.crosshair.posChanged = true;
    this.crosshair.x = x;
    this.crosshair.posChanged = true;
    this.crosshair.y = y;
  }

  function setPointCursor(_: h2d.Tile) {
    if (tile == null) {
      // loadCache@11798
      // toTile@7803
      tile = get_loader().loadCache("ui/cursors/targetPoint.png", hxd.res.$Image).toTile();
    }
    // center@8465
    // set_tile@10266
  }

  function setTargetCursor(_: h2d.Tile) {
    if (tile == null) {
      // loadCache@11798
      // toTile@7803
      tile = get_loader().loadCache("ui/cursors/crosshair.png", hxd.res.$Image).toTile();
    }
    // center@8465
    // set_tile@10266
  }

  function showCrosshair(_: Bool) {
    if ($Main.PREFS.keepCrosshair) {
      return;
    }
  }

  function setFtlChargeProgress(_: <none>) {
    if (text != null) {
      // set_visible@3102
      // set_text@8414
    } else {
      // set_visible@3102
    }
  }

  function setTeleportInfo(_: <none>) {
    if (text != null) {
      // set_text@8414
    }
  }
}

class ui.win.$GlobalHuds extends hl.Class {
  var ref: domkit.CompGlobalHuds;

  dynamic function __constructor__() {
    this.incomingHeat = 0;
    this.previewDropWeight = 0;
    // __constructor__@10257
    __constructor__(this);
  }
}

