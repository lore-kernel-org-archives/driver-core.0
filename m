Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308355;
	b=kRpvMOwLkU8e+uakMGgbLQcJw1Rfr1qDM83hTfAvk5kdyRTjUBdafUAx2urvkp4YgDG3
	 7EslgzrqnHAPAOhN6nzcux/DgX9iWaHUmtCN9P2lfR9nJ2qI5dYj/4oSnW7+5TDS2u1qQ
	 esyrnDfag1McAXYsom4eqCSvB7Vz6gJMjR2f+UvE0IV0PkzbjIQg2eo7au+ZXOVqKZQ4l
	 1YqweHtS3mb9clDa8v5y+eUvm5+nD6FRw7KCYWh1pnoypMVxH7OSOaLbSuCQU57V5o9Wf
	 LhAQ83Q1str66k90NtuxvsHf1L5hOwsAMigSaJTarsQ/9ynK0/yL6i64ZJPNxsZktjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
	b=aUDiMQYS4ERyabaTyGZpHZm+ayxm1XwZXs06OGoDGHrZ1BTVu23EMeWbmsNEM6PWA9mV
	 WdNT6WAx2bsnd2aVXK6ihwBl2BxqQVx+5A1ePI54jOxrWmiCO8u+hILo3SdlKBoodF6Kt
	 YZ559epj6jA8Q9tilKgpODJytJ681GUvL0Xckaqikv2wjt4LcCfVylaDgig4wnRp2wBVq
	 o2HDETXtVoEFH5iSDVXLM2S9jP2PzsH5APLkIx/3gpGztzf7cU6c/ywiR8PokQGAdqAXt
	 aEHQPdTi2t8EBwhtDsH234ZFAdgTaBayHhTTpPYA2N8FxOEro7zkyUYdTiioDqJ6ozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4lpxG98;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB21606A331
	for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 18:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB21606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4lpxG98
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92651848f35so21524486d6.0
        for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 10:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308353; x=1798913153; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
        b=x4lpxG98gT8rMEPBuW5E1ZfGMplqhVvIVqQOrrDkP8IK/BERWbIJsTlYPe63lZdppR
         NgH5dZRz4pTYnr5jI4i4nAyflKNK4k7AZokTkpc/uZvhdbhwA1kspxKaTctXk6hKOJez
         jXuv/GKjY2JEJHM6ZhD3Wp4T3rdvcb2vcFY3789SGkAnuuJOOLTtgBhHrazxRecyDASt
         5S9GtLaxsJBa8W7BqmtRlyq7yiopWuPfz+QlqyVYKMFYwQMKyKRA6jcSJWjZK9HjINpU
         a3G1YOJ7L4chwqbLPwBXH9+dtxdHs/4owICINlFiGJCel5t1LpzLBnoqcwg/1qQdoLn0
         lgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308353; x=1798913153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwyKy7tdNyE0rw/iQOja1L0ykCir/8eaK/GTudTtQgM=;
        b=PNZobSQn5ah+n3m2X/QAS7p1cuNNPI4n/lmh0xDmdz1cUxv0uMH6keCqtnJs1sp6no
         pbRrnpkcTbPdq6V3hZDmWz3E8YmxkEhHhWV4t6pL+1NUaTLNII5fZNkG2xZRK65TB32P
         huZB6Z8i1fJDGlWDQ57TZxeezKIcJGa1Uelnzj/JCk3Axfy++9vHvLRBVHUUw8hOyazc
         PAPhPfNQMmyn3p1A4t63zYJfzD0ZNjhxkTQ/snYJA3HRhqyHyhkrl/IPnVh68cjcYaAS
         yCVGFUfJVqPRQZ1ykez/nGBgExAk3GEQBX+xRZOHX0PnDSJxQcVWAPdlJVMCQERLWREt
         s3OQ==
X-Forwarded-Encrypted: i=1; AL+hErEqeq07U0ky5U3DxzqFZbxOsUJc2pFdvs3An10Lv26kXRbVZVS/Bkv4CO4H1VyIkClTXWy8Yb35fSajYQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH+XsMXuugBKXQaR58Wc2MUkN83ATcx4mDsH9EJiHTapqv2lw/T
	dVt8WAc0P2RV/s+4W6O6gnXJWeYe3cqpLLsF2jnoF7xScwVPZMiORVaN
