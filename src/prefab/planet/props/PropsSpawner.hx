// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.props.$PropsSpawnerObject extends hl.Class {

  dynamic function __constructor__(prefab: h3d.scene.Object, planetObject: prefab.planet.props.PropsSpawner, _: prefab.planet.PlanetObject) {
    // __constructor__@3962
    __constructor__(this, parent);
    this.prefab = prefab;
    this.planetObject = planetObject;
    // push@64
    this.flags = this.flags || 128;
    this.flags = this.flags || 4;
    this.flags = this.flags || 8192;
  }
}

class prefab.planet.props.PropsSpawnerObject extends h3d.scene.Object {
  var localTRSBuffer: h3d.Buffer;
  var prefab: prefab.planet.props.PropsSpawner;
  var planetObject: prefab.planet.PlanetObject;
  var groups: hl.types.ArrayObj;
  var groupsWeights: hl.types.ArrayBytes_Float;
  var propsShader: prefab.planet.props.PlanetPropsShader;
  var blendShader: prefab.planet.PlanetBlendShader;
  var placementShader: prefab.planet.props.PropsPlacementShader;
  var props: h3d.scene.Object;

  static function __constructor__(parent: prefab.planet.props.PropsSpawnerObject, prefab: h3d.scene.Object, planetObject: prefab.planet.props.PropsSpawner, _: prefab.planet.PlanetObject) {
    // __constructor__@3962
    __constructor__(this, parent);
    this.prefab = prefab;
    this.planetObject = planetObject;
    // push@64
    this.flags = this.flags || 128;
    this.flags = this.flags || 4;
    this.flags = this.flags || 8192;
  }

  function get_maxDistance(): Float {
    if (!this.planetObject.planetShader.WALK__) {
    }
    var baseMaxDistance = if (this.prefab.ground) {
      this.prefab.shipMaxDistance;
    } else {
      this.prefab.maxDistance;
    };
    if (!this.prefab.ground) {
      return baseMaxDistance;
    }
    switch (getEnvironmentQuality()) {
      default:
        return baseMaxDistance;
        return baseMaxDistance * 0.5;
        return baseMaxDistance * 0.75;
    }
  }

  function get_countPerKm(): Float {
    if (!this.planetObject.planetShader.WALK__) {
    }
    var baseCountPerKm = if (this.prefab.ground) {
      this.prefab.shipCountPerKm;
    } else {
      this.prefab.countPerKm;
    };
    if (!this.prefab.ground) {
      return baseCountPerKm;
    }
    switch (getEnvironmentQuality()) {
      default:
        return baseCountPerKm;
        return baseCountPerKm * 0.5;
        return baseCountPerKm * 0.75;
    }
  }

  function initPropsSpawner() {
    // initShaders@7443
    this.initShaders();
    // closure : <none>@39999
    var initGroups = this.<none>;
    if (this.prefab.ground) {
      initGroups(false);
    } else {
      initGroups(true);
    }
  }

  function dispatchPropsPlacement(_: h3d.scene.RenderContext) {
    // get_maxDistance@7439
    if (this.prefab.ground) {
      // check@14
      if (prefab.planet.props.$Grass.check(this.props)) {
      }
      if (null != null) {
        // dispatchPropsPlacement@39965
        null.dispatchPropsPlacement(ctx);
      }
    } else {
      // check@14
      if (prefab.planet.props.$PlanetProps.check(this.props)) {
      }
      if (null != null) {
        // dispatchPropsPlacement@39970
        null.dispatchPropsPlacement(ctx);
      }
    }
  }

