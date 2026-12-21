Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873864;
	b=JS+T4OzWDgY/fErYOCUGG3EHEcGj8QpbOPMZumypy7R5Gf5DJdTjcwXv2Ti0hdeW3oEp
	 mjhDvYGBnynIA1ISyNj4VFEjVaAOBA0uvdHJk5IlsVOrTTVwW041QX1K2oUasX+PYiwdW
	 XsUQGdRkZabF0PDge/3+Fdlss11SuOJ1Z98qNkS9Pmfqxqh2gpBoDpv3E1W3aRIP1XEOd
	 so54INjWVotNbE3GWd0XAyl3Xqne+7SZGz3ezysnzST31vRTR/psRMidTiGUfPVh15AjJ
	 DT0/YkcA9Z7uKJUizeTHF6n4R6h0oYUZMWD42W7T/NpA4N91mo15citatKdSGI0/mUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xkjPYQg7Eq6NoA14byLs6fQNLIqHGnD96tJ8vBEi/3Y=;
	b=g+fY4NkL8otmU0TxJYM17/eBcnOeet4OsFzyP08TZK1nEeaRiH8dsPOmxAIQkYzonese
	 sDcapp14KhfUETarWaZQVsm41ksGCPnLJhz/KZr0FNGHW6zmTKwPQz4hv14PPc5fabOod
	 /JU2yK+kdPlBwyZ3UOBVvP5yC5r03am9asTDd8xR8/+01gJCFR2QZY+/LrQeMDEcncO4U
	 RpUMUxSkYQNQM4gsVTr488qH9nx5fcAPNeGvGgGPtthMe8O02SVQUjIMbEoAF+WK5mNLW
	 s1LuY/jymv/LC3gJ0BesOs3dtJEpAkXGrsnWzNSMcmbAIoLeMA8mb8d0Wkg2PkjZcWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATFjV8R5;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B76060C40C9
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 17:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B76060C40C9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATFjV8R5
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1842868a12.0
        for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 09:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873862; x=1798478662; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkjPYQg7Eq6NoA14byLs6fQNLIqHGnD96tJ8vBEi/3Y=;
        b=ATFjV8R5gsOnQFkcEk7UKvZantdZZktefiLvVCxDugqIoJadFYfEFbhTgDdQDxDN7/
         FamZxDeNB2anTFrMFPd9cOjzR5Qf31VqpHk+0rEeNotI6DtUhDcQoRdeDzADwCnVjZuP
         YsKcDY+mMZcmZhQaBlv705xNryXEBO5h6sG13rxZd55hmfpkgXJt3If4TJtUAJ5rznui
         VppmC6CaraxAm8TjOTG5wIi0xqFl+QsSMgE5ojodZeFPBXa15rRAIOcC8zWu3L/iR5sg
         nwxPmIdaTEYRIy0/R6fXsus4nLL5kxa4/b4oYKjT+R0rTx+n9mUYQ7vnFQbFymX15iyr
         0pnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873862; x=1798478662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xkjPYQg7Eq6NoA14byLs6fQNLIqHGnD96tJ8vBEi/3Y=;
        b=gVpSlpAQZ6o3X04xaS9kN/65EwiXBEniNCBzkyh0mdYmLs7ubiOQDyXkPjrl0DOaqY
         iBYZGIR9aUA4u+wIP1YsD6vqdQaV6d6bovfX/HSGCmKQT+2KUgjqiQg+fgaY0nC0YVgL
         v90cW7DiTe6UYwjGAxKpj+B3QNMnTJQ4AjxM56xHkae9dZUT/XYiIMbcwFHW6qV/0wvK
         hjAexq8WJ/j1mj4qlqfHHGnzWLUCJtzSNIqzyZ4b87D57+ZQfQx+NB3xuwkPkIB6bDAG
         kKohiA7l2TQBe3HylzHLD1NOOFl+VIfzJ1dPAolPeTBR6zHTd1BxI8THDrnk2RlDDnrf
         vrjA==
X-Forwarded-Encrypted: i=1; AL+hErHdKN9WHZmx30g5sTvGgiiiB29w16WoyF0nPsDRrKukKmsO+YML6nQCQTJp3N+g7z75SNXsdotG8XlW7g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGMBlLr2dbzfkaZaI/7PXmutu9vh+JfAEDrbysWKbT7hYlCeOOO
	3QUgDSsRBA2DabvxLB0dj+eWDkK7Y/c2Q/VhKwUtuguJliqyLrDvhTLD
