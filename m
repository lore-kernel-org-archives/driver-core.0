Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995661;
	b=FfOJlxNrSsWaa6GodikbcNLNrxz6LPevt5dNcwW3xgUZWvDAaFrFz3IortjXCUhzmgyU
	 6b5lv0M1EVoLKtUlvTaU6fntEumIsTUFbERFjMhDwd7xS1ca/+imdCD2LCF4Kjtkf7k6z
	 jodQvGKki0md19Z7BcnVzHw5yNGxMRWwxg53zjV+yEp/p0MH8AEDjTHSXrf49WWr9IFUQ
	 MN4kX25rF4iCVb0sMJYWOEyBaVzSIKNqfvnlbYL2eLEletbyi1K6wzK+mz0wuwouUs0QC
	 Ceo9LIRSQST7tGZJETHquWoy0ekH3gAausQLVY4evXkOO8H3Lis9GSwvVTRwm0sZmng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=V/81b4AYCHoj6Wc6w8e/ovZPwmOJNpwa0GRFBNG6VEg=;
	b=t37lQRamw2FxVKWBw/tU6PTUoJU/MMr0LKJX/KuI7+TPvkpYu/tooj3BpxpQAweEBy86
	 ngTVNbM5lkV0IvKhOxvdzO6A/+Vs7tmdMVHXTgK0WA1VJGLQceP0cQCsp4u8U95AkiYCV
	 +nbRREyV4isG8YmNI84EDl80p+4R+2weLJfICAGjMbBAFhLBypg4ku/4+48XnqNtRujlY
	 4XQAeHgNUHGdOICRoSym2ozXz1PcoXo92lLGNhExasGgKqp26yWkC0k4hLjClhqNU3rr6
	 dvNFwARVFtHnrJ8KwSYaD5XFGk+zV5K3tdIYUfTeU258ep/6qVoYBOtX9uNNJRSZqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ub7SLcfi;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06F1606A693
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 13:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06F1606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ub7SLcfi
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c555b4da16dso87943666b.1
        for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 05:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796995652; x=1797600452; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/81b4AYCHoj6Wc6w8e/ovZPwmOJNpwa0GRFBNG6VEg=;
        b=Ub7SLcfiL0+BpItGSXW1Mulx3FjcBuNz69wUedcFrOaPyk52GWsxG2iPWuETcK6pkH
         /P3dJVXfxzaRkuQSqIxfVbxcoQEuVm2IDqVJa5TFcr6/Xv79L+v9h3Xdp5hFONDXGkzE
         RBF1fyVQemMttaA8aUvf7vzTS50Vs129H3sXenkmegTgTLJf4pWiZ6oVz8BSNgBYawjf
         rDpx92KJNvLmyBb64wF1WBU3p4Xny7ft+ivR6ME0jmRwULfoXzGTuIUmPFwgSjNw5iJb
         d6Aa75KSlDZ7gYBd//7eCfMkCEVVeGROH58TbyMRjqobDkzO7rDxhJ0Ik1Wxf/hMDrV0
         bsuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995652; x=1797600452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/81b4AYCHoj6Wc6w8e/ovZPwmOJNpwa0GRFBNG6VEg=;
        b=gx0gyI+G2JIxGYm9Sa5rLs4+8xcmoANP3xWbTJjCx/0Tcq7qbi93/v6cdxkhlbfKOJ
         9XvrqNu4MQD12z4p+/4SL+Ys2nvqfuR0SLf/JmKkBItBhYclEps09rbwaZULHTOp/Hj6
         /ba8Ey8TXax2KX70P6AcHYvg6c5oePEfpy9yKDZsg6J6B5ALRchXNSTFZqoXK5jZnTjF
         XHEEJ0qCwJQro7otIPILNPKBFrjaGv2j3kYd5+9zWhqthD8ikg8+f/oVrgkX87H794nh
         pqWRAvLnf8vkLjiFi9G14kwBrxcpSotd0LhX7yNPWOMQWhoRLQdGK4gbjnHmKB7MV2lm
         xHVA==
X-Forwarded-Encrypted: i=1; AL+hErFjV0R/jdUXrMWhFHEAVibzO4WPsWpLBC7MTlUXDpZ+weWLfQCrdPb2o7e0Cw3zySSU2hCRCq+kuE3rew==@lists.linux.dev
X-Gm-Message-State: AB4q+uEr4yuQNcjxiI1cPKjd/a4TuRiEdbm60I6kBMJnR+zcClholjFl
	RXetHN7ZD5PkHcDiH7DishGWRJkwNOUNiNyJkipcC0puJ0fIbGlDHzeDcCLHfd2CkfTPtr/j2Yy
	5n3H+BAv5vgSZ1pyiTg==
X-Received: from ejcr6.prod.google.com ([2002:a17:906:2806:b0:c55:8d50:b23d])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:7281:b0:c52:5d38:c205 with SMTP id a640c23a62f3a-c55d11ff86dmr208447866b.35.1796995652076;
 Fri, 11 Dec 2026 05:27:32 -0800 (PST)
