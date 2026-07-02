// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.GraphicsControl {
  static var initQualityPrefs_firstInit: Bool;
  static var needRestart: Bool;

  static function getEnvironmentQuality(): Int {
    var prefs = getQualityPrefs();
    if (prefs.mode == 3) {
      return prefs.environmentDetails;
    }
    return prefs.mode;
  }

  static function applyWindowChanges(app: hxd.App) {
    var prefs = getScreenPrefs();
    var engine = app.engine;
    var window = getInstance();
    var index = prefs.monitorIndex;
    var prevMonitor = window.monitor;
    if (index != null) {
      if (0 > index) {
        index = null;
      }
    }
    if (prefs.displayMode != 0) {
    }
    window.monitor = null;
    switch (prefs.displayMode) {
      case 0:
        var newDisplayMode = 0;
      case 1:
        newDisplayMode = 2;
      case 2:
        newDisplayMode = 1;
    }
    // get_displayMode@2985
    if (window.get_displayMode() == newDisplayMode) {
    }
    if (window.monitor != prevMonitor) {
      // set_displayMode@2986
      if (newDisplayMode == 2) {
        // set_fullScreen@2545
        // set_fullScreen@2545
      }
    }
    // set_vsync@2981
    window.framerate = prefs.framerate;
    var winSize = prefs.resolution;
    if (winSize != null) {
      var width = winSize.width;
      var height = winSize.height;
      // get_currentMonitorIndex@2993
      // getDisplaySettings@2990
      var currentDisplaySettings = getInstance().getDisplaySettings(getInstance().get_currentMonitorIndex());
      if (prefs.displayMode == 2) {
        while (currentDisplaySettings.length > 0) {
          if (currentDisplaySettings.length <= 0) {
          }
          0++;
          if (currentDisplaySettings.array[0].width == width) {
            if (currentDisplaySettings.array[0].height == height) {
              if (prefs.framerate != null) {
                if (prefs.framerate == currentDisplaySettings.array[0].framerate) {
                  break;
                }
              }
            }
          }
        }
      }
      if (false) {
        // get_currentMonitorIndex@2993
        // getCurrentDisplaySetting@2989
        var bestMatch = getInstance().getCurrentDisplaySetting(getInstance().get_currentMonitorIndex(), true);
        if (bestMatch != null) {
          width = bestMatch.width;
          height = bestMatch.height;
        } else {
          if (reg18.length > 0) {
            if (reg18.length <= 0) {
            }
            width = reg18.array[0].width;
            if (reg18.length <= 0) {
            }
            height = reg18.array[0].height;
          }
        }
      }
      if (prefs.displayMode != 1) {
        // resize@2965
        window.resize(width, height);
      }
    }
    if (prefs.displayMode == 0) {
      // center@3013
      window.window.center(false);
    }
    app.engine();
  }

  static function getScreenPrefs(): other {
    if ($Main.PREFS.screenPrefs != null) {
      return $Main.PREFS.screenPrefs;
    }
    return getDefaultScreenPrefs();
  }

  static function getTextureQuality(): Int {
    var prefs = getQualityPrefs();
    if (prefs.mode == 3) {
      return prefs.textureQuality;
    }
    return prefs.mode;
  }

  static function isQualityCustom(prefs: other): Bool {
    if (prefs != null) {
    }
    if (null != null) {
    }
    if (null == 3) {
    }
    return false;
  }

  static function getDefaultQualityPrefs(mode: other): other {
    mode = if (mode == null) {
      2;
    } else {
      mode;
    };
    switch (mode) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Mode " + mode + " has no presets defined")
        return {ambientOcclusion: 0, clouds: 0, dlssMode: 0, environmentDetails: 0, mode: 0, shadows: 0, textureQuality: 0};
        return {ambientOcclusion: 1, clouds: 1, dlssMode: 0, environmentDetails: 1, mode: 1, shadows: 1, textureQuality: 1};
        return {ambientOcclusion: 1, clouds: 1, dlssMode: 0, environmentDetails: 2, mode: 2, shadows: 1, textureQuality: 2};
    }
  }

  static function getShadowsQuality(): Int {
    var prefs = getQualityPrefs();
    if (prefs.mode == 3) {
      return prefs.shadows;
    }
    if (prefs.mode > 0) {
      return 1;
    }
    return 0;
  }

  static function detectQualityPrefs(): other {
    var driver = if (h3d.$Engine.CURRENT != null) {
      h3d.$Engine.CURRENT.driver;
    } else {
      null;
    };
    if (driver == null) {
      return null;
    }
    var maxVRAM = h3d.$Engine.CURRENT.driver.<field6>().total;
    // getDefaultQualityPrefs@15963
    return getDefaultQualityPrefs(0);
    // getDefaultQualityPrefs@15963
    return getDefaultQualityPrefs(1);
    // getDefaultQualityPrefs@15963
    return getDefaultQualityPrefs(2);
  }

  static function getDlssMode(): Int {
    var prefs = getQualityPrefs();
    return prefs.dlssMode;
  }

  static function getCloudsQuality(): Int {
    var prefs = getQualityPrefs();
    if (prefs.mode == 3) {
      return prefs.clouds;
    }
    if (prefs.mode > 0) {
      return 1;
    }
    return 0;
  }

  static function isSSAOEnabled(): Bool {
    var prefs = getQualityPrefs();
    if (prefs.mode == 3) {
      if (prefs.ambientOcclusion > 0) {
      }
      return false;
    }
    if (prefs.mode > 0) {
    }
    return false;
  }

  static function initQualityPrefs() {
    if ($Main.PREFS.qualityPrefs == null) {
      $Main.PREFS.qualityPrefs = detectQualityPrefs();
    }
    if (gfx.$GraphicsControl.initQualityPrefs_firstInit) {
      gfx.$GraphicsControl.initQualityPrefs_firstInit = false;
      switch (getTextureQuality()) {
        case 0:
        case 1:
      }
      hxd.res.$Image.MIPMAP_MAX_SIZE = 1024;
    }
  }

  static function getDefaultScreenPrefs(): other {
    new dynobj@10325()["displayMode"] = 1;
    new dynobj@10325()["monitorIndex"] = -1;
    new dynobj@10325()["vsync"] = true;
    return new dynobj@10325();
  }

  static function getQualityPrefs(): other {
    if ($Main.PREFS.qualityPrefs != null) {
      return $Main.PREFS.qualityPrefs;
    }
    // getDefaultQualityPrefs@15963
    return getDefaultQualityPrefs(null);
  }
}

