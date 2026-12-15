Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335859;
	b=Jcz5309Dmqt8k3vnlgufOoaIIFqSRBYM76nONUOKSCZx2zsgNZxqoQEk9Dwm/c/l7c6b
	 bnl3WDnTpxY/WmwSbu3osZ0MNph7q0lGzbmXjS0Qt+KoOvRCxyCiP615P3ukscAL5Nob8
	 Gs9AvQMmgQQIC2jAjMmgx4QUuh7Sk5guiHPg7IpDAIvgaps9oCKnKNfLUvSDHaLDh1mAq
	 pmRX26UORec1KvtekiH5JmDquCjhx9j13s8gDYbGPoOjRy6sSlCkfPTuyU6v65x99E241
	 WZh4FRjeLm157bRki9dXkmUejYV+vsgqOtw7E/+A7YbuUeWwkRwvFbPEHroBeLfS/VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bt/hH+BT+p/f/yfOebegtB03i1myMg1pkjABJtHI3x0=;
	b=2tQJMPL9EWIia5xrub0MVFJu8OXZxbxiRYU98b3+oBDwLNUktXKv1rmVvbRq2dPyrsrM
	 VY3ILcs2mErV/B1V52MxVUmxxh6AqKVeisVOPlsHj/FBMFvaRYr7gvA9Zvz/72S9vfykN
	 D81YEURM51mY3msL+HtjtjpoL0brO2e81TUwxZ/ETn29+JKFpoWw5rzDJ6Oq6Sq01sfUt
	 Tg6wdVC77V3hANvTv6WJgwglownG9+uAB85FWtPN5YtP70H5TC8mDciE82+rIVtAu9k+u
	 vHxW2q6RPEFFEcIWqiAh//iU/iSefa4rum/T5IzQPPRyH7i8pU/CNwXweCiF0YE340g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+B4GRxw;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA71606A68A
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 11:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA71606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+B4GRxw
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c554807b1ccso69379966b.2
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 03:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335857; x=1797940657; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bt/hH+BT+p/f/yfOebegtB03i1myMg1pkjABJtHI3x0=;
        b=S+B4GRxw+vrb6Jh3z9idAeHBFOPDBU5VJ4nWvaoIamdo+iu2PNo9lWacc75gz1pqVc
         2vCyd38dbLGVGytVMXhujgquPMWOuh4h+4Mvub61dpW/KbCzibwqXQvi8pq5jxvliMN2
         3Wqh7d/2NIQqQTxfV5uWUOR/R6k7zplGKyfEBe0tzTLKXEjh6QWNEHHu887PLODSB/tJ
         r2DzUqD8mRmOTh40J1DF5Heq6+xhAZVHiaozqYsrhtQYTVcRmFGJudyrMcBPzvEfIZbq
         iksGWLHFXPg3U4dSwH4E2UG8s9uHqPOGEkxwcYSYFNgxf7A/0fvJNsRP7rCUXi1Fsl+r
         gqeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335857; x=1797940657;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bt/hH+BT+p/f/yfOebegtB03i1myMg1pkjABJtHI3x0=;
        b=xn2VcxHmQ1fP7MXBQtxeirDT4WS0EHoEOu5qD5avdPc/LBjYM4JIF/vt2RVVMyqY88
         91HFNZrvQr3FGUJMYOKAEUOMmqwMqe+BdkaqAzjfoNXX8Ja67f/Fj3ms7uaRabB9yOL4
         +L9QpP+GRYztCBxJoklWSSsVhgulawRJEzzaAUy7MXKjTEt8F+IVT2XUJY9cOIdc2OaP
         Au5ubzLtTW0QIYSsCcWJ/2L8KUj5j0BZ4Euwrf5KrauRPTgVtC+3gl4TgIXsExLIxfuE
         ndgmnzmX5knzveJAh8Tp6K6aG8UZSAQposQT5y6No+zS7eTIIxH+T50xv/nZ7LaG/qRC
         bEOA==
X-Forwarded-Encrypted: i=1; AL+hErEkYcYIwpLx7xlxQKWS1YomBce1CadL77OsnvlPZVO52fn52NRz1VJpC1DJAlzjCXgiLf993zDOMvH0PQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEmZJZsWYAlr/AnNupfsVfMfpTuk9AqwOjYpLdgjpcuCmC/e+O0
	NEBgxnBKfXs+XCFnTSdanjXiASnWa6nuEweVNsCexnbeq6IHccWFHkhiULDFSARUmt3GYuYoe23
	1lm+6vCOCIC63et4k1Q==
