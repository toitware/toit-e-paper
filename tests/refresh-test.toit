// Copyright (C) 2026 Toit contributors.
// Use of this source code is governed by an MIT-style license that can be
// found in the LICENSE file.

import e-paper.four-gray show EPaper4Grey
import e-paper.three-color show EPaper3Color
import expect show *
import spi

DISPLAY-REFRESH ::= 0x12

/// Tests that the drivers show the data, but only if something changed.
main:
  test: ThreeColor it
  test: FourGray it

test [create]:
  device := FakeDevice
  driver := create.call device
  driver.commit 0 0 16 8
  expect-equals 1 device.refreshes
  // This is how pixel-display calls the driver if nothing changed.
  driver.commit 0 0 0 0
  expect-equals 1 device.refreshes
  // Older versions give this area for small changes.
  driver.commit 16 8 0 0
  expect-equals 2 device.refreshes

class ThreeColor extends EPaper3Color:
  constructor device/spi.Device:
    super device 16 8 --reset=null --busy=null

  wait-for-busy --timeout-ms/int=0:

class FourGray extends EPaper4Grey:
  constructor device/spi.Device:
    super device 16 8 --reset=null --busy=null

  wait-for-busy --timeout-ms/int=0:

/// Counts the refresh commands.
class FakeDevice extends spi.DeviceBase_:
  refreshes/int := 0

  transfer -> none
      data/ByteArray
      --from/int=0
      --to/int=data.size
      --read/bool=false
      --dc/int=0
      --command/int=0
      --address/int=0
      --keep-cs-active/bool=false:
    if dc == 0 and data[from] == DISPLAY-REFRESH: refreshes++

  with-reserved-bus [block]: block.call

  close -> none:
