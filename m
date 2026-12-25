Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218292;
	b=cci/XbT+Ah60HYJ5w7WciBiskAcGclu9gMp/FPPF6JV/eYEeJVptraEO1UbMEzNo1LCp
	 +oubKD9/kihvmPRrQbVexgz/Ec3E0aqQd6XWcy/TbTleImf46S4eN+iOp8L9CTGiqAWsA
	 GLcCZlovb2o86HQgFdy8PA7wUbTNIRlA/ClRG/hD9YoMUgbHxFLy98VtLQRPmJXHN+fdq
	 IH7It+TzNu8m9fNtpq4f670sqsuyyzrj1DKTaVwwPrIgS/yKAJUHoYIvSfNNK/YR4rawY
	 5OCLipKKcPSZmEHH5lTZARqpBah7MSSbbW0UO2/LnO+8z7dC6w4KQ2SThhtsUd9QfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
	b=ra9F71O7RMzNKYrJ3+575izaAC1OhUv93KX3ORez8mI0XtYKukcwtvVq87ng3d48f2K4
	 hjBIuYIz8GjZVGDpOdEhgLFrmuDXgKUkUmSbulqiMMdIiTPJjvR6EKXiaUU4t8nrfU1vI
	 kVyo4Y+8yHJGCAm9jk/gphjVHjy8GlGAZduS/ZKAlQi6WBZjCtpkVslglWWI8EJ/3ilu4
	 1WQWm0Fbd2DIa1TkpV0wIi4aK7ZSwgoxYXzz6wIlxLhBicB94NG4p55aJhS4/l6qOFvej
	 QtTFHR+e3LF98++zAAIlg656VowQ4/HTbaPkv+sn3bJ3xCX4FQOgLJk5r7e4afL4Gsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1UjE15E;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC20606A323
	for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 17:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC20606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1UjE15E
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1423875a12.3
        for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 09:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218290; x=1798823090; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=S1UjE15E4dEeyD3cxx19Fpbejc/F08ICVYs3QlgZLhY2ClCxPXhM05Yrd3uhRTvT4j
         snaVP5R3qDWw0lTC1PY29EVrjWf5ct7vQMqhNfKTgBUh0Os5LWIX3X1Yh3zJGTx18FU3
         c2QF0uaLsYffZv/TrSal2AmSdPT6c+dUBrGFpHQAgaMgIjBLKFQ9zdSI/LcyiRBNviLO
         +GEa+FJzs0G0teSjoTFseUGJTzFurVy86d3sIfgRqbpSq4QqPrOLS4Pu6+Ok0EJFQhUs
         pN4CB/P0udhLnF1CdFtdkRN9vSOn+OhKPqGoAmGky1hE2z3znvtTf5VcMtvp+Jfwmn8Q
         sklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218290; x=1798823090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
        b=vi3lb9rq9gLlbjaYaQ1fieQ5cG2xih7riV9u721f/7AA0pyVZeskPsZy38O7cYNSso
         Zc3oa+sRExIwoCLrlacotz++t18u6LNirzy2awmjHnYBjICP+CbKkY6XVb/FE0zZs+zy
         ps5LjMP9NFJSKRmWeZGA8s4WFa+o2ufH2aUEK85f0OkrJZLZDL1za0xg+JuYMjEAjUIF
         BcZTmEqLek3C0lxM0mOE3lt+S7ZYLRjIYQPZM23c1oRlHqyJ4aDvp+va1WBMh3CPiB6d
         gzvZsLGuaR9k21EAJOtocTx0XRDvhfXdcol2qQqdWOfk8PY19i8mJ5uIBnYH7jDKnJY4
         Sapw==
X-Forwarded-Encrypted: i=1; AL+hErFcpsiwJFad0HHizZm2KJjW/V3N0wQnrxlglH+duSADXGfFOZAAgqlNg+eDrh1cAos2GZK7iWisKprtdQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5Y4ZZ7/YQAYt/RbJ5poGAlz8v1/CKX1MaRUKQaAq8fEG39+Jj
	TJ0E66k4VlL1HDYpgLaNxlZctPiu2BSBE1lH6wXlmfp5VwCygIyPdygn