X-Received: from ejde3.prod.google.com ([2002:a17:906:803:b0:c50:adbc:15ed])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:c112:b0:c55:88f8:755 with SMTP id a640c23a62f3a-c564b32d825mr143006066b.42.1797335856332;
 Tue, 15 Dec 2026 03:57:36 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:23 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3492; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=SIP02wBdQYIjD8dyOCuz/Of020sHV6qVQPA5CPLAZVE=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISstIZhChlrpShUN68mGjjMaFkfJ5z/PcCuD9
 3yIVugRWm2JAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErLQAKCRAEWL7uWMY5
 RmzqD/90wXFP4Zg8qhNVBOGUJjohGWmOctMz+1NRu58wyVaJEAnll4CxELuz9RFPELv3MIBpYia
 ueEFBmDD2GYUc8BGWWOjGmWF83ziwwVMK+MMsdXBk3hM1kGeiQ8IsWAFCUwAii8AJsLVuL0r4x2
 5HK0xYcgBrVpb0QANsBxODaxuoNLToPuqYAx/jTiGcqCJeeSK78rKb5YG0/jbHW+SYDLQKH8f09
 WHseE6ZkIOJDrwWoDEi3YxZ9p3KhJHWcwKb0XcJHLoPOJoEkG+Wd2BdvvUf2vEM8I0DJXhGk7V6
 ffUk5SBqFqaP41tPxy8y5roeILr2ld6xHgv0w1n0mVxgtxZwalf5ZcSGGLb2jvfMChm3FxrMqAW
 GGkU85m4kziyaKG6KrQhDJF5vfrv5MbWlrR+EmucUfKklJKSJI4qz4SGzSNQ3+8i81NWThaX/mA
 lxsTd2etNFOk+VwSuBfnRLnvCKB2ysYt6w7GzoZjGlBurlwEN+RIRILRcv7+voYnj9yro30EYA2
 eoPfgxZnw7++8m5zzLH6L7m+GoBtvnyJi6KqvfPTuTzWKUkMdEKcz7u8/KvHtUkwlKCBdXnEkbU
 TBfz35zV2JlEyT2y+/0L48rEShufzxvktSlOvy+kAnymqLdXKgWB/+pAHVsCHN+B6JJcywV+ZUD gniTN+Sb/eNKLyw==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-1-9143688862d7@google.com>
Subject: [PATCH v6 1/5] rust: workqueue: support stack-allocated work items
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

Pass `object_is_on_stack(work)` to `__init_work()` in
`rust_helper_init_work_with_key()` instead of taking an explicit
`onstack` parameter, and call `destroy_work_on_stack()` when `Work` is
dropped. This ensures `CONFIG_DEBUG_OBJECTS_WORK` properly tracks and
cleans up stack-allocated work items without requiring separate
constructors.

Fixes: 7324b88975c5 ("rust: workqueue: add helper for defining work_struct =
fields")
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/helpers/workqueue.c |  5 +++--
 rust/kernel/workqueue.rs | 17 ++++++++++++++---
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/rust/helpers/workqueue.c b/rust/helpers/workqueue.c
index ce1c3a5b2150..c8ac65a2aa06 100644
--- a/rust/helpers/workqueue.c
+++ b/rust/helpers/workqueue.c
@@ -1,14 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
=20
+#include <linux/sched/task_stack.h>
 #include <linux/workqueue.h>
=20
 __rust_helper void rust_helper_init_work_with_key(struct work_struct *work=
,
 						  work_func_t func,
-						  bool onstack,
 						  const char *name,
 						  struct lock_class_key *key)
 {
-	__init_work(work, onstack);
+	if (IS_ENABLED(CONFIG_DEBUG_OBJECTS_WORK))
+		__init_work(work, object_is_on_stack(work));
 	work->data =3D (atomic_long_t)WORK_DATA_INIT();
 	lockdep_init_map(&work->lockdep_map, name, key, 0);
 	INIT_LIST_HEAD(&work->entry);
diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
index a872f9fffb90..f7072dbbdf81 100644
--- a/rust/kernel/workqueue.rs
+++ b/rust/kernel/workqueue.rs
@@ -481,7 +481,7 @@ pub trait WorkItem<const ID: u64 =3D 0> {
 /// This is a helper type used to associate a `work_struct` with the [`Wor=
kItem`] that uses it.
 ///
 /// [`run`]: WorkItemPointer::run
-#[pin_data]
+#[pin_data(PinnedDrop)]
 #[repr(transparent)]
 pub struct Work<T: ?Sized, const ID: u64 =3D 0> {
     #[pin]
@@ -513,7 +513,6 @@ pub fn new(name: &'static CStr, key: Pin<&'static LockC=
lassKey>) -> impl PinInit
                     bindings::init_work_with_key(
                         slot,
                         Some(T::Pointer::run),
-                        false,
                         name.as_char_ptr(),
                         key.as_ptr(),
                     )
@@ -539,6 +538,19 @@ pub unsafe fn raw_get(ptr: *const Self) -> *mut bindin=
gs::work_struct {
     }
 }
=20
+#[pinned_drop]
+impl<T: ?Sized, const ID: u64> PinnedDrop for Work<T, ID> {
+    #[inline]
+    fn drop(self: Pin<&mut Self>) {
+        #[cfg(CONFIG_DEBUG_OBJECTS_WORK)]
+        // SAFETY: `self.work.get()` points to a valid `work_struct` initi=
alized in `Work::new`,
+        // and the work item is not currently queued because `Self` is bei=
ng dropped.
+        unsafe {
+            bindings::destroy_work_on_stack(self.work.get())
+        }
+    }
+}
+
 /// Declares that a type contains a [`Work<T, ID>`].
 ///
 /// The intended way of using this trait is via the [`impl_has_work!`] mac=
ro. You can use the macro
@@ -686,7 +698,6 @@ pub fn new(
                     bindings::init_work_with_key(
                         core::ptr::addr_of_mut!((*slot).work),
                         Some(T::Pointer::run),
-                        false,
                         work_name.as_char_ptr(),
                         work_key.as_ptr(),
                     )

--=20
2.56.1.987.g2ec0ab4260-goog

