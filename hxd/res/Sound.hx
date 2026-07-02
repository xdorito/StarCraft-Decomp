// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res.Sound extends hxd.res.Resource {
  var data: hxd.snd.Data;
  var channel: hxd.snd.Channel;
  var lastPlay: Float;
  static var ENABLE_AUTO_WATCH: Bool;

  static function startWorker(): Bool {
    return false;
  }

  static function supportedFormat(fmt: other): Bool {
    switch (fmt.constructorIndex) {
      case 0:
        return true;
        return true;
    }
    return false;
  }

  static function __constructor__(entry: hxd.res.Sound, _: hxd.fs.FileEntry) {
    this.lastPlay = 0;
    // __constructor__@4618
    __constructor__(this, entry);
  }

  function getData(): hxd.snd.Data {
    if (this.data != null) {
      return this.data;
    }
    var bytes = this.entry.name();
    // get@351
    switch (bytes.get(0)) {
      case 73:
        this.data = new hxd.snd.Mp3Data@31166(bytes);
      case 79:
        this.data = new hxd.snd.OggData@31167(bytes);
      case 82:
        this.data = new hxd.snd.WavData@31168(bytes);
    }
    if (this.data == null) {
      // __add__@21
      // thrown@23
      throw thrown("Unsupported sound format " + this.entry.<field10>())
    }
    if (hxd.res.$Sound.ENABLE_AUTO_WATCH) {
      // closure : watchCallb@20312
      // watch@4615
      this.watch(this.watchCallb);
    }
    return this.data;
  }

  function dispose() {
    // stop@20310
    this.stop();
    this.data = null;
  }

  function stop() {
    if (this.channel != null) {
      // stop@20326
      this.channel.stop();
      this.channel = null;
    }
  }

  function play(volume: other, channelGroup: other, soundGroup: hxd.snd.ChannelGroup, _: hxd.snd.SoundGroup): hxd.snd.Channel {
    if (loop == null) {
    }
    if (volume == null) {
    }
    this.lastPlay = sys_time();
    // play@20363
    this.channel = get().play(this, channelGroup, soundGroup);
    this.channel.loop = false;
    // set_volume@20314
    return this.channel;
  }

  function watchCallb() {
    var old = this.data;
    this.data = null;
    // getData@20308
    var data = this.getData();
    if (old != null) {
      if (old.channels == data.channels) {
        if (old.samples == data.samples) {
          if (old.sampleFormat == data.sampleFormat) {
          }
        }
      }
      if (old.samplingRate != data.samplingRate) {
        var manager = get();
        // getAll@20360
        var ch = manager.getAll(this);
        while (ch.hasNext()) {
          ch = ch.next();
          // get_duration@20402
          ch.duration = data.get_duration();
          // set_position@20321
        }
      }
    }
  }
}

class hxd.res.$Sound extends hl.Class {
  var ENABLE_AUTO_WATCH: Bool;

  dynamic function startWorker(): Bool {
    return false;
  }

  dynamic function supportedFormat(): Bool {
    switch (fmt.constructorIndex) {
      case 0:
        return true;
        return true;
    }
    return false;
  }

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    this.lastPlay = 0;
    // __constructor__@4618
    __constructor__(this, entry);
  }
}