  function initShaders() {
    this.propsShader = new prefab.planet.props.PlanetPropsShader@7297();
    this.propsShader.constModified = true;
    this.propsShader.DO_DITHER__ = this.prefab.forceDither;
    this.placementShader = new prefab.planet.props.PropsPlacementShader@7299();
    this.placementShader.constModified = true;
    this.placementShader.HAS_LOCAL_TRS__ = !this.prefab.ground;
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    this.placementShader.closestFacesMatrix__ = <none>(alloc_array([missing expr], 0));
    if (this.prefab.ground) {
    }
    this.placementShader.steps__ = this.prefab.steps;
    if (this.prefab.ground) {
    }
    this.placementShader.stepRange__ = this.prefab.simulationRange / this.prefab.steps;
    this.placementShader.normalLod__ = this.prefab.normalLOD;
    // get_stampCount@7356
    this.placementShader.constModified = true;
    this.placementShader.stampCount__ = this.planetObject.get_stampCount();
    this.placementShader.stampMatrices__ = this.planetObject.resources.stampMatrices;
    this.placementShader.stampInfos__ = this.planetObject.resources.stampInfos;
    this.placementShader.stampHeights__ = this.planetObject.resources.stampHeights;
    this.placementShader.stampMasks__ = this.planetObject.resources.stampMasks;
    this.placementShader.grassThreshold__ = this.prefab.grassThreshold;
    this.placementShader.zOffset__ = this.prefab.zOffset;
    this.placementShader.constModified = true;
    this.placementShader.ROTATION_UP_ONLY__ = this.prefab.rotationUpOnly;
    var maskIdx = 1 << this.prefab.maskType.constructorIndex;
    if (maskIdx == 0) {
    }
    this.placementShader.maskType__ = maskIdx;
    // updateShader@7359
    this.planetObject.updateShader(this.placementShader);
    this.placementShader.constModified = true;
    this.placementShader.LIQUID__ = this.prefab.liquid;
    this.placementShader.liquidOverlapHeight__ = this.prefab.liquidOverlapHeight;
    // hasWater@7398
    this.placementShader.constModified = true;
    this.placementShader.PLANET_HAS_LIQUID__ = this.planetObject.hasWater();
    if (this.placementShader.PLANET_HAS_LIQUID__) {
      // getWaterRadius@7399
      this.placementShader.liquidRadius__ = this.planetObject.getWaterRadius();
    }
    this.blendShader = new prefab.planet.PlanetBlendShader@7298();
    this.blendShader.blendRange__ = this.prefab.blendingRange;
    this.blendShader.bendNormalRange__ = this.prefab.bendNormalRange * 0.01;
    this.blendShader.blendIntensity__ = this.prefab.blendingIntensity;
    this.blendShader.blendSmoothness__ = this.prefab.blendingSmoothness;
    this.blendShader.flatBlendNormalIntensity__ = this.prefab.flatBlendNormalIntensity;
    this.blendShader.flatBlendNormalSmoothness__ = this.prefab.flatBlendNormalSmoothness;
    this.blendShader.flattenHeight__ = 1;
    this.blendShader.flattenNormal__ = 1;
    this.blendShader.stampFlattenNormal__ = 1;
    // updateShader@7359
    this.planetObject.updateShader(this.blendShader);
  }

  function updateShaders() {
    this.placementShader.minSize__ = this.prefab.minSize;
    this.placementShader.maxSize__ = this.prefab.maxSize;
    if (!this.planetObject.planetShader.WALK__) {
      if (this.prefab.ground) {
        this.placementShader.minSize__ = this.prefab.shipMinSize;
        this.placementShader.maxSize__ = this.prefab.shipMaxSize;
      }
    }
    if (this.propsShader != null) {
      // get_maxDistance@7439
      var maxDistance = this.get_maxDistance();
      this.propsShader.maxDistance__ = maxDistance;
      this.propsShader.range__ = maxDistance * this.prefab.ditherRange;
    }
    if (this.blendShader != null) {
      this.blendShader.constModified = true;
      this.blendShader.WALK__ = this.planetObject.planetShader.WALK__;
    }
  }

  function getLevel(): Int {
    var planetSize = this.planetObject.radius * 2 * 3.141592653589793;
    var faceSize = planetSize / 4;
    var level = 0;
    // get_maxDistance@7439
    var minFaceSize = this.get_maxDistance() * 2;
    while (this.planetObject.depth > level) {
      level++;
      faceSize = faceSize * 0.5;
    }
    if (1 > level) {
      return 1;
    }
    return level;
  }

