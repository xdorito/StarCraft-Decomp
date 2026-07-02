// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.online.$Graphite extends hl.Class {
  var isInit: Bool;
  var socket: sys.net.Socket;
  var host: <none>;
  var port: Int;
  var delay: Float;
  var prefix: <none>;
  var thread: sys.thread.Thread;
  var aggregations: haxe.ds.StringMap;
  var averages: haxe.ds.StringMap;
  var prevSentBytes: Int;

  dynamic function set(value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // set@533
    shiro.online.$Graphite.aggregations.set(metric, value);
  }

  dynamic function connect() {
    if (shiro.online.$Graphite.socket != null) {
      return;
    }
    shiro.online.$Graphite.socket = new sys.net.Socket@2662();
    shiro.online.$Graphite.socket.output(new sys.net.Host@3957(shiro.online.$Graphite.host), shiro.online.$Graphite.port);
  }

  dynamic function average(value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // get@532
    var v = shiro.online.$Graphite.averages.get(metric);
    if (v == null) {
      // set@533
      shiro.online.$Graphite.averages.set(metric, {count: 0, sum: 0});
      v = {count: 0, sum: 0};
    }
    v.sum = v.sum + value;
    v.count++;
    v.count = v.count;
  }

  dynamic function update() {
    var t = sys_time();
    // keys@536
    var metric = shiro.online.$Graphite.aggregations.keys();
    while (metric.hasNext()) {
      metric = metric.next();
      // get@532
      // send@19348
      send(metric, shiro.online.$Graphite.aggregations.get(metric), t);
    }
    shiro.online.$Graphite.aggregations = new haxe.ds.StringMap@137();
    // keys@536
    metric = shiro.online.$Graphite.averages.keys();
    while (metric.hasNext()) {
      metric = metric.next();
      // get@532
      // get@532
      // send@19348
      send(metric, shiro.online.$Graphite.averages.get(metric).sum / shiro.online.$Graphite.averages.get(metric).count, t);
    }
    shiro.online.$Graphite.averages = new haxe.ds.StringMap@137();
    disconnect();
  }

  dynamic function max(value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // get@532
    var a = shiro.online.$Graphite.aggregations.get(metric);
    a = if (a == null) {
      value;
    } else {
      // max@394
      max(value, a);
    };
    // set@533
    shiro.online.$Graphite.aggregations.set(metric, a);
  }

  dynamic function send(value: Dynamic, time: other) {
    connect();
    if (time == null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      // write@14325
      shiro.online.$Graphite.socket.write("" + shiro.online.$Graphite.prefix + "." + metric + " " + string(value) + "
");
    } else {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      if (time == null) {
      } else {
        // string@388
      }
      // __add__@21
      // __add__@21
      // write@14325
      shiro.online.$Graphite.socket.write("" + shiro.online.$Graphite.prefix + "." + metric + " " + string(value) + " " + string(time) + "
");
    }
  }

  dynamic function aggregate(value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // get@532
    var a = shiro.online.$Graphite.aggregations.get(metric);
    if (a == null) {
      a = 0;
    }
    a = a + value;
    // set@533
    shiro.online.$Graphite.aggregations.set(metric, a);
  }

  dynamic function min(value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // get@532
    var a = shiro.online.$Graphite.aggregations.get(metric);
    a = if (a == null) {
      value;
    } else {
      // min@393
      min(value, a);
    };
    // set@533
    shiro.online.$Graphite.aggregations.set(metric, a);
  }

  dynamic function init(port: Int, prefix: <none>, delay: other) {
    delay = if (delay == null) {
      5;
    } else {
      delay;
    };
    shiro.online.$Graphite.isInit = true;
    shiro.online.$Graphite.prefix = prefix;
    shiro.online.$Graphite.host = host;
    shiro.online.$Graphite.port = port;
    shiro.online.$Graphite.delay = delay;
    shiro.online.$Graphite.aggregations = new haxe.ds.StringMap@137();
    shiro.online.$Graphite.averages = new haxe.ds.StringMap@137();
    if (shiro.online.$Graphite.thread == null) {
      // closure capture
      <construct0>().0 = delay;
      // closure : <none>@19351
      // create@2856
      shiro.online.$Graphite.thread = create(null, (_: other) -> {
        var nextUpdate = sys_time() + reg0.0;
        while (true) {
          var s = sys_time();
          try {
            update();
          }
          // caught@2493
          var e = caught([missing expr]);
          if (true) {
            // string@388
            // __add__@21
            new dynobj@10325()["fileName"] = "shiro/online/Graphite.hx";
            new dynobj@10325()["lineNumber"] = 37;
            new dynobj@10325()["className"] = "shiro.online.Graphite";
            new dynobj@10325()["methodName"] = "init";
            trace("[GRAPHITE] Failed to update : " + string(e));
          }
          throw [missing expr]
          nextUpdate = s + reg0.0;
          // sys_sleep@486
          sys_sleep(0.1);
        }
      }, null);
      // set_name@2850
    }
  }

  dynamic function disconnect() {
    if (shiro.online.$Graphite.socket == null) {
      return;
    }
    shiro.online.$Graphite.socket.input();
    shiro.online.$Graphite.socket = null;
  }

  dynamic function sampleBaseStats() {
    if (mode == null) {
    }
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    if ("".length > 0) {
      // __add__@21
      mode = "." + "";
    }
    var gcStats = stats();
    // __add__@21
    // set@14419
    set("stats.memory" + mode, gcStats.currentMemory);
    // __add__@21
    // set@14419
    set("stats.allocs" + mode, gcStats.allocationCount);
    var host = get_current();
    if (host != null) {
      // __add__@21
      // set@14419
      set("stats.sentBytes" + mode, host.totalSentBytes - shiro.online.$Graphite.prevSentBytes);
      shiro.online.$Graphite.prevSentBytes = host.totalSentBytes;
    }
  }
}

class shiro.online.Graphite {
  static var isInit: Bool;
  static var socket: sys.net.Socket;
  static var host: <none>;
  static var port: Int;
  static var delay: Float;
  static var prefix: <none>;
  static var thread: sys.thread.Thread;
  static var aggregations: haxe.ds.StringMap;
  static var averages: haxe.ds.StringMap;
  static var prevSentBytes: Int;

  static function set(metric: <none>, value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // set@533
    shiro.online.$Graphite.aggregations.set(metric, value);
  }

  static function connect() {
    if (shiro.online.$Graphite.socket != null) {
      return;
    }
    shiro.online.$Graphite.socket = new sys.net.Socket@2662();
    shiro.online.$Graphite.socket.output(new sys.net.Host@3957(shiro.online.$Graphite.host), shiro.online.$Graphite.port);
  }

  static function average(metric: <none>, value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // get@532
    var v = shiro.online.$Graphite.averages.get(metric);
    if (v == null) {
      // set@533
      shiro.online.$Graphite.averages.set(metric, {count: 0, sum: 0});
      v = {count: 0, sum: 0};
    }
    v.sum = v.sum + value;
    v.count++;
    v.count = v.count;
  }

  static function update() {
    var t = sys_time();
    // keys@536
    var metric = shiro.online.$Graphite.aggregations.keys();
    while (metric.hasNext()) {
      metric = metric.next();
      // get@532
      // send@19348
      send(metric, shiro.online.$Graphite.aggregations.get(metric), t);
    }
    shiro.online.$Graphite.aggregations = new haxe.ds.StringMap@137();
    // keys@536
    metric = shiro.online.$Graphite.averages.keys();
    while (metric.hasNext()) {
      metric = metric.next();
      // get@532
      // get@532
      // send@19348
      send(metric, shiro.online.$Graphite.averages.get(metric).sum / shiro.online.$Graphite.averages.get(metric).count, t);
    }
    shiro.online.$Graphite.averages = new haxe.ds.StringMap@137();
    disconnect();
  }

  static function max(metric: <none>, value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // get@532
    var a = shiro.online.$Graphite.aggregations.get(metric);
    a = if (a == null) {
      value;
    } else {
      // max@394
      max(value, a);
    };
    // set@533
    shiro.online.$Graphite.aggregations.set(metric, a);
  }

  static function send(metric: <none>, value: Dynamic, time: other) {
    connect();
    if (time == null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      // write@14325
      shiro.online.$Graphite.socket.write("" + shiro.online.$Graphite.prefix + "." + metric + " " + string(value) + "
");
    } else {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      if (time == null) {
      } else {
        // string@388
      }
      // __add__@21
      // __add__@21
      // write@14325
      shiro.online.$Graphite.socket.write("" + shiro.online.$Graphite.prefix + "." + metric + " " + string(value) + " " + string(time) + "
");
    }
  }

  static function aggregate(metric: <none>, value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // get@532
    var a = shiro.online.$Graphite.aggregations.get(metric);
    if (a == null) {
      a = 0;
    }
    a = a + value;
    // set@533
    shiro.online.$Graphite.aggregations.set(metric, a);
  }

  static function min(metric: <none>, value: Float) {
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    // get@532
    var a = shiro.online.$Graphite.aggregations.get(metric);
    a = if (a == null) {
      value;
    } else {
      // min@393
      min(value, a);
    };
    // set@533
    shiro.online.$Graphite.aggregations.set(metric, a);
  }

  static function init(host: <none>, port: Int, prefix: <none>, delay: other) {
    delay = if (delay == null) {
      5;
    } else {
      delay;
    };
    shiro.online.$Graphite.isInit = true;
    shiro.online.$Graphite.prefix = prefix;
    shiro.online.$Graphite.host = host;
    shiro.online.$Graphite.port = port;
    shiro.online.$Graphite.delay = delay;
    shiro.online.$Graphite.aggregations = new haxe.ds.StringMap@137();
    shiro.online.$Graphite.averages = new haxe.ds.StringMap@137();
    if (shiro.online.$Graphite.thread == null) {
      // closure capture
      <construct0>().0 = delay;
      // closure : <none>@19351
      // create@2856
      shiro.online.$Graphite.thread = create(null, (_: other) -> {
        var nextUpdate = sys_time() + reg0.0;
        while (true) {
          var s = sys_time();
          try {
            update();
          }
          // caught@2493
          var e = caught([missing expr]);
          if (true) {
            // string@388
            // __add__@21
            new dynobj@10325()["fileName"] = "shiro/online/Graphite.hx";
            new dynobj@10325()["lineNumber"] = 37;
            new dynobj@10325()["className"] = "shiro.online.Graphite";
            new dynobj@10325()["methodName"] = "init";
            trace("[GRAPHITE] Failed to update : " + string(e));
          }
          throw [missing expr]
          nextUpdate = s + reg0.0;
          // sys_sleep@486
          sys_sleep(0.1);
        }
      }, null);
      // set_name@2850
    }
  }

  static function disconnect() {
    if (shiro.online.$Graphite.socket == null) {
      return;
    }
    shiro.online.$Graphite.socket.input();
    shiro.online.$Graphite.socket = null;
  }

  static function sampleBaseStats(mode: <none>) {
    if (mode == null) {
    }
    if (!shiro.online.$Graphite.isInit) {
      return;
    }
    if ("".length > 0) {
      // __add__@21
      mode = "." + "";
    }
    var gcStats = stats();
    // __add__@21
    // set@14419
    set("stats.memory" + mode, gcStats.currentMemory);
    // __add__@21
    // set@14419
    set("stats.allocs" + mode, gcStats.allocationCount);
    var host = get_current();
    if (host != null) {
      // __add__@21
      // set@14419
      set("stats.sentBytes" + mode, host.totalSentBytes - shiro.online.$Graphite.prevSentBytes);
      shiro.online.$Graphite.prevSentBytes = host.totalSentBytes;
    }
  }
}

static function <none>(_: other) {
  var nextUpdate = sys_time() + reg0.0;
  while (true) {
    var s = sys_time();
    try {
      update();
    }
    // caught@2493
    var e = caught([missing expr]);
    if (true) {
      // string@388
      // __add__@21
      new dynobj@10325()["fileName"] = "shiro/online/Graphite.hx";
      new dynobj@10325()["lineNumber"] = 37;
      new dynobj@10325()["className"] = "shiro.online.Graphite";
      new dynobj@10325()["methodName"] = "init";
      trace("[GRAPHITE] Failed to update : " + string(e));
    }
    throw [missing expr]
    nextUpdate = s + reg0.0;
    // sys_sleep@486
    sys_sleep(0.1);
  }
}