X-Gm-Gg: AZFdTZeUL4vS+B5jsTKBz2Ghx7q1wt6qeafVBy8jh2gLElQ8S+j9/+JKp7vd8lAJWlY
	f1oF/Ps6Z50mQ9DcsJI8X71T3P1MuDRpMASNbx3jBUVlUolXwPArWx508urxIYUhQoVN17Yb+fF
	e7m0dMTcHnizGUXDB99isZUze/vecfAOfLXGvg7kYc+lfjoAlgfMi4drfNPIk4llwscO7dLSlPI
	C41rbIeZs68IjwSypHiqZQfNw6i9UyBZu30CCuzGWrDLOTKMceeWYK5NnY3BTPNOz9XIOV7GOyq
	JJdM7arkEapPtCcbVD7ZsCQUGqLzJhuzcvHNsbi7sEaUEW9aaOQje+kMQxFZErryLu3OPwV+UNw
	xXtP9cN1KfPx6sYpWiiPEry8SAEv662BOlKDYqgNq7XvtAg2lTnx5xYcW3nEll5d1noIC1q2liR
	vedG0v5sZOZfEukFJse00lJPMnpIRPb4Ax76NlEcQyN2cYmzs3XGVLEwYS4N6ScsgawprM7OpLW
	qqznjhQ0t62KNf3vCDKSW6WiZcPxrgU15eU5wrf0EMI4r8FviaFoW65PAGIvOWS9dw36usqE96D
	knTjssLJ3gvm53jUNvguATOYee0gXDfaX6EYKWjN6bJRbWWfXeRS2nqSKwJGmxPcGXvdCTpABw4
	BzJdehZZtbLD27c0=
X-Received: by 2002:a05:6a21:8a93:b0:41b:4d92:ed09 with SMTP id adf61e73a8af0-42ccfd8a0e9mr7353959637.20.1797873862063;
        Mon, 21 Dec 2026 09:24:22 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.24.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:21 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 3/4] rust: add minimal IIO subsystem abstractions
Date: Tue, 22 Dec 2026 00:23:56 +0700
Message-ID: <20261221172358.4635-4-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add minimal Rust abstractions needed to register direct-mode IIO
devices exposing read_raw channel information, and clarify the
iio_info.read_raw kernel-doc in include/linux/iio/iio.h.

Provide a type-safe IioChanInfo selector, IioVal return types, and an
IioDriver trait. Add a C callback trampoline that validates the channel
information selector, invokes the Rust driver, and converts IioVal into
the representation expected by the IIO core. Access iio_dev private data
through a rust_helper_iio_priv() helper in rust/helpers/iio.c.

Use typestate to distinguish unregistered and registered devices.
Registration is unsafe (requiring the registered device not to be leaked
via mem::forget) and returns an owned registered device bound to the
parent lifetime, whose destructor unregisters it before destroying its
Rust private data and releasing the allocation reference.

Allow private data to borrow resources tied to the bound parent
lifetime. This lets drivers capture bus-specific resources during probe
and use them directly from subsystem callbacks without recovering them
from a generic parent device.

Accept only INDIO_DIRECT_MODE, gate the module under #[cfg(CONFIG_IIO)]
to support modular builds (IIO=m), and add MAINTAINERS entries for IIO
Rust support.

Suggested-by: Shuai Liu <847807867@qq.com>
Co-developed-by: Igor Korotin <igor.korotin@linux.dev>
Signed-off-by: Igor Korotin <igor.korotin@linux.dev>
Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
---
 MAINTAINERS                     |   8 +
 include/linux/iio/iio.h         |   6 +-
 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/helpers.c          |   1 +
 rust/helpers/iio.c              |  12 +
 rust/kernel/iio.rs              | 522 ++++++++++++++++++++++++++++++++
 rust/kernel/lib.rs              |   2 +
 7 files changed, 550 insertions(+), 2 deletions(-)
 create mode 100644 rust/helpers/iio.c
 create mode 100644 rust/kernel/iio.rs

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..3626179b7bb0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12972,6 +12972,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
 F:	drivers/iio/multiplexer/iio-mux.c
 