  function getGridSize(): Int {
    var planetSize = this.planetObject.radius * 2 * 3.141592653589793;
    var initialFaceSize = planetSize / 4;
    // getLevel@7445
    var level = this.getLevel();
    // math_pow@620
    var subdivisionFactor = math_pow(0.5, level);
    var faceSize = initialFaceSize * subdivisionFactor;
    // get_countPerKm@7440
    // math_sqrt@15808
    var gridSizePerMeter = math_sqrt(this.get_countPerKm()) * 0.001;
    var gridSize = gridSizePerMeter * faceSize;
    // math_ceil@621
    return math_ceil(gridSize);
  }

  function alloc() {
    if (this.props != null) {
      // thrown@23
      throw thrown("Missing dispose call")
    }
    // updateShaders@7444
    this.updateShaders();
    if (this.prefab.ground) {
      // make@39962
    } else {
      // make@39967
    }
    this.props = make(this);
  }

  function dispose() {
    if (this.props == null) {
      // thrown@23
      throw thrown("Missing alloc call")
    }
    if (this.props != null) {
      if (this.props.parent != null) {
        // removeChild@3915
        this.props.parent.removeChild(this.props);
      }
    }
    this.props = null;
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    // remove@74
    if (this.props != null) {
      // dispose@7448
      this.dispose();
    }
    if (this.localTRSBuffer != null) {
      var alloc = get();
      alloc.<field1>(this.localTRSBuffer);
      this.localTRSBuffer = null;
    }
  }
}

