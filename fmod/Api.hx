// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class fmod.Event {
  var desc: other;
  var inst: other;
  var attributes: other;
  var context: fmod.ProgrammerSoundContext;
  var added: Bool;

  static function __constructor__(desc: fmod.Event, _: other) {
    this.added = false;
    this.desc = desc;
    // studio_eventdescription_create_instance@28524
    this.inst = studio_eventdescription_create_instance(desc);
    this.attributes = new fmod.F3DAttributes@1206();
    this.attributes.forward.x = new fmod.FVectorImpl@8955(0, 0, 1).x;
    this.attributes.forward.y = new fmod.FVectorImpl@8955(0, 0, 1).y;
    this.attributes.forward.z = new fmod.FVectorImpl@8955(0, 0, 1).z;
    this.attributes.up.x = new fmod.FVectorImpl@8955(0, 1, 0).x;
    this.attributes.up.y = new fmod.FVectorImpl@8955(0, 1, 0).y;
    this.attributes.up.z = new fmod.FVectorImpl@8955(0, 1, 0).z;
  }

  function play(_: <none>) {
    if (!this.added) {
      this.added = true;
      // register@16624
      register(this);
    }
    if (this.context != null) {
      if (dialogueKey != null) {
        // toUtf8@11
        this.context.dialogueKey = dialogueKey.toUtf8();
      }
    }
    if (this.inst != null) {
      // studio_eventinstance_is_valid@27173
    }
    if (!studio_eventinstance_is_valid(this.inst)) {
      // studio_eventdescription_create_instance@28524
      this.inst = studio_eventdescription_create_instance(this.desc);
    }
    // studio_eventinstance_start@28525
  }

  function stop(_: other) {
    mode = if (mode == null) {
      0;
    } else {
      mode;
    };
    if (this.inst != null) {
      // studio_eventinstance_stop@28526
    }
  }

  function release() {
    if (this.inst != null) {
      // studio_eventinstance_release@28527
    }
  }

  function clearHandle() {
    this.inst = null;
    this.context = null;
  }

  function getPath(): <none> {
    // studio_eventdescription_get_path@28528
    var len = studio_eventdescription_get_path(this.desc, null, 0);
    // alloc_bytes@25
    var path = alloc_bytes(len);
    // studio_eventdescription_get_path@28528
    // fromUTF8@19
    return fromUTF8(path);
  }

  function getLength(): Int {
    // studio_eventdescription_get_length@28529
    return studio_eventdescription_get_length(this.desc);
  }

  function getMinDistance(): other {
    // studio_eventdescription_get_min_distance@28530
    return studio_eventdescription_get_min_distance(this.desc);
  }

  function getMaxDistance(): other {
    // studio_eventdescription_get_max_distance@28531
    return studio_eventdescription_get_max_distance(this.desc);
  }

  function isOneshot(): Bool {
    // studio_eventdescription_is_oneshot@28532
    return studio_eventdescription_is_oneshot(this.desc);
  }

  function getTimelinePosition(): Int {
    // studio_eventinstance_get_timeline_position@28533
    return studio_eventinstance_get_timeline_position(this.inst);
  }

  function setTimelinePosition(_: Int) {
    // studio_eventinstance_set_timeline_position@28534
  }

  function getPlaybackState(): Int {
    // studio_eventinstance_get_playback_state@27174
    return studio_eventinstance_get_playback_state(this.inst);
  }

  function getParameter(_: <none>): other {
    // toUtf8@11
    // studio_eventinstance_get_parameter_by_name@28535
    return studio_eventinstance_get_parameter_by_name(this.inst, name.toUtf8());
  }

  function setParameter(value: <none>, _: Float): Bool {
    // toUtf8@11
    // studio_eventinstance_set_parameter_by_name@28536
    return studio_eventinstance_set_parameter_by_name(this.inst, name.toUtf8(), value, false);
  }

  function setParameterWithLabel(value: <none>, _: <none>): Bool {
    // toUtf8@11
    // toUtf8@11
    // studio_eventinstance_set_parameter_by_name_with_label@28537
    return studio_eventinstance_set_parameter_by_name_with_label(this.inst, name.toUtf8(), value.toUtf8(), false);
  }

  function hasParameter(_: <none>): Bool {
    // studio_eventdescription_get_parameter_description_count@28538
    var count = studio_eventdescription_get_parameter_description_count(this.desc);
    while (count > 0) {
      var i = 0;
      i++;
      // studio_eventdescription_get_parameter_description_name_by_index@28539
      // fromUTF8@19
      var pname = fromUTF8(studio_eventdescription_get_parameter_description_name_by_index(this.desc, i));
      if (name == pname) {
        return true;
      }
    }
    return false;
  }

  function getParameterDescriptionCount(): Int {
    // studio_eventdescription_get_parameter_description_count@28538
    return studio_eventdescription_get_parameter_description_count(this.desc);
  }

  function getParameterDescriptionNameByIndex(_: Int): <none> {
    // studio_eventdescription_get_parameter_description_name_by_index@28539
    // fromUTF8@19
    return fromUTF8(studio_eventdescription_get_parameter_description_name_by_index(this.desc, i));
  }

  function enableProgrammerSound() {
    if (this.context == null) {
      // studio_eventinstance_get_system@28540
      var system = studio_eventinstance_get_system(this.inst);
      this.context = new fmod.ProgrammerSoundContext@1208(system);
      // studio_eventinstance_set_user_data@28541
      // studio_eventinstance_set_callback@28542
    }
  }

  function remove() {
    // studio_eventinstance_is_valid@27173
    if (studio_eventinstance_is_valid(this.inst)) {
      // studio_eventinstance_get_playback_state@27174
      if (studio_eventinstance_get_playback_state(this.inst) != 2) {
        // stop@8227
        this.stop(null);
      }
    }
    // studio_eventinstance_is_valid@27173
    if (studio_eventinstance_is_valid(this.inst)) {
      // release@8228
      this.release();
    }
    // clearHandle@8229
    this.clearHandle();
    // unregister@16625
    unregister(this);
    this.added = false;
  }

  function update(_: Float) {}

  function isActive(): Bool {
    // studio_eventinstance_is_valid@27173
    if (studio_eventinstance_is_valid(this.inst)) {
      // studio_eventinstance_get_playback_state@27174
    }
    if (studio_eventinstance_get_playback_state(this.inst) != 2) {
    }
    return false;
  }

  function setTransform(_: h3d.MatrixImpl) {
    if (this.attributes == null) {
      return;
    }
    var position.x = 0;
    var position.y = 0;
    var position.z = 0;
    position.x = mat._41;
    position.y = mat._42;
    position.z = mat._43;
    var up.x = mat._31;
    var up.y = mat._32;
    var up.z = mat._33;
    // math_sqrt@15808
    up.x = up.x * 1 / math_sqrt(0);
    up.y = up.y * 1 / math_sqrt(0);
    up.z = up.z * 1 / math_sqrt(0);
    var front.x = mat._11;
    var front.y = mat._12;
    var front.z = mat._13;
    // math_sqrt@15808
    front.x = front.x * 1 / math_sqrt(0);
    front.y = front.y * 1 / math_sqrt(0);
    front.z = front.z * 1 / math_sqrt(0);
    this.attributes.position.x = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).x;
    this.attributes.position.y = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).y;
    this.attributes.position.z = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).z;
    this.attributes.up.x = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).x;
    this.attributes.up.y = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).y;
    this.attributes.up.z = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).z;
    this.attributes.forward.x = new fmod.FVectorImpl@8955(front.x, front.z, -front.y).x;
    this.attributes.forward.y = new fmod.FVectorImpl@8955(front.x, front.z, -front.y).y;
    this.attributes.forward.z = new fmod.FVectorImpl@8955(front.x, front.z, -front.y).z;
    if (this.inst == null) {
      return;
    }
    // studio_eventinstance_set_3d_attributes@28543
  }

  function setPosition(_: h3d.VectorImpl) {
    if (this.attributes == null) {
      return;
    }
    this.attributes.position.x = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).x;
    this.attributes.position.y = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).y;
    this.attributes.position.z = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).z;
    if (this.inst == null) {
      return;
    }
    // studio_eventinstance_set_3d_attributes@28543
  }
}

