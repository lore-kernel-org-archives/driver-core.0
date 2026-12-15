Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335863;
	b=ksu0UCUck6Y9zQDyDtEpVtuPJ89W/RC9RXkyijiO8DIj/xVD+dAL42BYn8QY5Tx6JQbu
	 Iz9hTMdbbcPru7XBOmfbsgDqc56NpDJoFvmC+H7e+C51XDxWmyMwMwWS6YEovOr4/fcmi
	 WJhH2Y1Mqs4mfrP2dGXKFWCHSmqvOK0vem3vFrI9J4QOP/oiKjdpwz1F4QIsEiDnUjRDP
	 Q6Hj+cKJ29YvE8QmzEGwco8G4N9vEJd6rP7M/CwkhC1PVQfVqbPBm2ZeuOxNZHxrNTDG7
	 JrhtYffLqzFPZm6tsuNDPZ8ofjNAySI4lPQ0SJQ6CnYKHbfACsNfS/DWsK70DSApd2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Aj140RzTdnDm+Y72EoCrHifWwVoKKTcE8HUmxAhiI4=;
	b=cwbg/dbDZw/HJ3tRtJudL0w+CyXg1YD+HsjHLKgKjFEAOOV69dC7Tyzn8rSRTbQBfTqo
	 doqEFLiwtWp+vy79yGj9xklK1hHs76N5KxhVsmH18c+K3f8RHybwzuZ7tw3hQj5K7pJHl
	 2ynI4e48K9jL6ldM46KNfP75t+VpAvklrNza6ZVrlDCwjwVsa8qnzOfNF77yp3su++37v
	 1SqvPGU3s4CqlJdvT1JBQYSoLW1axXDukOfGoAdsb0EVQ9jekz/livuX+9cYDiMUxZo27
	 hHA67dNHaNpNLg1lCTfO3PqnpjaORixO0BczHLb7zsg07IjVA9oX3msI5qKnS8e0a1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QILaNJZ+;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1279B606A6BA
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 11:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1279B606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QILaNJZ+
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1e8d04b0so5123455e9.3
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 03:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335860; x=1797940660; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Aj140RzTdnDm+Y72EoCrHifWwVoKKTcE8HUmxAhiI4=;
        b=QILaNJZ+tPQuzc4Eb+BTXsnpRb130gk4vLX+Fz6l9h2fXZTHrZ02a3F0Ru6ZYBR9bp
         R85pP61cRDPoMKRzOczhmIBsGzlgU8PvU8fqRals0fXBLd0Tx13tSNnstzs/eU1KBJVu
         C1D21xOqwXOH/wDco9AGmj3agW9lmL4e2sF/thpagz9QvsKzEImXlzKSOddINcFN6k9Y
         9LkKKa1b+FRh7cfMxb8Nt2TDvLIyLp7j4vNIyGFlcOYtZnHTiE3G1g4kTut6aR5hz6cE
         cHeEklGeGCqKJrVDrvhRR0+Yz5BvgEigl9x0hEfU4Vx7JQLLJS8PLzo7owsF/HhnPjp7
         BzvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335860; x=1797940660;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Aj140RzTdnDm+Y72EoCrHifWwVoKKTcE8HUmxAhiI4=;
        b=gLOZghxrbmg+a2MAmoBDTP0NfbuBPLDBwlTQbvTlTcBxwi/SiMrESJYHuZsk/dVGLF
         5l8ign2SkjfW0T9yJrP9DlxdcpzQDOCFNC+O5uxdDoFNhBaGcBRmzQ5O+vDfNvgJzWpa
         mx6AB6JH4DApyt/AKxHrmfT37kYNZA6xwfXPVDVgxfc7fe8H1LnXXXRofJrb9uVzeqJa
         GEZ0ySC0NQczlh1V49GKHFGIJDbru0df7JgqNPYYSVfXZqxmQX0IxekYG3oZcde/rOFT
         mANNsxGizthsTXuJejsaAflvtNkFeZgwiV+ABtNJ6I3lo6J5cAi5wdkWcBnLtWTdfVOV
         +dRQ==
X-Forwarded-Encrypted: i=1; AL+hErHGwknUId37IX6owlokXuP5V2EXFRZB4I3rF95okOJJGmWxHMLMXHy288md6ExvL9p59e43Oy8vxCvp2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uH/8X9hrOrUaK3o3XFCi7qCG1MHU+vwwRua+RTv/DWVBGVuQ3XZ
	jHzriU4kHLfxSQLz1TCjzU0SDiiWmDGKU+cMknkaXiyoesO/aTpj1R3ddr1g1Cyeu4k5mFV5uTC
	EWyVWXIxQoIFoxSnUKg==