class prefab.planet.props.PropsSpawner extends hrt.prefab.Object3D {
  var version: Int;
  var countPerKm: Float;
  var minSize: Float;
  var maxSize: Float;
  var maxDistance: Float;
  var blendingIntensity: Float;
  var blendingRange: Float;
  var bendNormalRange: Float;
  var blendingSmoothness: Float;
  var flatBlendNormalIntensity: Float;
  var flatBlendNormalSmoothness: Float;
  var steps: Int;
  var simulationRange: Float;
  var normalLOD: Float;
  var debugLoop: Bool;
  var ground: Bool;
  var grassThreshold: Float;
  var zOffset: Float;
  var shipMinSize: Float;
  var shipMaxSize: Float;
  var shipCountPerKm: Float;
  var shipMaxDistance: Float;
  var clusterMin: Int;
  var clusterMax: Int;
  var clusterSize: Float;
  var clusterWeights: hl.types.ArrayObj;
  var rotationUpOnly: Bool;
  var forceDither: Bool;
  var ditherRange: Float;
  var liquid: Bool;
  var liquidOverlapHeight: Float;
  var maskType: other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.props.$PropsSpawner.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 48)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "version", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[1] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "countPerKm", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[2] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "minSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[3] = {defaultValue: 1.2, hasSetter: false, meta: new dynobj@10325(), name: "maxSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[4] = {defaultValue: 5000, hasSetter: false, meta: new dynobj@10325(), name: "maxDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blendingIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[6] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "blendingRange", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[7] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "bendNormalRange", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blendingSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flatBlendNormalIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flatBlendNormalSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[11] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "steps", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[12] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "simulationRange", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[13] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "normalLOD", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "debugLoop", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "ground", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "grassThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "zOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[18] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "shipMinSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[19] = {defaultValue: 1.2, hasSetter: false, meta: new dynobj@10325(), name: "shipMaxSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[20] = {defaultValue: 25, hasSetter: false, meta: new dynobj@10325(), name: "shipCountPerKm", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[21] = {defaultValue: 5000, hasSetter: false, meta: new dynobj@10325(), name: "shipMaxDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[22] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "clusterMin", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[23] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "clusterMax", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[24] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "clusterSize", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "clusterWeights", type: null};
      alloc_array([missing expr], 48)[26] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "rotationUpOnly", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "forceDither", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[28] = {defaultValue: 0.9, hasSetter: false, meta: new dynobj@10325(), name: "ditherRange", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "liquid", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[30] = {defaultValue: 20, hasSetter: false, meta: new dynobj@10325(), name: "liquidOverlapHeight", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 48)[31] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 48)[32] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 48)[33] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[34] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[35] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[36] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[37] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[38] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[39] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 48)[40] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 48)[41] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 48)[42] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 48)[43] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 48)[44] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 48)[45] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 48)[46] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 48)[47] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.props.$PropsSpawner.serializablePropsFields = <none>(alloc_array([missing expr], 48));
    }
    return prefab.planet.props.$PropsSpawner.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.planet.props.PropsSpawner, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maskType = [unknown enum variant];
    this.liquidOverlapHeight = 20;
    this.liquid = false;
    this.ditherRange = 0.9;
    this.forceDither = false;
    this.rotationUpOnly = true;
    // alloc_array@333
    // <none>@334
    this.clusterWeights = <none>(alloc_array([missing expr], 0));
    this.clusterSize = 3;
    this.clusterMax = 1;
    this.clusterMin = 1;
    this.shipMaxDistance = 5000;
    this.shipCountPerKm = 25;
    this.shipMaxSize = 1.2;
    this.shipMinSize = 0.8;
    this.zOffset = 0;
    this.grassThreshold = 0;
    this.ground = false;
    this.normalLOD = 2;
    this.simulationRange = 200;
    this.steps = 10;
    this.flatBlendNormalSmoothness = 1;
    this.flatBlendNormalIntensity = 1;
    this.blendingSmoothness = 1;
    this.bendNormalRange = 50;
    this.blendingRange = 5;
    this.blendingIntensity = 1;
    this.maxDistance = 5000;
    this.maxSize = 1.2;
    this.minSize = 0.8;
    this.countPerKm = 100;
    this.version = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function shouldBeInstanciated(): Bool {
    var p = this.shared.current3d;
    while (p != null) {
      // check@14
      if (prefab.planet.$PlanetObject.check(p)) {
        var planetObject = p;
      }
      planetObject = null;
      if (planetObject != null) {
        // hasWater@7398
        if (!planetObject.hasWater()) {
        }
        if (!this.liquid) {
          // shouldBeInstanciated@4808
          return this.shouldBeInstanciated();
        }
      }
      p = p.parent;
    }
    return false;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var p = parent3d;
    while (p != null) {
      // check@14
      if (prefab.planet.$PlanetObject.check(p)) {
        var planetObject = p;
      }
      planetObject = null;
      if (planetObject != null) {
        // hasWater@7398
        if (!planetObject.hasWater()) {
        }
        if (!this.liquid) {
          return new prefab.planet.props.PropsSpawnerObject@7295(p, this, planetObject);
        }
      }
      p = p.parent;
    }
    return null;
  }

  function postMakeInstance() {
    // postMakeInstance@4772
    this.postMakeInstance();
    if (this.local3d != null) {
      var spawner = this.local3d;
      // initPropsSpawner@7441
      spawner.initPropsSpawner();
    }
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    obj.maskType = this.maskType.constructorIndex;
    return obj;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    if (this.version == 0) {
      var oldWeights = obj["clusterWeights"];
      // alloc_array@333
      // <none>@334
      this.clusterWeights = <none>(alloc_array([missing expr], 0));
      var children = obj["children"];
      if (children != null) {
        while (obj["children"].get_length() > 0) {
          // get_length@552
          reg5++;
          var childIndex = 0;
          var child = obj["children"].array(0);
          var weight = 1;
          if (oldWeights != null) {
            while (oldWeights.length > 0) {
              if (oldWeights.length <= 0) {
                var oldWeight = null;
              }
              oldWeight = oldWeights.array[0];
              0++;
              if (child != null) {
              }
              if (oldWeight != null) {
              }
              if (null == null) {
                weight = oldWeight.value;
                break;
              }
            }
          }
          if (this.clusterWeights.length <= childIndex) {
            // __expand@84
            this.clusterWeights.__expand(childIndex);
          }
          this.clusterWeights.array[childIndex] = {value: weight};
        }
      }
    }
    if (this.version <= 1) {
      if (obj["shipSizeMult"] != null) {
        this.shipMinSize = this.minSize * obj["shipSizeMult"];
        this.shipMaxSize = this.maxSize * obj["shipSizeMult"];
      }
      if (obj["shipCountMult"] != null) {
        this.shipCountPerKm = this.countPerKm * obj["shipCountMult"];
      }
      if (obj["shipMaxDistanceMult"] != null) {
        this.shipMaxDistance = this.maxDistance * obj["shipMaxDistanceMult"];
      }
    }
    this.version = 2;
    if (obj["maskType"] == null) {
    }
    // createEnumIndex@16371
    this.maskType = createEnumIndex($MaskType, obj["maskType"], null);
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(obj);
    var p = obj;
    // save@7706
    // load@7707
    this.load(p.save());
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@7703
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["version"] != null) {
    }
    this.version = 0;
    if (obj["countPerKm"] != null) {
    }
    this.countPerKm = 100;
    if (obj["minSize"] != null) {
    }
    this.minSize = 0.8;
    if (obj["maxSize"] != null) {
    }
    this.maxSize = 1.2;
    if (obj["maxDistance"] != null) {
    }
    this.maxDistance = 5000;
    if (obj["blendingIntensity"] != null) {
    }
    this.blendingIntensity = 1;
    if (obj["blendingRange"] != null) {
    }
    this.blendingRange = 5;
    if (obj["bendNormalRange"] != null) {
    }
    this.bendNormalRange = 50;
    if (obj["blendingSmoothness"] != null) {
    }
    this.blendingSmoothness = 1;
    if (obj["flatBlendNormalIntensity"] != null) {
    }
    this.flatBlendNormalIntensity = 1;
    if (obj["flatBlendNormalSmoothness"] != null) {
    }
    this.flatBlendNormalSmoothness = 1;
    if (obj["steps"] != null) {
    }
    this.steps = 10;
    if (obj["simulationRange"] != null) {
    }
    this.simulationRange = 200;
    if (obj["normalLOD"] != null) {
    }
    this.normalLOD = 2;
    if (obj["debugLoop"] != null) {
    }
    if (obj["debugLoop"]) {
    }
    this.debugLoop = false;
    if (obj["ground"] != null) {
    }
    if (obj["ground"]) {
    }
    this.ground = false;
    if (obj["grassThreshold"] != null) {
    }
    this.grassThreshold = 0;
    if (obj["zOffset"] != null) {
    }
    this.zOffset = 0;
    if (obj["shipMinSize"] != null) {
    }
    this.shipMinSize = 0.8;
    if (obj["shipMaxSize"] != null) {
    }
    this.shipMaxSize = 1.2;
    if (obj["shipCountPerKm"] != null) {
    }
    this.shipCountPerKm = 25;
    if (obj["shipMaxDistance"] != null) {
    }
    this.shipMaxDistance = 5000;
    if (obj["clusterMin"] != null) {
    }
    this.clusterMin = 1;
    if (obj["clusterMax"] != null) {
    }
    this.clusterMax = 1;
    if (obj["clusterSize"] != null) {
    }
    this.clusterSize = 3;
    if (obj["clusterWeights"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["clusterWeights"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.clusterWeights = target;
    if (obj["rotationUpOnly"] != null) {
    }
    this.rotationUpOnly = true;
    if (obj["forceDither"] != null) {
    }
    if (obj["forceDither"]) {
    }
    this.forceDither = false;
    if (obj["ditherRange"] != null) {
    }
    this.ditherRange = 0.9;
    if (obj["liquid"] != null) {
    }
    if (obj["liquid"]) {
    }
    this.liquid = false;
    if (obj["liquidOverlapHeight"] != null) {
    }
    this.liquidOverlapHeight = 20;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.version = obj.version;
    this.countPerKm = obj.countPerKm;
    this.minSize = obj.minSize;
    this.maxSize = obj.maxSize;
    this.maxDistance = obj.maxDistance;
    this.blendingIntensity = obj.blendingIntensity;
    this.blendingRange = obj.blendingRange;
    this.bendNormalRange = obj.bendNormalRange;
    this.blendingSmoothness = obj.blendingSmoothness;
    this.flatBlendNormalIntensity = obj.flatBlendNormalIntensity;
    this.flatBlendNormalSmoothness = obj.flatBlendNormalSmoothness;
    this.steps = obj.steps;
    this.simulationRange = obj.simulationRange;
    this.normalLOD = obj.normalLOD;
    this.debugLoop = obj.debugLoop;
    this.ground = obj.ground;
    this.grassThreshold = obj.grassThreshold;
    this.zOffset = obj.zOffset;
    this.shipMinSize = obj.shipMinSize;
    this.shipMaxSize = obj.shipMaxSize;
    this.shipCountPerKm = obj.shipCountPerKm;
    this.shipMaxDistance = obj.shipMaxDistance;
    this.clusterMin = obj.clusterMin;
    this.clusterMax = obj.clusterMax;
    this.clusterSize = obj.clusterSize;
    this.clusterWeights = obj.clusterWeights;
    this.rotationUpOnly = obj.rotationUpOnly;
    this.forceDither = obj.forceDither;
    this.ditherRange = obj.ditherRange;
    this.liquid = obj.liquid;
    this.liquidOverlapHeight = obj.liquidOverlapHeight;
    this.maskType = obj.maskType;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.version != 0) {
      obj["version"] = this.version;
    }
    if (this.countPerKm != 100) {
      obj["countPerKm"] = this.countPerKm;
    }
    if (this.minSize != 0.8) {
      obj["minSize"] = this.minSize;
    }
    if (this.maxSize != 1.2) {
      obj["maxSize"] = this.maxSize;
    }
    if (this.maxDistance != 5000) {
      obj["maxDistance"] = this.maxDistance;
    }
    if (this.blendingIntensity != 1) {
      obj["blendingIntensity"] = this.blendingIntensity;
    }
    if (this.blendingRange != 5) {
      obj["blendingRange"] = this.blendingRange;
    }
    if (this.bendNormalRange != 50) {
      obj["bendNormalRange"] = this.bendNormalRange;
    }
    if (this.blendingSmoothness != 1) {
      obj["blendingSmoothness"] = this.blendingSmoothness;
    }
    if (this.flatBlendNormalIntensity != 1) {
      obj["flatBlendNormalIntensity"] = this.flatBlendNormalIntensity;
    }
    if (this.flatBlendNormalSmoothness != 1) {
      obj["flatBlendNormalSmoothness"] = this.flatBlendNormalSmoothness;
    }
    if (this.steps != 10) {
      obj["steps"] = this.steps;
    }
    if (this.simulationRange != 200) {
      obj["simulationRange"] = this.simulationRange;
    }
    if (this.normalLOD != 2) {
      obj["normalLOD"] = this.normalLOD;
    }
    if (this.debugLoop != false) {
      obj["debugLoop"] = this.debugLoop;
    }
    if (this.ground != false) {
      obj["ground"] = this.ground;
    }
    if (this.grassThreshold != 0) {
      obj["grassThreshold"] = this.grassThreshold;
    }
    if (this.zOffset != 0) {
      obj["zOffset"] = this.zOffset;
    }
    if (this.shipMinSize != 0.8) {
      obj["shipMinSize"] = this.shipMinSize;
    }
    if (this.shipMaxSize != 1.2) {
      obj["shipMaxSize"] = this.shipMaxSize;
    }
    if (this.shipCountPerKm != 25) {
      obj["shipCountPerKm"] = this.shipCountPerKm;
    }
    if (this.shipMaxDistance != 5000) {
      obj["shipMaxDistance"] = this.shipMaxDistance;
    }
    if (this.clusterMin != 1) {
      obj["clusterMin"] = this.clusterMin;
    }
    if (this.clusterMax != 1) {
      obj["clusterMax"] = this.clusterMax;
    }
    if (this.clusterSize != 3) {
      obj["clusterSize"] = this.clusterSize;
    }
    if (this.clusterWeights.length > 0) {
      if (this.clusterWeights == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.clusterWeights;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["clusterWeights"] = target;
    }
    if (this.rotationUpOnly != true) {
      obj["rotationUpOnly"] = this.rotationUpOnly;
    }
    if (this.forceDither != false) {
      obj["forceDither"] = this.forceDither;
    }
    if (this.ditherRange != 0.9) {
      obj["ditherRange"] = this.ditherRange;
    }
    if (this.liquid != false) {
      obj["liquid"] = this.liquid;
    }
    if (this.liquidOverlapHeight != 20) {
      obj["liquidOverlapHeight"] = this.liquidOverlapHeight;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(computeTRS: prefab.planet.props.PropsSpawnerObject, _: Bool) {
  // alloc_array@333
  // <none>@334
  computeTRS.groups = <none>(alloc_array([missing expr], 0));
  var localTRS = null;
  if (reg1) {
    // alloc_array@333
    // <none>@334
    localTRS = <none>(alloc_array([missing expr], 0));
  }
  var meshIndex = 0;
  while (computeTRS.children.length > 0) {
    if (computeTRS.children.length <= 0) {
      var c = null;
    }
    c = computeTRS.children.array[0];
    0++;
    var cInverse = null;
    if (reg1) {
      // getAbsPos@3919
      // getInverse@4173
      cInverse = c.getAbsPos().getInverse(null);
    }
    // alloc_array@333
    // <none>@334
    var group = <none>(alloc_array([missing expr], 0));
    // getMeshes@3905
    while (c.getMeshes(null).length > 0) {
      if (c.getMeshes(null).length <= 0) {
        var mesh = null;
      }
      mesh = c.getMeshes(null).array[0];
      0++;
      // check@14
      if (h3d.prim.$HMDModel.check(mesh.primitive)) {
        var prim = mesh.primitive;
      }
      prim = null;
      if (prim == null) {
        continue;
      }
      if (reg1) {
        var tmpMatrix = new h3d.MatrixImpl@649();
        // getAbsPos@3919
        tmpMatrix._11 = mesh.getAbsPos()._11 * cInverse._11 + mesh.getAbsPos()._12 * cInverse._21 + mesh.getAbsPos()._13 * cInverse._31;
        tmpMatrix._12 = mesh.getAbsPos()._11 * cInverse._12 + mesh.getAbsPos()._12 * cInverse._22 + mesh.getAbsPos()._13 * cInverse._32;
        tmpMatrix._13 = mesh.getAbsPos()._11 * cInverse._13 + mesh.getAbsPos()._12 * cInverse._23 + mesh.getAbsPos()._13 * cInverse._33;
        tmpMatrix._14 = 0;
        tmpMatrix._21 = mesh.getAbsPos()._21 * cInverse._11 + mesh.getAbsPos()._22 * cInverse._21 + mesh.getAbsPos()._23 * cInverse._31;
        tmpMatrix._22 = mesh.getAbsPos()._21 * cInverse._12 + mesh.getAbsPos()._22 * cInverse._22 + mesh.getAbsPos()._23 * cInverse._32;
        tmpMatrix._23 = mesh.getAbsPos()._21 * cInverse._13 + mesh.getAbsPos()._22 * cInverse._23 + mesh.getAbsPos()._23 * cInverse._33;
        tmpMatrix._24 = 0;
        tmpMatrix._31 = mesh.getAbsPos()._31 * cInverse._11 + mesh.getAbsPos()._32 * cInverse._21 + mesh.getAbsPos()._33 * cInverse._31;
        tmpMatrix._32 = mesh.getAbsPos()._31 * cInverse._12 + mesh.getAbsPos()._32 * cInverse._22 + mesh.getAbsPos()._33 * cInverse._32;
        tmpMatrix._33 = mesh.getAbsPos()._31 * cInverse._13 + mesh.getAbsPos()._32 * cInverse._23 + mesh.getAbsPos()._33 * cInverse._33;
        tmpMatrix._34 = 0;
        tmpMatrix._41 = mesh.getAbsPos()._41 * cInverse._11 + mesh.getAbsPos()._42 * cInverse._21 + mesh.getAbsPos()._43 * cInverse._31 + cInverse._41;
        tmpMatrix._42 = mesh.getAbsPos()._41 * cInverse._12 + mesh.getAbsPos()._42 * cInverse._22 + mesh.getAbsPos()._43 * cInverse._32 + cInverse._42;
        tmpMatrix._43 = mesh.getAbsPos()._41 * cInverse._13 + mesh.getAbsPos()._42 * cInverse._23 + mesh.getAbsPos()._43 * cInverse._33 + cInverse._43;
        tmpMatrix._44 = 1;
        // push@64
      }
      while (mesh.name().length > 0) {
        if (mesh.name().length <= 0) {
          var m = null;
        }
        m = mesh.name().array[0];
        0++;
        // getShader@3478
        var propsColor = m.passes.getShader(prefab.planet.props.$PropsColorShader);
        if (propsColor != null) {
          // setGradientFromPlanet@39973
          propsColor.setGradientFromPlanet(computeTRS.planetObject);
        }
        // addShader@3472
        if (computeTRS.blendShader != null) {
          // addSelfShader@3473
        }
      }
      reg13++;
      // push@64
    }
    // push@64
  }
  if (!reg1) {
    // alloc_bytes@14396
    // allocF64@57
    computeTRS.groupsWeights = allocF64(alloc_bytes(0), 0);
    var clusterWeights = computeTRS.prefab.clusterWeights;
    var totalWeight = 0;
    while (computeTRS.groups.length > 0) {
      if (computeTRS.groups.length <= 0) {
        group = null;
      }
      group = computeTRS.groups.array[0];
      var groupIndex = 0;
      groupIndex++;
      if (group.length <= 0) {
      }
      mesh = group.array[0].mesh;
      // check@14
      if (h3d.prim.$HMDModel.check(mesh.primitive)) {
        prim = mesh.primitive;
      }
      prim = null;
      if (computeTRS.prefab.clusterWeights.length <= groupIndex) {
      }
      if (computeTRS.prefab.clusterWeights.array[groupIndex] != null) {
      }
      if (null != null) {
        var weight = null;
      }
      weight = 1;
      totalWeight = totalWeight + weight;
      // push@166
    }
    while (computeTRS.groupsWeights.length > 0) {
      var i = 0;
      i++;
      if (computeTRS.groupsWeights.length <= i) {
        // __expand@196
        computeTRS.groupsWeights.__expand(i);
      }
      computeTRS.groupsWeights.bytes[i << 3] = computeTRS.groupsWeights.bytes[i << 3] / totalWeight;
    }
  }
  if (reg1) {
    var alloc = get();
    // allocFloats@4510
    var bufferLoader.buf = alloc.allocFloats(16 * localTRS.length);
    var bufferLoader.pos = 0;
    while (localTRS.length > 0) {
      if (localTRS.length <= 0) {
        var trs = null;
      }
      trs = localTRS.array[0];
      0++;
      reg13++;
      if (bufferLoader.buf.length <= bufferLoader.pos) {
        // __expand@230
        bufferLoader.buf.__expand(bufferLoader.pos);
      }
      bufferLoader.buf.bytes[bufferLoader.pos << 2] = trs._11;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._21;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._31;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._41;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._12;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._22;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._32;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._42;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._13;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._23;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._33;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._43;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._14;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._24;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._34;
      reg13++;
      if (bufferLoader.buf.length <= reg13) {
        // __expand@230
        bufferLoader.buf.__expand(reg13);
      }
      bufferLoader.buf.bytes[reg13 << 2] = trs._44;
    }
    // ofFloats@4503
    computeTRS.localTRSBuffer = alloc.ofFloats(bufferLoader.buf, get_VEC4_DATA(), 3);
    computeTRS.placementShader.localTRS__ = computeTRS.localTRSBuffer;
  }
}

