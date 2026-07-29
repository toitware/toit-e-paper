// Copyright (C) 2023 Toitware ApS. All rights reserved.
// Use of this source code is governed by a Zero-Clause BSD license that can
// be found in the EXAMPLES_LICENSE file.

import e-paper.waveshare-2-color-1-54 show *
import pixel-display show AbstractDriver
import spi

get-device -> AbstractDriver:
  BUSY ::= 5
  RESET ::= 18
  DC ::= 19
  CS ::= 23
  CLOCK ::= 22
  DIN ::= 21
  bus := spi.Bus
      --mosi=DIN
      --clock=CLOCK

  device := bus.device
      --cs=CS
      --dc=DC
      --frequency=10_000_000

  driver ::= Waveshare2Color154 device --reset=RESET --busy=BUSY --no-auto-reset --no-auto-initialize
  driver.reset
  driver.initialize

  return driver