X-Received: from wmj1.prod.google.com ([2002:a05:600c:241:b0:4bc:673a:a2dc])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:82f1:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc36876038mr170056765e9.5.1797335860091;
 Tue, 15 Dec 2026 03:57:40 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:26 +0000
In-Reply-To: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=16217; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=UYeOJPfbuuKmdX5MuReIY0+JABIuvJAuJnzcvuNr/fo=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISstusRCys17R46Xqwi5PthVsrD/r06jBUtS+
 vR3cZPP+vyJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErLQAKCRAEWL7uWMY5
 RgWcD/92F3ErLhOUbQniQUBhAhsNFHOaAI7KV15PnbVXvQLgN+RDGU9Sv63FxapZwjtyaM8K1cF
 8/gpGnbj1U1QWnLy4VflvBZ8eIrAlU/HUkkNmHxEcrrIp7HoOzlf5u4nECZ5P8dlSaMq1RDJL0A
 8Bbv8ErbAXCtN7KgDavPQ1gpkmLNVaV5Cp14n7FbOGO3EqsE2rF6PQpZfDNVCXO3wYQMx7MLFi/
 M8t9Y4lshRPi5tomXXpmNrzEMqqOQECjr6m3lkDCwVNy/q6bs+uFupu4c179mW6wo2SudWyBrG9
 0d+6s/rVA+GbtLFZYUxbLmygqZ9qtyA5asFIk6Le6cUt03mkO1FzOx8sQJfo3OAtHy8+nEmvmfk
 vKe1TwSXIGL0cMdK3i0rTmVRbhQttHw2HKyEcuxB7lshribQR+l4RKqJOP9pov4Vkmu3L/Kk8kY
 tW+cPDiPRhVv3ENPYw8fu4O6lNfNzu/FZCnm9yBhXTWb3Ip1V7dwNxgz9m300N8IZ4/oA2QUOKG
 c6xK0JjwdYk6tcxz1/m0M6EoLfSn5SgUK7FrnzGKyC7bG7GvWoEsBzv6yl881RLY4nhclkCXQsi
 /EogVHiV+N94iNEKBtd6nLcUZ6iNsNRNDMD/bQfkrLIkFmhQF3ENm/5JK7tBZgigLTs1bFwLBjX QUpCGkbB9HroI6A==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-4-9143688862d7@google.com>
Subject: [PATCH v6 4/5] rust: workqueue: add creation of workqueues
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Creating workqueues is needed by various GPU drivers. Not only does it
give you better control over execution, it also allows devices to ensure
that all tasks have exited before the device is unbound (or similar) by
running the workqueue destructor.

Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
Co-developed-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/helpers/workqueue.c         |  14 ++
 rust/kernel/workqueue/builder.rs | 371 +++++++++++++++++++++++++++++++++++=
++++
 rust/kernel/workqueue/mod.rs     |  51 +++++-
 3 files changed, 433 insertions(+), 3 deletions(-)

diff --git a/rust/helpers/workqueue.c b/rust/helpers/workqueue.c
index c8ac65a2aa06..8457e11d4834 100644
--- a/rust/helpers/workqueue.c
+++ b/rust/helpers/workqueue.c
@@ -15,3 +15,17 @@ __rust_helper void rust_helper_init_work_with_key(struct=
 work_struct *work,
 	INIT_LIST_HEAD(&work->entry);
 	work->func =3D func;
 }