+IIO RUST SUPPORT
+M:	Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
+S:	Maintained
+F:	rust/helpers/iio.c
+F:	rust/kernel/iio.rs
+
 IIO SCMI BASED DRIVER
 M:	Jyoti Bhayana <jbhayana@google.com>
 L:	linux-iio@vger.kernel.org
@@ -12996,6 +13002,8 @@ F:	drivers/iio/
 F:	drivers/staging/iio/
 F:	include/dt-bindings/iio/
 F:	include/linux/iio/
+F:	rust/helpers/iio.c
+F:	rust/kernel/iio.rs
 F:	tools/iio/
 
 IIO CORE KUNIT TESTS
diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
index 9b63785d5aec..e2ffb2b35126 100644
--- a/include/linux/iio/iio.h
+++ b/include/linux/iio/iio.h
@@ -450,8 +450,10 @@ struct iio_trigger; /* forward declaration */
  * @read_raw:		function to request a value from the device.
  *			mask specifies which value. Note 0 means a reading of
  *			the channel in question.  Return value will specify the
- *			type of value returned by the device. val and val2 will
- *			contain the elements making up the returned value.
+ *			type of value returned by the device. val and val2
+ *			point to writable integer storage valid for the
+ *			duration of the callback. The return value determines
+ *			which outputs contain meaningful data.
  * @read_raw_multi:	function to return values from the device.
  *			mask specifies which value. Note 0 means a reading of
  *			the channel in question.  Return value will specify the
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc7..351452f6312c 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -64,6 +64,7 @@
 #include <linux/fwctl.h>
 #include <linux/fs.h>
 #include <linux/i2c.h>
+#include <linux/iio/iio.h>
 #include <linux/interrupt.h>
 #include <linux/io-pgtable.h>
 #include <linux/ioport.h>
diff --git a/rust/helpers/helpers.c b/rust/helpers/helpers.c
index d62c7be1ca7b..ae934fcfaa55 100644
--- a/rust/helpers/helpers.c
+++ b/rust/helpers/helpers.c
@@ -67,6 +67,7 @@
 #include "fs.c"
 #include "fwctl.c"
 #include "gpu.c"
+#include "iio.c"
 #include "interrupt.c"
 #include "io.c"
 #include "irq.c"