class fmod.$Event extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.added = false;
    this.desc = desc;
    // studio_eventdescription_create_instance@28524
    this.inst = studio_eventdescription_create_instance(desc);
    this.attributes = new fmod.F3DAttributes@1206();
    this.attributes.forward.x = new fmod.FVectorImpl@8955(0, 0, 1).x;
    this.attributes.forward.y = new fmod.FVectorImpl@8955(0, 0, 1).y;
    this.attributes.forward.z = new fmod.FVectorImpl@8955(0, 0, 1).z;
    this.attributes.up.x = new fmod.FVectorImpl@8955(0, 1, 0).x;
    this.attributes.up.y = new fmod.FVectorImpl@8955(0, 1, 0).y;
    this.attributes.up.z = new fmod.FVectorImpl@8955(0, 1, 0).z;
  }
}

class fmod.$MeteringDsp extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.bus = bus;
  }
}

class fmod.$Api extends hl.Class {
  var DEFAULT_INIT_FLAGS: Int;
  var DEFAULT_CORE_INIT_FLAGS: Int;
  var LOAD_BANK_MEMORY: Bool;
  var DEBUG_FLAGS: Int;
  var MAX_CHANNELS: Int;
  var initialized: Bool;
  var system: other;
  var basePath: <none>;
  var loadedBanks: haxe.ds.StringMap;
  var cacheEventDescriptions: haxe.ds.StringMap;
  var objects: hl.types.ArrayObj;
  var cameraAttributes: other;