X-Gm-Gg: AZFdTZdD2T9SwmZjKyk709fSx6CNSOZ/FN8LvLr6qLXxm60x2jquMOOff3OmSWahLrX
	l/gCWKCBO8tholId3OAtCSsYLuj+e4eQ8IjnHxtacQLKNdiKl5C/MCIcv8gq8cxyFLtEqBtPsSj
	3J+B15p/dz3ehlKWPVYXJenLfhNNVkEA1SU5aqdkzaZ89oawm/NKh6ddWtFME2X+Z8I7m2jT841
	qx1Vt9JWr4xIp9aQbzxAnnIbY+AxB7dMkSrBqaR+9breckpMwO55YSlwvqqxh3izP7gTj8T8O82
	sMz14lzfo9oD1NUpjDDlH/njZanB+4cmPJkEvqbUkNMfz+y8l/vD8tdomywi1puLPXEjaJFFcEe
	8h4sxbX4+C9oDT69zrZ2NB7bJByaKs4XIfb5zoBE0xX2THqRXcW5/r7RIdhBv0DkT++n9EUMmeB
	xoXtw0EmFOriNKRphXJaD50zuy3DQD1/tLltNdJ7B5KrJ81+Hj1vxUHBk2XzStD09WBiqDsU9Ui
	ntHYSr3F3n2luyOEoeZTHECIHm84ShCUM/exgJcxdOaFUC7/QJEkba17oY/3sEG5qYY/QkOd3UH
	7V8WM1HvTjHdOeSD9XjfkSEBXhWIiDqyqkgm1jNc7SK6RQ5Zl/WtFfr2O9JiGBL9Eb0P68tA6+F
	voiOM
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id 98e67ed59e1d1-3bbbbbd0e86mr10148435a91.67.1798218290591;
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm15394068b3a.38.2026.12.25.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:04:50 -0800 (PST)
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
Subject: [PATCH v2 1/2] rust: docs: remove consecutive empty rustdoc lines
Date: Fri, 25 Dec 2026 22:04:24 +0500
Message-ID: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Remove duplicate empty `///` lines in Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1109
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/block/mq/request.rs  | 1 -
 rust/kernel/debugfs.rs           | 1 -
 rust/kernel/dma.rs               | 1 -
 rust/kernel/dma_buf/dma_fence.rs | 1 -
 rust/kernel/rbtree.rs            | 1 -
 5 files changed, 5 deletions(-)

diff --git a/rust/kernel/block/mq/request.rs b/rust/kernel/block/mq/request.rs
index 6115f9a..3d5c528 100644
--- a/rust/kernel/block/mq/request.rs
+++ b/rust/kernel/block/mq/request.rs
@@ -37,7 +37,6 @@ use core::{
 /// 4. Request is owned by driver with more than one [`ARef`] in existence
 ///    (refcount > 2).
 ///
-///
 /// We need to track 1 and 2 to ensure we fail tag to request conversions for
 /// requests that are not owned by the driver.
 ///
diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs
index 2beb55d..8cf4833 100644
--- a/rust/kernel/debugfs.rs
+++ b/rust/kernel/debugfs.rs
@@ -568,7 +568,6 @@ impl<'data, 'dir> ScopedDir<'data, 'dir> {
     ///
     /// The file contents are generated by calling `f` with `data`.
     ///
-    ///
     /// `f` must be a function item or a non-capturing closure.
     /// This is statically asserted and not a safety requirement.
     ///
diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3..3cd8982 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -398,7 +398,6 @@ impl From<DataDirection> for bindings::dma_data_direction {
 ///
 /// `CoherentBox<[T]>`:
 ///
-///
 /// ```
 /// # use kernel::device::{
 /// #     Bound,
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 40be89d..d396355 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -683,7 +683,6 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 ///
 /// let fctx_data = FenceContextData::new();
 ///
-///
 /// let mut fctx = KBox::pin_init(
 ///     FenceContext::new(0, c"dummy_driver", c"dummy_timeline", fctx_data),
 ///     GFP_KERNEL
diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 938c1ae..75f1fc5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -1176,7 +1176,6 @@ impl<K, V> Iterator for IterRaw<K, V> {
 
 /// A memory reservation for a red-black tree node.
 ///
-///
 /// It contains the memory needed to hold a node that can be inserted into a red-black tree. One
 /// can be obtained by directly allocating it ([`RBTreeNodeReservation::new`]).
 pub struct RBTreeNodeReservation<K, V> {
-- 
2.98.0