+
+__rust_helper
+struct workqueue_struct *rust_helper_alloc_workqueue_str(unsigned int flag=
s, int max_active,
+							 const char *name)
+{
+	return alloc_workqueue("%s", flags, max_active, name);
+}
+
+__rust_helper
+struct workqueue_struct *rust_helper_alloc_workqueue_fmt(unsigned int flag=
s, int max_active,
+							 const void *fmt_args)
+{
+	return alloc_workqueue("%pA", flags, max_active, fmt_args);
+}
diff --git a/rust/kernel/workqueue/builder.rs b/rust/kernel/workqueue/build=
er.rs
new file mode 100644
index 000000000000..71865f2b58f7
--- /dev/null
+++ b/rust/kernel/workqueue/builder.rs
@@ -0,0 +1,371 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Workqueue builders.
+
+use kernel::{
+    alloc::AllocError,
+    prelude::*,
+    workqueue::{
+        OwnedQueue, //
+        Queue,
+    }, //
+};
+
+use core::{
+    marker::PhantomData,
+    ptr::{
+        self,
+        NonNull, //
+    },
+};
+
+/// Workqueue builder.
+///
+/// A valid combination of workqueue flags contains one of the base flags =
(`WQ_UNBOUND`, `WQ_BH`,
+/// or `WQ_PERCPU`) and a combination of modifier flags that are compatibl=
e with the selected base
+/// flag.
+///
+/// For details, please refer to `Documentation/core-api/workqueue.rst`.
+pub struct Builder<Kind> {
+    flags: bindings::wq_flags,
+    max_active: i32,
+    _kind: PhantomData<Kind>,
+}
+
+pub enum TypeUnbound {}
+pub enum TypePercpu {}
+pub enum TypePowerEfficient {}
+pub enum TypeBH {}
+pub enum TypeOrdered {}
+
+/// Entry-points to the builder API.
+impl Queue {
+    /// Build a workqueue whose work may execute on any cpu.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_unbound().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from unbound wq\n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_UNBOUND")]
+    pub fn new_unbound() -> Builder<TypeUnbound> {
+        Builder {
+            flags: bindings::wq_flags_WQ_UNBOUND,
+            max_active: 0,
+            _kind: PhantomData,
+        }
+    }
+
+    /// Build a workqueue whose work items are bound to the CPU they are q=
ueued on.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_percpu().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from percpu wq\n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_PERCPU")]
+    pub fn new_percpu() -> Builder<TypePercpu> {
+        Builder {
+            flags: bindings::wq_flags_WQ_PERCPU,
+            max_active: 0,
+            _kind: PhantomData,
+        }
+    }
+
+    /// Build a power-efficient workqueue.
+    ///
+    /// A power-efficient workqueue is per-CPU by default, but becomes unb=
ound when the
+    /// `workqueue.power_efficient` kernel parameter is set.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_power_efficient().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from power-efficient w=
q\n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_POWER_EFFICIENT")]
+    pub fn new_power_efficient() -> Builder<TypePowerEfficient> {
+        Builder {
+            flags: bindings::wq_flags_WQ_PERCPU | bindings::wq_flags_WQ_PO=
WER_EFFICIENT,
+            max_active: 0,
+            _kind: PhantomData,
+        }
+    }
+
+    /// Build a single-threaded workqueue that executes jobs in order.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_ordered().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from ordered wq\n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "alloc_ordered_workqueue")]
+    #[doc(alias =3D "__WQ_ORDERED")]
+    pub fn new_ordered() -> Builder<TypeOrdered> {
+        Builder {
+            flags: bindings::wq_flags_WQ_UNBOUND | bindings::wq_flags___WQ=
_ORDERED,
+            max_active: 1,
+            _kind: PhantomData,
+        }
+    }
+
+    /// Build a workqueue that executes in bottom-half (softirq) context.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_bh().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from BH wq\n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_BH")]
+    pub fn new_bh() -> Builder<TypeBH> {
+        Builder {
+            flags: bindings::wq_flags_WQ_PERCPU | bindings::wq_flags_WQ_BH=
,
+            max_active: 0,
+            _kind: PhantomData,
+        }
+    }
+}
+
+/// Options that may be used with all workqueue types.
+impl<Kind> Builder<Kind> {
+    /// Mark this workqueue high priority.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_unbound().highpri().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from highpri wq\n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_HIGHPRI")]
+    pub fn highpri(mut self) -> Self {
+        self.flags |=3D bindings::wq_flags_WQ_HIGHPRI;
+        self
+    }
+
+    /// Creates the workqueue.
+    ///
+    /// The provided name is used verbatim as the workqueue name.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// // create an unbound workqueue registered with sysfs
+    /// let wq =3D Queue::new_unbound().sysfs().build(c"my-wq")?;
+    ///
+    /// // spawn a work item on it
+    /// wq.try_spawn(
+    ///     GFP_KERNEL,
+    ///     || pr_warn!("Printing from my-wq\n"),
+    /// )?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "alloc_workqueue")]
+    pub fn build(self, name: &CStr) -> Result<OwnedQueue, AllocError> {
+        // SAFETY:
+        // * `name` is a valid C string for the duration of this call.
+        // * the builder only permits valid flag combinations
+        let ptr =3D unsafe {
+            bindings::alloc_workqueue_str(self.flags, self.max_active, nam=
e.as_char_ptr())
+        };
+
+        // INVARIANT: We successfully created the workqueue, so we can ret=
urn ownership to the
+        // caller.
+        Ok(OwnedQueue {
+            queue: NonNull::new(ptr).ok_or(AllocError)?.cast(),
+        })
+    }
+
+    /// Creates the workqueue.
+    ///
+    /// # Examples
+    ///
+    /// This example shows how to pass a Rust string formatter to the work=
queue name, creating
+    /// workqueues with names such as `my-wq-1` and `my-wq-2`.
+    ///
+    /// ```
+    /// use kernel::workqueue::{Queue, OwnedQueue};
+    ///
+    /// fn my_wq(num: u32) -> Result<OwnedQueue> {
+    ///     // create a percpu workqueue called my-wq-{num}
+    ///     let wq =3D Queue::new_percpu().build_fmt(fmt!("my-wq-{num}"))?=
;
+    ///     Ok(wq)
+    /// }
+    /// ```
+    #[inline]
+    pub fn build_fmt(self, name: kernel::fmt::Arguments<'_>) -> Result<Own=
edQueue, AllocError> {
+        // SAFETY:
+        // * `ptr::from_ref(&name)` points to a valid `Arguments` for `"%p=
A"`.
+        // * the builder only permits valid flag combinations
+        let ptr =3D unsafe {
+            bindings::alloc_workqueue_fmt(
+                self.flags,
+                self.max_active,
+                ptr::from_ref(&name).cast::<c_void>(),
+            )
+        };
+
+        // INVARIANT: We successfully created the workqueue, so we can ret=
urn ownership to the
+        // caller.
+        Ok(OwnedQueue {
+            queue: NonNull::new(ptr).ok_or(AllocError)?.cast(),
+        })
+    }
+}
+
+/// Indicates that this workqueue is threaded.
+pub trait TypeThreaded {}
+impl TypeThreaded for TypeUnbound {}
+impl TypeThreaded for TypePercpu {}
+impl TypeThreaded for TypePowerEfficient {}
+
+/// Options that are not available on BH or ordered workqueues.
+impl<Kind: TypeThreaded> Builder<Kind> {
+    /// Set the maximum number of concurrently executing work items.
+    ///
+    /// For percpu workqueues this is per-CPU. If not set, a default value=
 of
+    /// `WQ_DFL_ACTIVE` is used. The maximum value is `WQ_MAX_ACTIVE`.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_unbound().max_active(16).build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from wq with max_activ=
e=3D16\n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    pub fn max_active(mut self, max_active: u32) -> Self {
+        // If provided `max_active` is greater than `i32::MAX`, then we ne=
ed to trigger the C-side
+        // comparison with `WQ_MAX_ACTIVE`, which we can do by clamping to=
 `i32::MAX`.
+        self.max_active =3D i32::try_from(max_active).unwrap_or(i32::MAX);
+        self
+    }
+}
+
+/// Indicates that this workqueue uses per-CPU worker pools.
+pub trait TypePercpuPool {}
+impl TypePercpuPool for TypePercpu {}
+impl TypePercpuPool for TypePowerEfficient {}
+
+/// Options that are only available on per-CPU workqueues.
+impl<Kind: TypePercpuPool> Builder<Kind> {
+    /// Mark this workqueue as cpu intensive.
+    ///
+    /// Work items will not contribute to the concurrency level, preventin=
g
+    /// them from stalling other work items in the same per-CPU worker poo=
l.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_percpu().cpu_intensive().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from cpu-intensive wq\=
n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_CPU_INTENSIVE")]
+    pub fn cpu_intensive(mut self) -> Self {
+        self.flags |=3D bindings::wq_flags_WQ_CPU_INTENSIVE;
+        self
+    }
+}
+
+/// Indicates that this workqueue runs in a normal context (as opposed to =
softirq context).
+pub trait TypeNormal {}
+impl TypeNormal for TypeUnbound {}
+impl TypeNormal for TypePercpu {}
+impl TypeNormal for TypePowerEfficient {}
+impl TypeNormal for TypeOrdered {}
+
+/// Options that are not available on BH workqueues.
+impl<Kind: TypeNormal> Builder<Kind> {
+    /// Make this workqueue visible in sysfs.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_unbound().sysfs().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from sysfs wq\n"))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_SYSFS")]
+    pub fn sysfs(mut self) -> Self {
+        self.flags |=3D bindings::wq_flags_WQ_SYSFS;
+        self
+    }
+
+    /// Allow this workqueue to be frozen during suspend.
+    ///
+    /// Work items on the workqueue are drained and no new work items star=
t
+    /// execution until thawed.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_unbound().freezable().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from freezable wq\n"))=
?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_FREEZABLE")]
+    pub fn freezable(mut self) -> Self {
+        self.flags |=3D bindings::wq_flags_WQ_FREEZABLE;
+        self
+    }
+
+    /// This workqueue may be used during memory reclaim.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// use kernel::workqueue::Queue;
+    ///
+    /// let wq =3D Queue::new_unbound().mem_reclaim().build(c"my-wq")?;
+    /// wq.try_spawn(GFP_KERNEL, || pr_info!("Hello from mem_reclaim wq\n"=
))?;
+    /// # Ok::<(), Error>(())
+    /// ```
+    #[inline]
+    #[doc(alias =3D "WQ_MEM_RECLAIM")]
+    pub fn mem_reclaim(mut self) -> Self {
+        self.flags |=3D bindings::wq_flags_WQ_MEM_RECLAIM;
+        self
+    }
+}
diff --git a/rust/kernel/workqueue/mod.rs b/rust/kernel/workqueue/mod.rs
index 9baa28de87cd..3277284a5453 100644
--- a/rust/kernel/workqueue/mod.rs
+++ b/rust/kernel/workqueue/mod.rs
@@ -186,7 +186,10 @@
 //! C header: [`include/linux/workqueue.h`](srctree/include/linux/workqueu=