  dynamic function getListenerPosition(): h3d.VectorImpl {
    if (fmod.$Api.cameraAttributes != null) {
    }
    if (null != null) {
      return new h3d.VectorImpl@664(null.x, -null.z, null.y);
    }
    return new h3d.VectorImpl@664(0, 0, 0);
  }

  dynamic function getBankLoadingState(): Int {
    if (!fmod.$Api.initialized) {
      return 4;
    }
    // get@532
    var bank = fmod.$Api.loadedBanks.get(name);
    if (bank == null) {
      return 4;
    }
    // studio_bank_get_loading_state@28559
    return studio_bank_get_loading_state(bank);
  }

  dynamic function getVcaVolume(): other {
    // toUtf8@11
    // studio_system_get_vca@28565
    // studio_vca_get_volume@28566
    return studio_vca_get_volume(studio_system_get_vca(fmod.$Api.system, name.toUtf8()));
  }

  dynamic function setVcaVolume(volume: Float) {
    if (!fmod.$Api.initialized) {
      return;
    }
    // toUtf8@11
    // studio_system_get_vca@28565
    // studio_vca_set_volume@28567
  }

  dynamic function getBusVolume(): other {
    // toUtf8@11
    // studio_system_get_bus@28562
    // studio_bus_get_volume@28563
    return studio_bus_get_volume(studio_system_get_bus(fmod.$Api.system, name.toUtf8()));
  }

  dynamic function unloadBank() {
    if (!fmod.$Api.initialized) {
      return;
    }
    // get@532
    var bank = fmod.$Api.loadedBanks.get(name);
    if (bank != null) {
      // studio_bank_unload@28558
      // remove@535
    }
  }

