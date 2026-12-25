Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218318;
	b=vXO+tfUTb0N6tGlUyakFzT1fcJIBxXH9xFhq4qHhUNCCSqPiEih8uyK3nAmke0VU1YwG
	 JtIKf1kA59I434QYXtHtB00CRlQDOLPpqSUmdDZvc6JdSSXM9pmwcYpGD1fRASH59l4mn
	 5GSVi6ogewR/oQ63yIG5IKZlc4l2XZRVXscvHMGj3Lx0o5arS+gHVLUq6rMATdsi6Jpe1
	 QeIWHvRLBgx+b8tUGKVvRurHOGjskwIjFoohNq3VgUlrbgtEiXzPR4tLqJM5TwUpZBMgX
	 swDVcZp7lPL9ILYm+s3Bs4AMfZYTVfjm6+Tf/9zoGwEozVtzkHT+kFhspmHzYmWnRQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
	b=PEH277OTrgZuHzkwuBt9avcKNpqWnqdF8EcKiSRnZTIqSFNRDPiORm+LDmybpADM7c/Q
	 VB3vBdDy+IUg+uKh2yfaqXuiRcZvdDgngvtdJY09dG5witMCpJtlhdjcI6SFFSCBHUcFW
	 XMxbWIv6Fg7mm/RxuZc/LYW4sUdHcRu+TXZBzzCWgUtroe4Fg3XHh+26k4Oi6Sv7A4TM9
	 QzZ+jhPhyM9sewmrkfVyN+V9UTb7TP3jpNzDFg0Vt4iL+Kfo05ek2UT/i5pClLvBj6a+L
	 g8emTYPu2RBGdmZp2xUvLo6VVXdGw6xjxM/jihC7b4d9VGny03Es4VgPdvohxL/Pnyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbB6DD0A;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05882606A321
	for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 17:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05882606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbB6DD0A
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so14037675ad.1
        for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218316; x=1798823116; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
        b=DbB6DD0Ao6wsNo9DG4hkNygVN88K1AQZFpPVd5rICpRtZzNF2nMI7jWBfxE76VVf7H
         BY54ei7oQos0ABkgEvqlrQ8YPx/eHEXORKRLT5we0dyT6EWWb20qDNrWNTkIKUuIa9P/
         JEtxZuAuFtrEVlX8gmGZEUsRO5kpHcdT2UnmWbxncluCt/sxyRWrIaVK3n+K/HhF6Div
         jZmdg3RRzmmIfzqvQuPHb06ZtaxQvDUw+e6QR4AKmS6vgenKMzQdk2ZeucxfGeIN0qhQ
         DfeZCTbVAysbfbwOUP3aWnD3khp1oOMsfXEtoM06IZvR/BAw0RACI91mnJao9QN1P5K1
         TsZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218316; x=1798823116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
        b=CVAIDHnMCawYNqITfEz5iXAeDZdjXNxrzckhTQCzxEtMjk8tLX0tYJnSy/1Gt7pa8G
         XqAC/hU4vvKCrdU2Zx2+x7gab0vDQAfFqLMhtQmKHJGx1eqAqJSYvduwjgrr7wSstY2K
         g1vhL6oDzzjNgytt8pQHn+h4q66JAuDByEb0BhHFaLJ69E6etpN+Djhx0X0uYTtlKFC9
         Y/ez4A1Kg6ugoMRkCsZtWAJviYCvXPE4xrqZMyJWxuH0Ue1O9Ac6Z8w0GnyJ9dbTKk3q
         aR5xzSCRTD0mwkbmTAN4IPLyxmxuxTXwBWQ59WfzVvz56dCMA9QhHKTWwHP2EEWnp2vs
         lMbA==
X-Forwarded-Encrypted: i=1; AL+hErFt6jsbH4i7I+uuCCjGizEq0BqzDTW8mtSXQYwB/RbRCH+1/1Zf4JhrINCR6SagDdGqavZOC8Ji6VRztA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVq3105z/7O4gP9Su6IRDYNQd90eJWvpgOtiQRGjYGisgp431p
	MSMcr6QM5sI01ZXR0B5I5lBWvfwZJKvYOnAAbcYWX4kiJ+dz3r3JHUhV
X-Gm-Gg: AZFdTZetfZhw7FG14kbLql+LccCv9J2KBRu9tnMXqS9C2kCVENoSZtNNkK5Dcio6YeU
	caRGk70jnjeRhNAdAiIr1kXPWJtgLWgVEYkUrmz77ZeNr4zpTFthUXdu278dwZ7ciffalXrzbux
	JxpJYupzhxgnhIxIrEhxYlV4VSDd7S8AQIOs8IBGpoMokRfdHosky6m7wu9/Y9diSx2wkPFbo+Y
	zOz0Dfwwz0pjwTq1RNzWzr35KB5cu/dor5j5WPSwDG9UwN6LNQmhQ+JoqCyngHK1QRw1O5zfMZZ
	m6lN31+Q3uAry6jSfG8RvunIAXu7YG3VzMuiuXSxhQCNVHhIxnXr2CyBzsCTJcmiffj72JXtjvl
	y1/0QtfWqZTOjinUSCDTsnqs2KsJCUWXx7Lp57hxOcmsDJHwE0io0SVU363xT1ed87/9PsfP8sJ
	wWNhAbYiGoZKgShSc82QmdWl2WLZDU9uVJE3fDud+2VucP7a+e5bSSB7qwr+iq5Vsh4JNXmiQIL
	UbWDJx1YwF/RvjGQGkkh4zVjBjctsdwzdAjpdOelLW/qENTXv+UgbWdtshsTX/BjRupbdR9Khm/
	QJGap6u24z5ozfGLYq4wzNICJytAd064LwAMH6XGvWIrVbQwfZTuWUYUa5YQLe6UrVOR8PCSZm1
	Q4Wrc