e.h)
=20
 use crate::{
-    alloc::{AllocError, Flags},
+    alloc::{
+        self,
+        AllocError, //
+    },
     container_of,
     prelude::*,
     sync::{
@@ -200,7 +203,14 @@
     time::Jiffies,
     types::Opaque,
 };
-use core::{marker::PhantomData, ptr::NonNull};
+use core::{
+    marker::PhantomData,
+    ops::Deref,
+    ptr::NonNull, //
+};
+
+mod builder;
+pub use self::builder::Builder;
=20
 /// Creates a [`Work`] initialiser with the given name and a newly-created=
 lock class.
 #[macro_export]
@@ -346,7 +356,7 @@ pub fn enqueue_delayed<W, const ID: u64>(
     /// This method can fail because it allocates memory to store the work=
 item.
     pub fn try_spawn<T: 'static + Send + FnOnce()>(
         &self,
-        flags: Flags,
+        flags: alloc::Flags,
         func: T,
     ) -> Result<(), AllocError> {
         let init =3D pin_init!(ClosureWork {
@@ -359,6 +369,41 @@ pub fn try_spawn<T: 'static + Send + FnOnce()>(
     }
 }
=20
+/// An owned kernel work queue.
+///
+/// Dropping a workqueue blocks on all pending work.
+///
+/// # Invariants
+///
+/// `queue` points at a valid workqueue that is owned by this `OwnedQueue`=
.
+pub struct OwnedQueue {
+    queue: NonNull<Queue>,
+}
+
+// SAFETY: `OwnedQueue` uniquely owns a valid `Queue`, which is `Send + Sy=
nc`.
+unsafe impl Send for OwnedQueue {}
+// SAFETY: `&OwnedQueue` only provides `&Queue` (via `Deref`), which is sa=
fe to share.
+unsafe impl Sync for OwnedQueue {}
+
+impl Deref for OwnedQueue {
+    type Target =3D Queue;
+    #[inline]
+    fn deref(&self) -> &Queue {
+        // SAFETY: By the type invariants, this pointer references a valid=
 queue.
+        unsafe { &*self.queue.as_ptr() }
+    }
+}
+
+impl Drop for OwnedQueue {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: This `OwnedQueue` owns a valid workqueue, so we can des=
troy it. There is no
+        // delayed work scheduled on this queue that may attempt to use it=
 after this call, as
+        // scheduling delayed work requires a 'static reference.
+        unsafe { bindings::destroy_workqueue(self.queue.as_ptr().cast()) }
+    }
+}
+
 /// A helper type used in [`try_spawn`].
 ///
 /// [`try_spawn`]: Queue::try_spawn

--=20
2.56.1.987.g2ec0ab4260-goog