X-Gm-Gg: AZFdTZeaWQzk7mvt66VKJMu2Pb9ghyxcdBP217ypD2If6Kzs/k+BBCnQugNUKv/cc9C
	a0+HtQUBh6GX0BF3dGiqJ3GT1/AvYnafk3gxW9l2I6a5/mUuVC3t0yqmU87DHVFR1WtK3XvHbPv
	1QShC0P17PDPeI5zr4+/PDHlsyIRj9PLzUkuenV6aKkf1FFI/qgAGPfsldDYqvKV6xHzCLhA6bp
	dnwk4AdHKl73sm4B0BsHOWqSnyK8SOHYFreqtz1wB7JV+swI+N8WTqJxNtoNEIkxT3XSWjXtl5y
	iOPJxeuTjaz+Ch91Um6cLnEB2smacac6ly411fViMjPIhBaPMq/Cp07oHPlYWslbqPfZxmp/JDw
	6Zq1URTpzKvngbzPutAvfpNpO2/XA0fZfo4D0oNH2m5SqLc8q02Ugv+yX49uy01L9u4UB1pJad3
	nivDexxxrgvL7yn6BP19pn8sEfigtPFOf6bbAmWlinBP6+tDU8F2zNDf0KVhLFfzCzSTYnXgZQm
	n6fhR+5bbafCevvQLWACQYbMcixmm6fZwyUxxGXNZ0L9E8LxnAOxgybCPxe82SYmrtUiP4MOB9E
	8Fo4KLnooTeiSgbHyrH0p/FzLmVwL4WxYAMIzMxFuWLz7iY1QM0uGjN/J9pIa1JqoWb4nQX+
X-Received: by 2002:a05:6214:3201:b0:921:b8ca:a064 with SMTP id 6a1803df08f44-9249fe84831mr277938536d6.47.1798308353194;
        Sat, 26 Dec 2026 10:05:53 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm184088376d6.14.2026.12.26.10.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:05:52 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	ojeda@kernel.org,
	dave.jiang@intel.com,
	jgg@ziepe.ca,
	saeedm@nvidia.com,
	zhiw@nvidia.com,
	m.wilczynski@samsung.com
Cc: david.m.ertman@intel.com,
	ira.weiny@kernel.org,
	leon@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	jic23@kernel.org,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	linux-pwm@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: device: fix parent device lifetime assumption
Date: Sat, 26 Dec 2026 13:03:15 -0500
Message-ID: <20261226180315.879739-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Device::parent() assumes that a device holds a reference to its
parent for its entire lifetime. However, device_del() drops this
reference without clearing the parent pointer, while the device
itself may remain alive.

This allows safe Rust code to access a freed parent device through
an ARef to an unregistered auxiliary device, resulting in a KASAN
use-after-free.

Replace Device::parent() with a raw pointer accessor and restrict
auxiliary::Device::parent() to the Bound device context, since a
bound auxiliary device is guaranteed to have a bound parent.

Adapt the PWM abstraction accordingly and introduce is_child_of(),
as suggested in [1], to allow fwctl to compare parent pointers
without creating unnecessary references.

Fixes: a4c9f71e3440 ("rust: device: implement Device::parent()")

[1] https://lore.kernel.org/DNMH4MMTL3GP.3I8DRY2DIWP24@kernel.org

Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/auxiliary.rs | 10 +---------
 rust/kernel/device.rs    | 36 +++++++++++++++++++++---------------
 rust/kernel/fwctl.rs     |  4 +---
 rust/kernel/pwm.rs       |  8 ++------
 4 files changed, 25 insertions(+), 33 deletions(-)

