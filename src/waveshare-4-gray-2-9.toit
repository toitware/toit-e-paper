// Copyright (C) 2023 Toitware ApS. All rights reserved.
// Use of this source code is governed by an MIT-style license that can be
// found in the LICENSE file.

// Driver for the Waveshare 2.9 inch e-paper.  This is a 296x128 two-color
// display as used in the Adafruit MagTag.

import gpio
import spi

import .four-gray

WAVESHARE-E-PAPER-2-9-WIDTH_ ::= 296
WAVESHARE-E-PAPER-2-9-HEIGHT_ ::= 128

class Waveshare4Gray29 extends EPaper4Grey:
  /**
  Creates a driver for the Waveshare 2.9 inch 4-gray e-paper display.

  The $reset and $busy pins are GPIO numbers. Passing a $gpio.Pin is deprecated;
    provide the integer GPIO number instead.
  */
  // __TYPE-MIGRATION__ reset: gpio.Pin. Deprecated. Provide an integer instead.
  // __TYPE-MIGRATION__ reset: int?
  // __TYPE-MIGRATION__ busy: gpio.Pin. Deprecated. Provide an integer instead.
  // __TYPE-MIGRATION__ busy: int?
  constructor device/spi.Device
      --reset/any
      --busy/any:
    w := WAVESHARE-E-PAPER-2-9-WIDTH_
    h := WAVESHARE-E-PAPER-2-9-HEIGHT_
    super device w h
        --reset=reset
        --busy=busy
        --busy-active-high