Date: Fri, 11 Dec 2026 13:27:19 +0000
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3445; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=2ViV5fEwYdkmm9k8nMitSAL1rIl02wzJzndAVhvNkiM=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrG/pAWBmnY9htmJNC7yT601Qobo3FDSMKNa/kR
 Ep8BJnayLKJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxv6QAAKCRAEWL7uWMY5
 RnTzD/9wtlaf/z+2Uzofv3TMfhUvI1dbTi0MT7HtVv1jplhQAv4eP//27B4zdAt+wfYY3U01Ura
 6Vg3EI7lMaC/eIPjHx8H3GpvvG7fsNKKJvBsWvcze78gA+aignIWrFxXHReaKR/ZUJx6lYhnJTb
 nzbKUzOEK/ghz0gV43iapojde5DgQ54HAx41LIB27ozRPiYXOtKVfliCtILTpjP7rQlhu+kVq90
 x9jF0DQTHLUZ6o4uIKTKd9PFbyzcnaWUBFljqceDhZxHnJyy94Y4XeokejiHit1rc7i5KWD7tK5
 5E+0bgTBFFrO1hxjejTOh/ikZpQB+ULAiPH4RBeiDXF1XoKJRbvUHbwCPVONsDRRWLkIqXa/Rbu
 AqsZDofMFSfsZCgkbPuCEHpbAFyRirDLx3SFUGOfBWqcP1FpbZRhk8T3a0plYxE4ouR/dPXnFnQ
 Kn0YF0yhKz4rn0zGMo7Qj99ApoWcF+hbKftgrVL557EvKTBSXsx+31aQYmK8MsnAHYCnO2aceds
 0BGRDU7Hn0aRmlAbGR8y7FX6HN/lOUnF8ZGs/8aSKju6mK2me5gi1Se/z6fDbyAPihyRckHtpnm
 /DWjAzIhO8IyY5ctfLjrh0aEvYnK70tDZZnQbMBf1S+fnIbCvisfC72Ytf5VVz7qDoAD3OpLqyt fkiOR8HDvdKaf2Q==
X-Mailer: b4 0.14.3
Message-ID: <20261211-rust-workqueue-v5-1-c9f03cb01d5b@google.com>
Subject: [PATCH v5 1/5] rust: workqueue: support stack-allocated work items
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

Pass `object_is_on_stack(work)` to `__init_work()` in
`rust_helper_init_work_with_key()` instead of taking an explicit
`onstack` parameter, and call `destroy_work_on_stack()` when `Work` is
dropped. This ensures `CONFIG_DEBUG_OBJECTS_WORK` properly tracks and
cleans up stack-allocated work items without requiring separate
constructors.

Fixes: 7324b88975c5 ("rust: workqueue: add helper for defining work_struct fields")
Reviewed-by: Gary Guo <gary@garyguo.net>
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
 
+#include <linux/sched/task_stack.h>
 #include <linux/workqueue.h>
 
 __rust_helper void rust_helper_init_work_with_key(struct work_struct *work,
 						  work_func_t func,
-						  bool onstack,
 						  const char *name,
 						  struct lock_class_key *key)
 {
-	__init_work(work, onstack);
+	if (IS_ENABLED(CONFIG_DEBUG_OBJECTS_WORK))
+		__init_work(work, object_is_on_stack(work));
 	work->data = (atomic_long_t)WORK_DATA_INIT();
 	lockdep_init_map(&work->lockdep_map, name, key, 0);
 	INIT_LIST_HEAD(&work->entry);
diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
index a872f9fffb90..f7072dbbdf81 100644
--- a/rust/kernel/workqueue.rs
+++ b/rust/kernel/workqueue.rs
@@ -481,7 +481,7 @@ pub trait WorkItem<const ID: u64 = 0> {
 /// This is a helper type used to associate a `work_struct` with the [`WorkItem`] that uses it.
 ///
 /// [`run`]: WorkItemPointer::run
-#[pin_data]
+#[pin_data(PinnedDrop)]
 #[repr(transparent)]
 pub struct Work<T: ?Sized, const ID: u64 = 0> {
     #[pin]
@@ -513,7 +513,6 @@ pub fn new(name: &'static CStr, key: Pin<&'static LockClassKey>) -> impl PinInit
                     bindings::init_work_with_key(
                         slot,
                         Some(T::Pointer::run),
-                        false,
                         name.as_char_ptr(),
                         key.as_ptr(),
                     )
@@ -539,6 +538,19 @@ pub unsafe fn raw_get(ptr: *const Self) -> *mut bindings::work_struct {
     }
 }
 
+#[pinned_drop]
+impl<T: ?Sized, const ID: u64> PinnedDrop for Work<T, ID> {
+    #[inline]
+    fn drop(self: Pin<&mut Self>) {
+        #[cfg(CONFIG_DEBUG_OBJECTS_WORK)]
+        // SAFETY: `self.work.get()` points to a valid `work_struct` initialized in `Work::new`,
+        // and the work item is not currently queued because `Self` is being dropped.
+        unsafe {
+            bindings::destroy_work_on_stack(self.work.get())
+        }
+    }
+}
+
 /// Declares that a type contains a [`Work<T, ID>`].
 ///
 /// The intended way of using this trait is via the [`impl_has_work!`] macro. You can use the macro
@@ -686,7 +698,6 @@ pub fn new(
                     bindings::init_work_with_key(
                         core::ptr::addr_of_mut!((*slot).work),
                         Some(T::Pointer::run),
-                        false,
                         work_name.as_char_ptr(),
                         work_key.as_ptr(),
                     )

-- 
2.56.1.987.g2ec0ab4260-goog