diff --git a/rust/kernel/auxiliary.rs b/rust/kernel/auxiliary.rs
index 9d3de109b381..901a06c55c30 100644
--- a/rust/kernel/auxiliary.rs
+++ b/rust/kernel/auxiliary.rs
@@ -265,10 +265,8 @@ pub fn id(&self) -> u32 {
 impl Device<device::Bound> {
     /// Returns a bound reference to the parent [`device::Device`].
     pub fn parent(&self) -> &device::Device<device::Bound> {
-        let parent = (**self).parent();
-
         // SAFETY: A bound auxiliary device always has a bound parent device.
-        unsafe { parent.as_bound() }
+        unsafe { device::Device::from_raw(self.as_ref().parent_raw()) }
     }
 
     /// Returns the stored registration data as a pinned reference.
@@ -360,12 +358,6 @@ pub fn registration_data<F: CovariantForLt + 'static>(&self) -> Result<Pin<&F::O
 }
 
 impl Device {
-    /// Returns a reference to the parent [`device::Device`].
-    pub fn parent(&self) -> &device::Device {
-        // SAFETY: A `struct auxiliary_device` always has a parent.
-        unsafe { self.as_ref().parent().unwrap_unchecked() }
-    }
-
     extern "C" fn release(dev: *mut bindings::device) {
         // SAFETY: By the type invariant `self.0.as_raw` is a pointer to the `struct device`
         // embedded in `struct auxiliary_device`.
diff --git a/rust/kernel/device.rs b/rust/kernel/device.rs
index 2291d85b6849..e688245c8dc3 100644
--- a/rust/kernel/device.rs
+++ b/rust/kernel/device.rs
@@ -266,23 +266,29 @@ pub(crate) fn as_raw(&self) -> *mut bindings::device {
         self.0.get()
     }
 
-    /// Returns a reference to the parent device, if any.
-    #[cfg_attr(not(CONFIG_AUXILIARY_BUS), expect(dead_code))]
-    pub(crate) fn parent(&self) -> Option<&Device> {
+    /// Returns a raw pointer to the parent device, if any.
+    ///
+    /// The pointer may be null or dangling.
+    #[cfg_attr(
+        not(any(
+            CONFIG_AUXILIARY_BUS,
+            CONFIG_RUST_FWCTL_ABSTRACTIONS,
+            CONFIG_RUST_PWM_ABSTRACTIONS
+        )),
+        expect(dead_code)
+    )]
+    pub(crate) fn parent_raw(&self) -> *mut bindings::device {
         // SAFETY:
         // - By the type invariant `self.as_raw()` is always valid.
-        // - The parent device is only ever set at device creation.
-        let parent = unsafe { (*self.as_raw()).parent };
-
-        if parent.is_null() {
-            None
-        } else {
-            // SAFETY:
-            // - Since `parent` is not NULL, it must be a valid pointer to a `struct device`.
-            // - `parent` is valid for the lifetime of `self`, since a `struct device` holds a
-            //   reference count of its parent.
-            Some(unsafe { Device::from_raw(parent) })
-        }
+        // - For the device types using this method, the parent pointer is not
+        //   modified after initialization.
+        unsafe { (*self.as_raw()).parent }
+    }
+
+    /// Returns whether the stored parent pointer matches `parent`.
+    #[cfg_attr(not(CONFIG_RUST_FWCTL_ABSTRACTIONS), expect(dead_code))]
+    pub(crate) fn is_child_of(&self, parent: &Device) -> bool {
+        core::ptr::eq(self.parent_raw(), parent.as_raw())
     }
 
     /// Convert a raw C `struct device` pointer to a `&'a Device`.
diff --git a/rust/kernel/fwctl.rs b/rust/kernel/fwctl.rs
index b7778e4d5ee0..e3a075f078b1 100644
--- a/rust/kernel/fwctl.rs
+++ b/rust/kernel/fwctl.rs
@@ -314,9 +314,7 @@ pub unsafe fn new(
         dev: &Device<T>,
         reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
     ) -> Result<Self> {
-        let actual_parent = dev.as_ref().parent().ok_or(EINVAL)?;
-        let parent_device: &device::Device = parent;
-        if !core::ptr::eq(actual_parent, parent_device) {
+        if !dev.as_ref().is_child_of(parent) {
             return Err(EINVAL);
         }
 
diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..2be6f47248cc 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -568,12 +568,8 @@ pub fn drvdata(&self) -> &T {
     /// The caller must guarantee that the parent device exists and is bound.
     /// This is guaranteed by the PWM core during `PwmOps` callbacks.
     unsafe fn bound_parent_device(&self) -> &device::Device<Bound> {
-        // SAFETY: Per the function's safety contract, the parent device exists.
-        let parent = unsafe { self.device().parent().unwrap_unchecked() };
-
-        // SAFETY: Per the function's safety contract, the parent device is bound.
-        // This is guaranteed by the PWM core during `PwmOps` callbacks.
-        unsafe { parent.as_bound() }
+        // SAFETY: Per the function's safety contract, the parent device exists and is bound.
+        unsafe { device::Device::from_raw(self.device().parent_raw()) }
     }
 
     /// Allocates and wraps a PWM chip using `bindings::pwmchip_alloc`.
-- 
2.47.3