X-Received: by 2002:a17:902:e74d:b0:2f5:a1a0:2b42 with SMTP id d9443c01a7336-2f76588b4a2mr91109865ad.11.1798218316192;
        Fri, 25 Dec 2026 09:05:16 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm113069465ad.36.2026.12.25.09.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:05:15 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	gregkh@linuxfoundation.org,
	abdiel.janulgue@gmail.com,
	christian.koenig@amd.com,
	igor.korotin@linux.dev,
	johan@kernel.org,
	liam@infradead.org,
	phasta@kernel.org,
	rafael@kernel.org,
	robin.murphy@arm.com,
	sumits@kernel.org,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-block@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH v2 2/2] rust: docs: pluralize rustdoc section headers
Date: Fri, 25 Dec 2026 22:04:25 +0500
Message-ID: <20261225170425.89314-2-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
References: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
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

Use the preferred plural section names `# Examples` and `# Invariants` in
Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1110
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/debugfs/file_ops.rs  | 2 +-
 rust/kernel/dma_buf/dma_fence.rs | 2 +-
 rust/kernel/i2c.rs               | 2 +-
 rust/kernel/io.rs                | 2 +-
 rust/kernel/page.rs              | 2 +-
 rust/kernel/sync/set_once.rs     | 2 +-
 rust/kernel/uaccess.rs           | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/debugfs/file_ops.rs b/rust/kernel/debugfs/file_ops.rs
index 47acc48..7a863aa 100644
--- a/rust/kernel/debugfs/file_ops.rs
+++ b/rust/kernel/debugfs/file_ops.rs
@@ -20,7 +20,7 @@ use crate::{
 
 use core::marker::PhantomData;
 
-/// # Invariant
+/// # Invariants
 ///
 /// `FileOps<T>` will always contain an `operations` which is safe to use for a file backed
 /// off an inode which has a pointer to a `T` in its private data that is safe to convert
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index d396355..9c1b6b2 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -275,7 +275,7 @@ impl<T> From<AllocError> for CallbackError<T> {
 ///
 /// When the fence signals, the callback will be invoked.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```rust
 /// use kernel::dma_buf::FenceCallback;
diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b15e73b..047a98b 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -237,7 +237,7 @@ macro_rules! module_i2c_driver {
 ///
 /// Drivers must implement this trait in order to get a i2c driver registered.
 ///
-/// # Example
+/// # Examples
 ///
 ///```
 /// # use kernel::{acpi, bindings, device::Core, i2c, of};
diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index 1dae2dc..fbf17e8 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -1232,7 +1232,7 @@ impl<'a, T: IoBase<'a>> Io<'a> for T {}
 
 /// A view of memory-mapped I/O region.
 ///
-/// # Invariant
+/// # Invariants
 ///
 /// `ptr` points to a valid and aligned memory-mapped I/O region for the duration lifetime `'a`.
 pub struct Mmio<'a, T: ?Sized> {
diff --git a/rust/kernel/page.rs b/rust/kernel/page.rs
index 1c0796e..ab1562c 100644
--- a/rust/kernel/page.rs
+++ b/rust/kernel/page.rs
@@ -70,7 +70,7 @@ pub const fn page_align(addr: usize) -> Option<usize> {
 /// This type provides a borrowed version of a [`Page`] that is owned by some other entity, e.g. a
 /// [`Vmalloc`] allocation such as [`VBox`].
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::{bindings, prelude::*};
diff --git a/rust/kernel/sync/set_once.rs b/rust/kernel/sync/set_once.rs
index 139cef0..7bb6796 100644
--- a/rust/kernel/sync/set_once.rs
+++ b/rust/kernel/sync/set_once.rs
@@ -23,7 +23,7 @@ use core::{cell::UnsafeCell, mem::MaybeUninit};
 /// - `init == 2` if and only if `value` is initialized and valid for shared
 ///   access.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::sync::SetOnce;
diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index 9c79309..e4b8267 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -559,7 +559,7 @@ impl UserSliceWriter {
     /// Note: The memory may be concurrently modified by hardware (e.g., DMA). In such cases,
     /// the copied data may be inconsistent, but this does not cause undefined behavior.
     ///
-    /// # Example
+    /// # Examples
     ///
     /// Copy the first 256 bytes of a DMA coherent allocation into a userspace buffer:
     ///
-- 
2.98.0