diff --git a/rust/helpers/iio.c b/rust/helpers/iio.c
new file mode 100644
index 000000000000..9e5d911bdb5e
--- /dev/null
+++ b/rust/helpers/iio.c
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/iio/iio.h>
+
+#if IS_ENABLED(CONFIG_IIO)
+
+__rust_helper void *rust_helper_iio_priv(const struct iio_dev *indio_dev)
+{
+	return iio_priv(indio_dev);
+}
+
+#endif
diff --git a/rust/kernel/iio.rs b/rust/kernel/iio.rs
new file mode 100644
index 000000000000..43b384230137
--- /dev/null
+++ b/rust/kernel/iio.rs
@@ -0,0 +1,522 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (C) 2026 Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
+//! IIO subsystem abstractions.
+//!
+//! Provides [`Device`] for allocating and registering an IIO device, and
+//! [`IioDriver`] for implementing `read_raw` callbacks. Implementing the
+//! trait requires validating the raw channel specifications.
+//!
+//! C header: [`include/linux/iio/iio.h`](srctree/include/linux/iio/iio.h)
+
+use crate::{
+    bindings::{
+        __iio_device_register,
+        iio_chan_spec,
+        iio_dev,
+        iio_device_alloc,
+        iio_device_free,
+        iio_device_unregister,
+        iio_info,
+        iio_priv,
+        INDIO_DIRECT_MODE, //
+    },
+    device::{
+        self,
+        Bound, //
+    },
+    error::to_result,
+    prelude::*, //
+};
+
+use core::{
+    marker::PhantomData,
+    mem::forget,
+    num::NonZeroI32,
+    ptr::drop_in_place, //
+};
+
+/// IIO value type: single integer (`IIO_VAL_INT`).
+const IIO_VAL_INT: c_int = crate::bindings::IIO_VAL_INT as c_int;
+
+/// IIO value type: integer plus micro part (`IIO_VAL_INT_PLUS_MICRO`).
+const IIO_VAL_INT_PLUS_MICRO: c_int = crate::bindings::IIO_VAL_INT_PLUS_MICRO as c_int;
+
+/// IIO value type: integer plus nano part (`IIO_VAL_INT_PLUS_NANO`).
+const IIO_VAL_INT_PLUS_NANO: c_int = crate::bindings::IIO_VAL_INT_PLUS_NANO as c_int;
+
+/// IIO value type: fractional (`IIO_VAL_FRACTIONAL`).
+const IIO_VAL_FRACTIONAL: c_int = crate::bindings::IIO_VAL_FRACTIONAL as c_int;
+
+/// Generates a Rust enum wrapper for C `enum iio_chan_info_enum`.
+///
+/// This macro creates a type-safe enum with automatic `TryFrom<u32>`
+/// conversion. Drivers match directly on `IioChanInfo` variants in
+/// `read_raw`, and the compiler enforces match exhaustiveness.
+/// Additional variants can be added as drivers require them.
+macro_rules! build_iio_chan_info_enum {
+    (
+        $(
+            $(#[$meta:meta])*
+            $rust_name:ident = $c_const:ident
+        ),* $(,)?
+    ) => {
+        /// Channel information selector for [`IioDriver::read_raw`].
+        ///
+        /// Wraps supported C `enum iio_chan_info_enum` values identifying
+        /// the requested channel information.
+        ///
+        /// Conversion from an unsupported value returns `EINVAL`.
+        #[repr(u32)]
+        #[derive(Debug, Clone, Copy, PartialEq, Eq)]
+        pub enum IioChanInfo {
+            $(
+                $(#[$meta])*
+                $rust_name = crate::bindings::$c_const,
+            )*
+        }
+        impl TryFrom<u32> for IioChanInfo {
+            type Error = Error;
+
+            #[inline]
+            fn try_from(value: u32) -> Result<Self, Self::Error> {
+                match value {
+                    $( crate::bindings::$c_const => Ok(IioChanInfo::$rust_name), )*
+                    _ => Err(EINVAL),
+                }
+            }
+        }
+    };
+}
+
+build_iio_chan_info_enum! {
+    /// Raw unprocessed value from the channel (`IIO_CHAN_INFO_RAW`).
+    ///
+    /// For sensors, this is typically the ADC reading or register value
+    /// before any scaling or offset correction.
+    Raw = iio_chan_info_enum_IIO_CHAN_INFO_RAW,
+
+    /// Scale factor for converting raw values to channel units
+    /// (`IIO_CHAN_INFO_SCALE`).
+    ///
+    /// Apply any offset before scaling: `(raw + offset) * scale`.
+    /// The unit is defined by the IIO ABI for the channel type.
+    Scale = iio_chan_info_enum_IIO_CHAN_INFO_SCALE,
+}
+
+/// Represents the return value of a `read_raw` operation.
+///
+/// Each variant corresponds to an `IIO_VAL_*` constant and tells the
+/// IIO core how to format `val` and `val2` for userspace.
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+pub enum IioVal {
+    /// A single integer value.
+    Int(i32),
+
+    /// A fractional value represented as `val / val2`.
+    /// The denominator is `NonZeroI32` to prevent division-by-zero in
+    /// `iio_format_value()`.
+    Fractional(i32, NonZeroI32),
+
+    /// An integer part and a fractional part in millionths
+    /// (`IIO_VAL_INT_PLUS_MICRO`).
+    ///
+    /// For negative values, put the sign on the integer part, or on the
+    /// fractional part when the integer part is zero. For example,
+    /// `IntPlusMicro(-1, 500_000)` represents -1.5, and
+    /// `IntPlusMicro(0, -500_000)` represents -0.5.
+    /// The fractional part should be in -999_999..=999_999.
+    IntPlusMicro(i32, i32),
+
+    /// An integer part and a fractional part in billionths
+    /// (`IIO_VAL_INT_PLUS_NANO`).
+    ///
+    /// Uses the same sign convention as [`IioVal::IntPlusMicro`].
+    /// The fractional part should be in -999_999_999..=999_999_999.
+    IntPlusNano(i32, i32),
+}
+
+/// Trait implemented by IIO driver private data.
+///
+/// # Safety
+///
+/// The channel specifications returned by `channels()` must satisfy the
+/// IIO core's requirements. Channel types, modifiers, strings, and
+/// pointer/count pairs must be valid. Referenced storage must remain
+/// valid for every access by the IIO core. In particular, `type_` and
+/// (when `modified` is set) `channel2` must be valid enum discriminants,
+/// as the IIO core indexes name tables with them without bounds checks.
+///
+/// Channels must not expose events, buffers, extended attributes,
+/// available-value attributes, parent channel links (`parent`), or
+/// `has_ext_scan_type` / `ext_scan_type`. All unsupported pointer and flag
+/// fields must be null/zero. This abstraction currently supports only
+/// channel information handled by its `read_raw` callback.
+pub unsafe trait IioDriver: Send + Sync {
+    /// Called by the IIO core to read channel information.
+    ///
+    /// `chan` identifies the channel, and `info` selects the requested
+    /// information, such as its raw value or scale. Implementors must
+    /// capture bus-specific resources during initialization rather than
+    /// deriving them from a generic parent reference.
+    fn read_raw(&self, chan: *const iio_chan_spec, info: IioChanInfo) -> Result<IioVal>;
+
+    /// Returns the channel specifications for this driver.
+    ///
+    /// An empty slice is rejected by `Device::build_device()`.
+    fn channels(&self) -> &'static [iio_chan_spec];
+}
+
+/// C-compatible trampoline for the `iio_info.read_raw` callback.
+///
+/// # Safety
+///
+/// Callers must ensure that:
+/// - `indio_dev` points to a valid `iio_dev` allocated with space for `T`.
+///   Its private data contains an initialized `T` that remains valid and
+///   may be shared for the duration of this callback.
+/// - `chan` points to a valid channel specification for `indio_dev`.
+/// - `val` and `val2` are non-null, properly aligned pointers to writable
+///   `c_int` storage valid for the duration of this callback.
+/// - The parent of `indio_dev` remains bound for the entire callback.
+///   Registration ownership and callback teardown must enforce this.
+unsafe extern "C" fn read_raw_callback<T: IioDriver>(
+    indio_dev: *mut iio_dev,
+    chan: *const iio_chan_spec,
+    val: *mut c_int,
+    val2: *mut c_int,
+    info: c_long,
+) -> c_int {
+    // SAFETY: `indio_dev` is valid and was allocated with `sizeof::<T>() > 0`
+    // bytes of private data initialized in `Device::build_device()`.
+    let priv_ptr = unsafe { iio_priv(indio_dev).cast::<T>() };
+
+    // SAFETY: The callback contract guarantees that `priv_ptr` points to an
+    // initialized `T` that remains valid for the duration of this callback.
+    let driver = unsafe { &*priv_ptr };
+
+    // `info` is `long` from C. Negative values and values > u32::MAX
+    // are unsupported iio_chan_info variants; both map to EINVAL.
+    let info_enum = match u32::try_from(info)
+        .ok()
+        .and_then(|value| IioChanInfo::try_from(value).ok())
+    {
+        Some(info) => info,
+        None => return EINVAL.to_errno(),
+    };
+
+    match driver.read_raw(chan, info_enum) {
+        Ok(IioVal::Int(v)) => {
+            // SAFETY: `val` is valid per the function's Safety contract above.
+            // `val2` is not written; `IIO_VAL_INT` signals to the IIO core
+            // that only `val` carries meaningful data.
+            unsafe {
+                *val = v;
+            }
+            IIO_VAL_INT
+        }
+        Ok(IioVal::Fractional(v, v2)) => {
+            // SAFETY: both `val` and `val2` are valid per the Safety contract.
+            unsafe {
+                *val = v;
+                *val2 = v2.get();
+            }
+            IIO_VAL_FRACTIONAL
+        }
+        Ok(IioVal::IntPlusMicro(v, v2)) => {
+            // SAFETY: both `val` and `val2` are valid per the Safety contract.
+            unsafe {
+                *val = v;
+                *val2 = v2;
+            }
+            IIO_VAL_INT_PLUS_MICRO
+        }
+        Ok(IioVal::IntPlusNano(v, v2)) => {
+            // SAFETY: both `val` and `val2` are valid per the Safety contract.
+            unsafe {
+                *val = v;
+                *val2 = v2;
+            }
+            IIO_VAL_INT_PLUS_NANO
+        }
+        Err(e) => e.to_errno(),
+    }
+}
+
+// Device<T, State>: IIO device wrapper with typestate.
+
+/// Marker type for an unregistered IIO device.
+pub struct Unregistered;
+
+/// Marker type for a registered IIO device.
+pub struct Registered;
+
+/// An initialized IIO device awaiting registration.
+///
+/// The device borrows its parent for `'parent`. This keeps the parent valid
+/// from allocation through registration and until this wrapper is destroyed.
+pub struct UnregisteredDevice<'parent, T: IioDriver> {
+    device: Device<'parent, T>,
+}
+
+/// An owned IIO device with in-place initialized driver data.
+///
+/// Dropping a registered device unregisters it before destroying the driver
+/// data. Dropping either state then releases the allocation reference with
+/// `iio_device_free`.
+///
+/// # Invariants
+///
+/// - `indio_dev` points to an `iio_dev` allocated by `iio_device_alloc`,
+///   and this wrapper owns its allocation reference.
+/// - Its private storage contains exactly one initialized `T` that remains
+///   at a fixed address until destroyed.
+/// - The parent used for allocation remains valid and bound for `'parent`.
+/// - `registered` is true exactly when this wrapper owns a successful
+///   registration that has not been undone.
+/// - While registered, the private data, callback code, vtable, channel
+///   specifications, names, and their referenced storage satisfy the
+///   publication contract of `UnregisteredDevice::register`.
+/// - Registered destruction revokes supported callback access before
+///   destroying `T`.
+pub struct Device<'parent, T: IioDriver, State = Unregistered> {
+    indio_dev: *mut iio_dev,
+    registered: bool,
+    _parent: PhantomData<&'parent device::Device<Bound>>,
+    _data: PhantomData<(T, State)>,
+}
+
+// SAFETY:
+// - moving the wrapper does not move the separately allocated `iio_dev`
+//   or its pinned private `T`;
+// - `IioDriver` requires `T: Send`;
+// - ownership of registration, private-data destruction, and allocation
+//   release moves together with the wrapper;
+// - the parent borrow remains valid for `'parent`.
+unsafe impl<'parent, T: IioDriver, State> Send for Device<'parent, T, State> {}
+
+// SAFETY:
+// - `IioDriver` requires `T: Sync` for shared callback access;
+// - the wrapper exposes no mutable projection of `T` or `iio_dev`;
+// - shared operations are performed through the IIO core and the
+//   synchronization required by the driver's `T` implementation;
+// - the parent borrow remains valid for `'parent`.
+unsafe impl<'parent, T: IioDriver, State> Sync for Device<'parent, T, State> {}
+
+impl<'parent, T: IioDriver, State> Drop for Device<'parent, T, State> {
+    fn drop(&mut self) {
+        if self.registered {
+            // SAFETY: `__iio_device_register` succeeded.
+            //
+            // iio_device_unregister() deletes the character device, disables
+            // buffers, clears `info` while holding `info_exist_lock`, and removes
+            // the remaining buffer sysfs state. Device removal also removes and
+            // drains its sysfs files. In-kernel read helpers that use
+            // `info_exist_lock` cannot race this `info` teardown.
+            //
+            // Any callback path not covered by those mechanisms requires a
+            // separate teardown proof before this abstraction can expose it.
+            unsafe { iio_device_unregister(self.indio_dev) };
+        }
+
+        // SAFETY:
+        // - Private storage was fully initialized in `build_device()` via
+        //   `pin_init::raw_try_init()`.
+        // - No `read_raw_callback` can run concurrently: either the device was
+        //   never registered (`!self.registered`), or `iio_device_unregister()`
+        //   above drained sysfs and cleared `info` under `info_exist_lock`.
+        // - `drop_in_place` runs `T`'s destructor with exclusive access.
+        // - `iio_device_free` releases this wrapper's kref via `put_device()`;
+        //   `iio_dev_release()` does not access private storage even if
+        //   external krefs keep `iio_dev` allocated longer.
+        unsafe {
+            let priv_ptr = iio_priv(self.indio_dev).cast::<T>();
+            drop_in_place(priv_ptr);
+            iio_device_free(self.indio_dev);
+        }
+    }
+}
+
+impl<'parent, T: IioDriver> Device<'parent, T> {
+    // All remaining fields are optional pointers or callback slots initialized
+    // to NULL via `pin_init::zeroed()`, which the IIO core checks before use.
+    const VTABLE: iio_info = iio_info {
+        read_raw: Some(read_raw_callback::<T>),
+        ..pin_init::zeroed()
+    };
+
+    /// Allocates an unregistered IIO device and initializes its driver data
+    /// in place.
+    ///
+    /// `parent` becomes the IIO device's parent. `name` supplies its name.
+    /// Only `INDIO_DIRECT_MODE` is supported.
+    ///
+    /// Returns `EINVAL` if `modes` is not `INDIO_DIRECT_MODE`, if the
+    /// private-data size or channel count cannot be represented by the
+    /// corresponding C type, if `T` is zero-sized, if the channel list is
+    /// empty, or if the private storage is not suitably aligned.
+    /// Allocation and initialization errors are propagated.
+    ///
+    /// Call [`UnregisteredDevice::register`] to register the device.
+    pub fn build_device<E>(
+        parent: &'parent device::Device<Bound>,
+        name: &'static CStr,
+        modes: u32,
+        init: impl PinInit<T, E>,
+    ) -> Result<UnregisteredDevice<'parent, T>>
+    where
+        Error: From<E>,
+    {
+        if modes != INDIO_DIRECT_MODE {
+            return Err(EINVAL);
+        }
+
+        let modes = c_int::try_from(modes).map_err(|_| EINVAL)?;
+
+        let priv_size = c_int::try_from(size_of::<T>()).map_err(|_| EINVAL)?;
+        if priv_size == 0 {
+            return Err(EINVAL);
+        }
+
+        // SAFETY: `parent.as_raw()` returns a valid `struct device` pointer.
+        // `iio_device_alloc` allocates an `iio_dev` with `sizeof(T)` bytes of
+        // private data. Returns NULL on failure.
+        let indio_dev = unsafe { iio_device_alloc(parent.as_raw(), priv_size) };
+        if indio_dev.is_null() {
+            return Err(ENOMEM);
+        }
+
+        // SAFETY: `indio_dev` is non-null and was allocated by
+        // `iio_device_alloc` with `priv_size > 0`, so `iio_priv()` returns a
+        // non-null pointer to zeroed memory (`kzalloc`) sized for `T`.
+        let priv_ptr = unsafe { iio_priv(indio_dev).cast::<T>() };
+        if !priv_ptr.is_aligned() {
+            // SAFETY: `indio_dev` was allocated by `iio_device_alloc` and `priv_`
+            // has not been initialized, so no destructor needs to run.
+            unsafe { iio_device_free(indio_dev) };
+            return Err(EINVAL);
+        }
+
+        // SAFETY: `priv_ptr` is aligned and points to exclusively owned storage
+        // large enough for `T`. The private data remains at a fixed address in
+        // the separate IIO allocation until it is dropped. On initialization
+        // failure, the error path only frees the allocation.
+        let init_result = unsafe { pin_init::raw_try_init(priv_ptr, init) };
+        if let Err(e) = init_result {
+            // SAFETY: `pin_init` guarantees partial-init rollback internally.
+            // `priv_` memory was not fully initialized, so we only free the
+            // container without running `T`'s destructor.
+            unsafe { iio_device_free(indio_dev) };
+            return Err(Error::from(e));
+        }
+
+        // INVARIANT:
+        // - `indio_dev` points to an allocation returned by `iio_device_alloc`;
+        // - this wrapper owns one allocation reference;
+        // - its private storage contains one fully initialized, pinned `T`;
+        // - `_parent` records the bound parent borrow used for allocation;
+        // - `_data` records ownership of `T` and the unregistered typestate;
+        // - registration has not succeeded, so `registered` is false.
+        let device = Self {
+            indio_dev,
+            registered: false,
+            _parent: PhantomData,
+            _data: PhantomData,
+        };
+
+        // SAFETY: `priv_ptr` points to the initialized `T` owned by `device`.
+        // It remains valid for this shared borrow.
+        let channels = unsafe { (*priv_ptr).channels() };
+        if channels.is_empty() {
+            return Err(EINVAL);
+        }
+
+        let num_channels = c_int::try_from(channels.len()).map_err(|_| EINVAL)?;
+
+        // SAFETY: `priv_ptr` is now fully initialized. We set up the IIO
+        // device fields:
+        // - `name` and `channels` provide static storage references.
+        // - The caller of `register()` must uphold the publication lifetime
+        //   requirements for module-backed metadata and its referenced storage.
+        // - The reference to `VTABLE` is promoted to static storage.
+        // - `modes` was checked to be `INDIO_DIRECT_MODE`, so registration
+        //   does not expose unsupported buffer or trigger paths.
+        // - `T`'s `IioDriver` safety contract guarantees that the channel
+        //   specifications and their referenced storage satisfy the IIO
+        //   core's requirements.
+        unsafe {
+            (*indio_dev).name = name.as_char_ptr();
+            (*indio_dev).info = &Self::VTABLE;
+            (*indio_dev).channels = channels.as_ptr();
+            (*indio_dev).num_channels = num_channels;
+            (*indio_dev).modes = modes;
+        }
+
+        Ok(UnregisteredDevice { device })
+    }
+}
+
+impl<'parent, T: IioDriver> UnregisteredDevice<'parent, T> {
+    /// Registers the IIO device.
+    ///
+    /// The returned owner unregisters the device when dropped.
+    ///
+    /// Dropping the returned [`Device`] calls `iio_device_unregister()`, which
+    /// drains sysfs callbacks (`device_del()` / `kernfs_drain()`) and clears
+    /// `indio_dev->info` under `info_exist_lock` so synchronized in-kernel
+    /// `read_raw` consumers cannot race private-data teardown. Note that some
+    /// preexisting C `inkern.c` metadata helpers do not take `info_exist_lock`
+    /// or a reference on `driver_module`; this abstraction relies on the same
+    /// module-lifetime assumptions as C IIO drivers.
+    ///
+    /// # Safety
+    ///
+    /// The caller must guarantee all of the following:
+    ///
+    /// - The returned [`Device`] must not be passed to `core::mem::forget()` or
+    ///   otherwise leaked; its destructor must run before `'parent` ends and
+    ///   before any resource borrowed by `T` becomes invalid or unbound.
+    ///   Note that some buses (such as I2C via `devres_release_group()` in
+    ///   `i2c_device_remove()`) release bus-managed devres resources during
+    ///   `remove()` before `post_unbind_rust` drops driver data; drivers whose
+    ///   callbacks rely on such resources must ensure the [`Device`] is
+    ///   dropped (or access revoked) before those resources are released.
+    /// - `module` must be the module that defines `T`, its `IioDriver`
+    ///   implementation, `name`, and the channel specifications returned by
+    ///   `T::channels()`, and the module must not be unloaded while this
+    ///   registration remains active (i.e. the returned [`Device`] must be
+    ///   dropped during driver unbind / module exit).
+    /// - No other code path may unregister or destroy the underlying `iio_dev`.
+    #[inline]
+    pub unsafe fn register(
+        self,
+        module: &'static ThisModule,
+    ) -> Result<Device<'parent, T, Registered>> {
+        let Self { device } = self;
+
+        // SAFETY:
+        // - `device.indio_dev` is fully initialized and owns its allocation reference;
+        // - its parent remains valid through the borrow recorded by `device`;
+        // - name, channels, modes, and the read callback have been installed;
+        // - the caller upholds this method's publication and lifetime requirements.
+        to_result(unsafe { __iio_device_register(device.indio_dev, module.as_ptr()) })?;
+
+        // INVARIANT:
+        // - `__iio_device_register` succeeded exactly once;
+        // - ownership of the allocation and initialized `T` transfers from
+        //   `device` to `registered`;
+        // - the parent borrow and private-data ownership are preserved;
+        // - this wrapper exclusively owns unregister, destruction of `T`, and
+        //   release of the allocation reference;
+        // - `registered` is true exactly while that successful registration is
+        //   owned by this wrapper.
+        let registered: Device<'parent, T, Registered> = Device {
+            indio_dev: device.indio_dev,
+            registered: true,
+            _parent: PhantomData,
+            _data: PhantomData,
+        };
+        forget(device);
+
+        Ok(registered)
+    }
+}
diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index 1ab41129d557..dd883c1b374e 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -85,6 +85,8 @@
 #[cfg(CONFIG_I2C = "y")]
 pub mod i2c;
 pub mod id_pool;
+#[cfg(CONFIG_IIO)]
+pub mod iio;
 #[doc(hidden)]
 pub mod impl_flags;
 pub mod init;
-- 
2.50.0