  dynamic function setCameraListenerPosition(camDistance: Float, attenuationPt: h3d.VectorImpl) {
    if (!fmod.$Api.initialized) {
      return;
    }
    if (fmod.$Api.cameraAttributes == null) {
      fmod.$Api.cameraAttributes = new fmod.F3DAttributes@1206();
    }
    var forward.x = 0;
    var forward.y = 0;
    var forward.z = 0;
    if (camera.directions == null) {
      camera.directions = new h3d.MatrixImpl@649();
    }
    if (camera.initFlag && 8 == 0) {
      // calcDirections@4116
      camera.calcDirections();
    }
    forward.x = camera.directions._11;
    forward.y = camera.directions._12;
    forward.z = camera.directions._13;
    var up.x = 0;
    var up.y = 0;
    var up.z = 0;
    if (camera.directions == null) {
      camera.directions = new h3d.MatrixImpl@649();
    }
    if (camera.initFlag && 8 == 0) {
      // calcDirections@4116
      camera.calcDirections();
    }
    up.x = camera.directions._31;
    up.y = camera.directions._32;
    up.z = camera.directions._33;
    var position.x = camera.pos.x + forward.x * camDistance;
    var position.y = camera.pos.y + forward.y * camDistance;
    var position.z = camera.pos.z + forward.z * camDistance;
    if (forward.x == 0) {
      if (forward.y == 0) {
      }
    }
    if (forward.z != 0) {
      fmod.$Api.cameraAttributes.position.x = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).x;
      fmod.$Api.cameraAttributes.position.y = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).y;
      fmod.$Api.cameraAttributes.position.z = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).z;
      fmod.$Api.cameraAttributes.forward.x = new fmod.FVectorImpl@8955(forward.x, forward.z, -forward.y).x;
      fmod.$Api.cameraAttributes.forward.y = new fmod.FVectorImpl@8955(forward.x, forward.z, -forward.y).y;
      fmod.$Api.cameraAttributes.forward.z = new fmod.FVectorImpl@8955(forward.x, forward.z, -forward.y).z;
      fmod.$Api.cameraAttributes.up.x = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).x;
      fmod.$Api.cameraAttributes.up.y = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).y;
      fmod.$Api.cameraAttributes.up.z = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).z;
      // studio_system_set_listener_attributes@28573
    }
  }

  dynamic function loadBank(flags: other) {
    flags = if (flags == null) {
      0;
    } else {
      flags;
    };
    if (!fmod.$Api.initialized) {
      return;
    }
    var bank = null;
    // __add__@21
    var p = fmod.$Api.basePath + name;
    bank = if (fmod.$Api.LOAD_BANK_MEMORY) {
      // getBytes@15993
      var bytes = getBytes(p);
      // studio_system_load_bank_memory@28556
      studio_system_load_bank_memory(fmod.$Api.system, bytes.b, bytes.length, 0, flags);
    } else {
      // toUtf8@11
      // studio_system_load_bank_file@28557
      studio_system_load_bank_file(fmod.$Api.system, p.toUtf8(), flags);
    };
    if (bank != null) {
      // set@533
      fmod.$Api.loadedBanks.set(name, bank);
    }
  }

  dynamic function getGlobalParameter(): other {
    // toUtf8@11
    // studio_system_get_parameter_by_name@28569
    return studio_system_get_parameter_by_name(fmod.$Api.system, name.toUtf8());
  }

  dynamic function release() {
    if (!fmod.$Api.initialized) {
      return;
    }
    fmod.$Api.initialized = false;
    // studio_system_release@28555
    fmod.$Api.basePath = "";
    fmod.$Api.loadedBanks = new haxe.ds.StringMap@137();
  }

  dynamic function getEvent(): fmod.Event {
    if (!fmod.$Api.initialized) {
      return null;
    }
    // getEventDescription@16619
    var ed = getEventDescription(name);
    if (ed == null) {
      return null;
    }
    return new fmod.Event@1203(ed);
  }

  dynamic function setGlobalParameterWithLabel(value: <none>): Bool {
    // toUtf8@11
    // toUtf8@11
    // studio_system_set_parameter_by_name_with_label@28571
    return studio_system_set_parameter_by_name_with_label(fmod.$Api.system, name.toUtf8(), value.toUtf8(), false);
  }

  dynamic function getBus(): other {
    // toUtf8@11
    // studio_system_get_bus@28562
    return studio_system_get_bus(fmod.$Api.system, name.toUtf8());
  }

  dynamic function set_DEBUG_FLAGS(): Int {
    // set_debug_flags@28552
    set_debug_flags(flags);
    fmod.$Api.DEBUG_FLAGS = flags;
    return flags;
  }

  dynamic function register() {
    // push@64
  }

  dynamic function getEventDescription(): other {
    if (!fmod.$Api.initialized) {
      return null;
    }
    // get@532
    var ed = fmod.$Api.cacheEventDescriptions.get(name);
    if (ed == null) {
      // toUtf8@11
      // studio_system_get_event@28568
      ed = studio_system_get_event(fmod.$Api.system, name.toUtf8());
    }
    if (ed == null) {
      return null;
    }
    // set@533
    fmod.$Api.cacheEventDescriptions.set(name, ed);
    return ed;
  }

  dynamic function getBankEventList(): hl.types.ArrayObj {
    if (!fmod.$Api.initialized) {
      return null;
    }
    // get@532
    var bank = fmod.$Api.loadedBanks.get(name);
    if (bank == null) {
      return null;
    }
    // studio_bank_get_event_count@28560
    var count = studio_bank_get_event_count(bank);
    // alloc_array@333
    var arr = alloc_array([missing expr], count);
    // studio_bank_get_event_list@28561
    // alloc_array@333
    // <none>@334
    while (arr.length > 0) {
      var ed = arr[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function update() {
    if (!fmod.$Api.initialized) {
      return;
    }
    var i = 0;
    while (fmod.$Api.objects.length > i) {
      if (fmod.$Api.objects.length <= i) {
        var o = null;
      }
      o = fmod.$Api.objects.array[i];
      // studio_eventinstance_is_valid@27173
      if (studio_eventinstance_is_valid(o.inst)) {
        // studio_eventinstance_get_playback_state@27174
      }
      if (studio_eventinstance_get_playback_state(o.inst) == 2) {
        // remove@8245
        o.remove();
        continue;
      }
      o.inst(dt);
      i++;
    }
    // studio_system_update@28572
  }

  dynamic function getVCA(): other {
    // toUtf8@11
    // studio_system_get_vca@28565
    return studio_system_get_vca(fmod.$Api.system, name.toUtf8());
  }

  dynamic function setBusVolume(volume: Float) {
    if (!fmod.$Api.initialized) {
      return;
    }
    // toUtf8@11
    // studio_system_get_bus@28562
    // studio_bus_set_volume@28564
  }

  dynamic function setGlobalParameter(value: Float): Bool {
    // toUtf8@11
    // studio_system_set_parameter_by_name@28570
    return studio_system_set_parameter_by_name(fmod.$Api.system, name.toUtf8(), value, false);
  }

  dynamic function unregister() {
    var i = fmod.$Api.objects.length;
    while (i > 0) {
      reg5--;
      if (fmod.$Api.objects.length <= reg5) {
      }
      if (fmod.$Api.objects.array[reg5] == o) {
        if (reg5 == fmod.$Api.objects.length - 1) {
          // pop@63
        }
        // pop@63
        var last = fmod.$Api.objects.pop();
        if (fmod.$Api.objects.length <= reg5) {
          // __expand@84
          fmod.$Api.objects.__expand(reg5);
        }
        fmod.$Api.objects.array[reg5] = last;
        break;
      }
    }
  }

  dynamic function init(masterBank: <none>): Bool {
    if (fmod.$Api.initialized) {
      return false;
    }
    fmod.$Api.system = studio_system_create();
    // studio_system_initialize@28554
    // __add__@21
    fmod.$Api.basePath = path + "/";
    fmod.$Api.loadedBanks = new haxe.ds.StringMap@137();
    fmod.$Api.initialized = true;
    // loadBank@16609
    loadBank(masterBank, null);
    return true;
  }

  dynamic function getMeteringDspFromBus(): fmod.MeteringDsp {
    return new fmod.MeteringDsp@3408([missing expr]);
  }
}

class fmod.MeteringDsp {
  var bus: other;
  var dsp: other;

  static function __constructor__(bus: fmod.MeteringDsp, _: other) {
    this.bus = bus;
  }

  function enable() {
    // studio_bus_lock_channel_group@28544
    // studio_system_flush_commands@28545
    // studio_bus_get_channel_group@28546
    var group = studio_bus_get_channel_group(this.bus);
    // channelgroup_get_dsp@28547
    this.dsp = channelgroup_get_dsp(group, 0);
    // dsp_set_metering_enabled@28548
  }

  function disable() {
    if (this.dsp != null) {
      // dsp_set_metering_enabled@28548
      this.dsp = null;
    }
    if (this.bus != null) {
      // studio_bus_unlock_channel_group@28549
    }
  }

  function getInputVolume(): Float {
    if (this.dsp == null) {
      return 0;
    }
    // dsp_get_input_metering_volume@28550
    return dsp_get_input_metering_volume(this.dsp);
  }

  function getOutputVolume(): Float {
    if (this.dsp == null) {
      return 0;
    }
    // dsp_get_output_metering_volume@28551
    return dsp_get_output_metering_volume(this.dsp);
  }
}

class fmod.Api {
  static var DEFAULT_INIT_FLAGS: Int;
  static var DEFAULT_CORE_INIT_FLAGS: Int;
  static var LOAD_BANK_MEMORY: Bool;
  static var DEBUG_FLAGS: Int;
  static var MAX_CHANNELS: Int;
  static var initialized: Bool;
  static var system: other;
  static var basePath: <none>;
  static var loadedBanks: haxe.ds.StringMap;
  static var cacheEventDescriptions: haxe.ds.StringMap;
  static var objects: hl.types.ArrayObj;
  static var cameraAttributes: other;

  static function getListenerPosition(): h3d.VectorImpl {
    if (fmod.$Api.cameraAttributes != null) {
    }
    if (null != null) {
      return new h3d.VectorImpl@664(null.x, -null.z, null.y);
    }
    return new h3d.VectorImpl@664(0, 0, 0);
  }

  static function getBankLoadingState(name: <none>): Int {
    if (!fmod.$Api.initialized) {
      return 4;
    }
    // get@532
    var bank = fmod.$Api.loadedBanks.get(name);
    if (bank == null) {
      return 4;
    }
    // studio_bank_get_loading_state@28559
    return studio_bank_get_loading_state(bank);
  }

  static function getVcaVolume(name: <none>): other {
    // toUtf8@11
    // studio_system_get_vca@28565
    // studio_vca_get_volume@28566
    return studio_vca_get_volume(studio_system_get_vca(fmod.$Api.system, name.toUtf8()));
  }

  static function setVcaVolume(name: <none>, volume: Float) {
    if (!fmod.$Api.initialized) {
      return;
    }
    // toUtf8@11
    // studio_system_get_vca@28565
    // studio_vca_set_volume@28567
  }

  static function getBusVolume(name: <none>): other {
    // toUtf8@11
    // studio_system_get_bus@28562
    // studio_bus_get_volume@28563
    return studio_bus_get_volume(studio_system_get_bus(fmod.$Api.system, name.toUtf8()));
  }

  static function unloadBank(name: <none>) {
    if (!fmod.$Api.initialized) {
      return;
    }
    // get@532
    var bank = fmod.$Api.loadedBanks.get(name);
    if (bank != null) {
      // studio_bank_unload@28558
      // remove@535
    }
  }

  static function setCameraListenerPosition(camera: h3d.Camera, camDistance: Float, attenuationPt: h3d.VectorImpl) {
    if (!fmod.$Api.initialized) {
      return;
    }
    if (fmod.$Api.cameraAttributes == null) {
      fmod.$Api.cameraAttributes = new fmod.F3DAttributes@1206();
    }
    var forward.x = 0;
    var forward.y = 0;
    var forward.z = 0;
    if (camera.directions == null) {
      camera.directions = new h3d.MatrixImpl@649();
    }
    if (camera.initFlag && 8 == 0) {
      // calcDirections@4116
      camera.calcDirections();
    }
    forward.x = camera.directions._11;
    forward.y = camera.directions._12;
    forward.z = camera.directions._13;
    var up.x = 0;
    var up.y = 0;
    var up.z = 0;
    if (camera.directions == null) {
      camera.directions = new h3d.MatrixImpl@649();
    }
    if (camera.initFlag && 8 == 0) {
      // calcDirections@4116
      camera.calcDirections();
    }
    up.x = camera.directions._31;
    up.y = camera.directions._32;
    up.z = camera.directions._33;
    var position.x = camera.pos.x + forward.x * camDistance;
    var position.y = camera.pos.y + forward.y * camDistance;
    var position.z = camera.pos.z + forward.z * camDistance;
    if (forward.x == 0) {
      if (forward.y == 0) {
      }
    }
    if (forward.z != 0) {
      fmod.$Api.cameraAttributes.position.x = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).x;
      fmod.$Api.cameraAttributes.position.y = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).y;
      fmod.$Api.cameraAttributes.position.z = new fmod.FVectorImpl@8955(position.x, position.z, -position.y).z;
      fmod.$Api.cameraAttributes.forward.x = new fmod.FVectorImpl@8955(forward.x, forward.z, -forward.y).x;
      fmod.$Api.cameraAttributes.forward.y = new fmod.FVectorImpl@8955(forward.x, forward.z, -forward.y).y;
      fmod.$Api.cameraAttributes.forward.z = new fmod.FVectorImpl@8955(forward.x, forward.z, -forward.y).z;
      fmod.$Api.cameraAttributes.up.x = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).x;
      fmod.$Api.cameraAttributes.up.y = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).y;
      fmod.$Api.cameraAttributes.up.z = new fmod.FVectorImpl@8955(up.x, up.z, -up.y).z;
      // studio_system_set_listener_attributes@28573
    }
  }

  static function loadBank(name: <none>, flags: other) {
    flags = if (flags == null) {
      0;
    } else {
      flags;
    };
    if (!fmod.$Api.initialized) {
      return;
    }
    var bank = null;
    // __add__@21
    var p = fmod.$Api.basePath + name;
    bank = if (fmod.$Api.LOAD_BANK_MEMORY) {
      // getBytes@15993
      var bytes = getBytes(p);
      // studio_system_load_bank_memory@28556
      studio_system_load_bank_memory(fmod.$Api.system, bytes.b, bytes.length, 0, flags);
    } else {
      // toUtf8@11
      // studio_system_load_bank_file@28557
      studio_system_load_bank_file(fmod.$Api.system, p.toUtf8(), flags);
    };
    if (bank != null) {
      // set@533
      fmod.$Api.loadedBanks.set(name, bank);
    }
  }

  static function getGlobalParameter(name: <none>): other {
    // toUtf8@11
    // studio_system_get_parameter_by_name@28569
    return studio_system_get_parameter_by_name(fmod.$Api.system, name.toUtf8());
  }

  static function release() {
    if (!fmod.$Api.initialized) {
      return;
    }
    fmod.$Api.initialized = false;
    // studio_system_release@28555
    fmod.$Api.basePath = "";
    fmod.$Api.loadedBanks = new haxe.ds.StringMap@137();
  }

  static function getEvent(name: <none>): fmod.Event {
    if (!fmod.$Api.initialized) {
      return null;
    }
    // getEventDescription@16619
    var ed = getEventDescription(name);
    if (ed == null) {
      return null;
    }
    return new fmod.Event@1203(ed);
  }

  static function setGlobalParameterWithLabel(name: <none>, value: <none>): Bool {
    // toUtf8@11
    // toUtf8@11
    // studio_system_set_parameter_by_name_with_label@28571
    return studio_system_set_parameter_by_name_with_label(fmod.$Api.system, name.toUtf8(), value.toUtf8(), false);
  }

  static function getBus(name: <none>): other {
    // toUtf8@11
    // studio_system_get_bus@28562
    return studio_system_get_bus(fmod.$Api.system, name.toUtf8());
  }

  static function set_DEBUG_FLAGS(flags: Int): Int {
    // set_debug_flags@28552
    set_debug_flags(flags);
    fmod.$Api.DEBUG_FLAGS = flags;
    return flags;
  }

  static function register(o: fmod.Event) {
    // push@64
  }

  static function getEventDescription(name: <none>): other {
    if (!fmod.$Api.initialized) {
      return null;
    }
    // get@532
    var ed = fmod.$Api.cacheEventDescriptions.get(name);
    if (ed == null) {
      // toUtf8@11
      // studio_system_get_event@28568
      ed = studio_system_get_event(fmod.$Api.system, name.toUtf8());
    }
    if (ed == null) {
      return null;
    }
    // set@533
    fmod.$Api.cacheEventDescriptions.set(name, ed);
    return ed;
  }

  static function getBankEventList(name: <none>): hl.types.ArrayObj {
    if (!fmod.$Api.initialized) {
      return null;
    }
    // get@532
    var bank = fmod.$Api.loadedBanks.get(name);
    if (bank == null) {
      return null;
    }
    // studio_bank_get_event_count@28560
    var count = studio_bank_get_event_count(bank);
    // alloc_array@333
    var arr = alloc_array([missing expr], count);
    // studio_bank_get_event_list@28561
    // alloc_array@333
    // <none>@334
    while (arr.length > 0) {
      var ed = arr[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function update(dt: Float) {
    if (!fmod.$Api.initialized) {
      return;
    }
    var i = 0;
    while (fmod.$Api.objects.length > i) {
      if (fmod.$Api.objects.length <= i) {
        var o = null;
      }
      o = fmod.$Api.objects.array[i];
      // studio_eventinstance_is_valid@27173
      if (studio_eventinstance_is_valid(o.inst)) {
        // studio_eventinstance_get_playback_state@27174
      }
      if (studio_eventinstance_get_playback_state(o.inst) == 2) {
        // remove@8245
        o.remove();
        continue;
      }
      o.inst(dt);
      i++;
    }
    // studio_system_update@28572
  }

  static function getVCA(name: <none>): other {
    // toUtf8@11
    // studio_system_get_vca@28565
    return studio_system_get_vca(fmod.$Api.system, name.toUtf8());
  }

  static function setBusVolume(name: <none>, volume: Float) {
    if (!fmod.$Api.initialized) {
      return;
    }
    // toUtf8@11
    // studio_system_get_bus@28562
    // studio_bus_set_volume@28564
  }

  static function setGlobalParameter(name: <none>, value: Float): Bool {
    // toUtf8@11
    // studio_system_set_parameter_by_name@28570
    return studio_system_set_parameter_by_name(fmod.$Api.system, name.toUtf8(), value, false);
  }

  static function unregister(o: fmod.Event) {
    var i = fmod.$Api.objects.length;
    while (i > 0) {
      reg5--;
      if (fmod.$Api.objects.length <= reg5) {
      }
      if (fmod.$Api.objects.array[reg5] == o) {
        if (reg5 == fmod.$Api.objects.length - 1) {
          // pop@63
        }
        // pop@63
        var last = fmod.$Api.objects.pop();
        if (fmod.$Api.objects.length <= reg5) {
          // __expand@84
          fmod.$Api.objects.__expand(reg5);
        }
        fmod.$Api.objects.array[reg5] = last;
        break;
      }
    }
  }

  static function init(path: <none>, masterBank: <none>): Bool {
    if (fmod.$Api.initialized) {
      return false;
    }
    fmod.$Api.system = studio_system_create();
    // studio_system_initialize@28554
    // __add__@21
    fmod.$Api.basePath = path + "/";
    fmod.$Api.loadedBanks = new haxe.ds.StringMap@137();
    fmod.$Api.initialized = true;
    // loadBank@16609
    loadBank(masterBank, null);
    return true;
  }

  static function getMeteringDspFromBus(name: <none>): fmod.MeteringDsp {
    return new fmod.MeteringDsp@3408([missing expr]);
  }
}

