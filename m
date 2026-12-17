Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500060;
	b=sXj66XwXGrY3tU7dQZz2FhrCWmGzCLeNSmOso1GLZJfmpzN9lbFR7/h6vdJSle7mh9HE
	 ZTkhZs3e9ponomd9j9t81v5uCaLZwp2x8n4W6OQCpIsXE3aDJ3vexJJkI530rvR+Jx5F2
	 VUxsqKqiYAAuFptnUpMhhiVjR+v7qRgtkNiFgTWPP/Z/00JGToG559wrwKE5u6nkSc2O+
	 IcnLp2ohf2ATLMDr8UkwwD9KxTBMGOa7m0A33hu4XzF31pjt7dLq+jS2mHqDZrVzjByXh
	 AwdZgHhMO/NoLXHnSKqwnSNpESNpCQYu1Dfjs54QNFC6zoU9Wfrfv8Qh6Xm7N04CMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=nPbDs+PeovfQaWJQbvzdM4hf4NDWDKDyC6+PBI1vimM=;
	b=WrkF1//nBaHQ5EM10uPyGyxdhlLm3+ACkdsaKnYWLQ3W8DlPY1r91mRDEEd+BiwG8Kxi
	 r6ItSaHbBVbVR2RSxBL4OYVMiiiamZtHoKpwOVQd2dNuYDOzvnq+E3Qyioo3imFtGdJzG
	 GUHRkchtQ1YGF8S78BRKHY5doOVAyQP22ywmNU7EGNKIpUDsILlzgl2TJ1JF09A39Gj2c
	 S7PdFbucUxmOIcdCC2Ii6xSSvxFKKVdcruIwq0sBAlTmuOERdMjg1ieoZGHBQxRIdPoHK
	 UZp3yX46ebDmU4+TnXVu1Y/uV1zyexSo8BBokxPV1BoVbmFmoh5qtptP1H0hAJuyNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAX6zgIn;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB665606A32F
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 09:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB665606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAX6zgIn
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2f59de176so388361b3a.2
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500059; x=1798104859; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nPbDs+PeovfQaWJQbvzdM4hf4NDWDKDyC6+PBI1vimM=;
        b=mAX6zgInUJ/bOcilZqWOhWaVxyRbhYYCsrvsTRg0fsUoHtxHi4wvZ43mDisuAr4g0D
         D41KMAT4TZGjy16YNrK3TvGL/eEZBvjL1ME4qSNsqTiflmEW++u10XVIFXNfx5sExRLx
         +MA2waZsjWjC/3KrWpopxjqBwa3n+me/zaIHUKWrS7jfmCSEobK9rHA8FmNGdiWlC49U
         MopOVUT65japkzDEGDzIZqQbUDWevI6UO5isHmHauzuK7YKlDY746S/MYBS+OSqFUwhb
         P8EU1dB9pxbJDm9E/n/1iGgaStk3BCIPKYVxZZan6gMpVto4XO4ZAxr/3cwTI/P7BjJJ
         HoaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500059; x=1798104859;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPbDs+PeovfQaWJQbvzdM4hf4NDWDKDyC6+PBI1vimM=;
        b=rBjDuI4dYIB3U8usEsWjl9kmhsSD7RlmybuV5NjAonIjIGPgylF7tfYsmnWJbxALQq
         jb7Vm06fNCcaWN0hnIEONY2JVxGL63VyTgNgRiVHtH1gTeHkzxlWz8vtGKkrrGAccYSO
         TMkCMdGssbs25zL0dKPevSVNetXIe1Wth8HjG02jC8rHI+/5jK4NGYrL3GkrRLk7DjSN
         pMNNgvCOzRYbWrGIds75FBedyHl5QXUDUvfVC13NWhbDhSrS+jJirXD2PyJGlBQrl+9m
         FW2w1x+Jg4owiDXgCBq4m3M8l5hQCRSrOhgrTZCvDdKtNVFX2jx44xNjPjYW+N+MYPwi
         dUDg==
X-Forwarded-Encrypted: i=1; AL+hErGM8LB0Ej3UCVteTNEffi83pLpoEBdZBUEQet2gsp410tS2qzl1GCnLQY3ZnTxNdAi/KrznL9waZEQJQg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFy1cLOUA3u1G9VUOpngcJPhzJLNxjsgocjYMZ8GO6FlHSjR7hC
	nYKP80iVqJtCh6J5ibAytcolY1Zn+XSaFItOQcG4nLcMXMxlqzaSXJQ7
X-Gm-Gg: AZFdTZc0GyzTanSpVkmhbqAnM43m/NpyhjIGYuKfYKD6o5gGMmVR+i280/D6syD+h+g
	c/DAHB1J9W/Ra2B9UhNGihiJWWBSp9f1twx4zdSZ1RE3pqkONz1Eh21d8jvPL52K1QtKbQ59Cis
	El5kgQhkIOybGsdfPHJ73kuix2GObI0zxLYHTMz3bih/tJIbibQjhMC4a6JCw9KBfKwNxoxvuYb
	Lk/AL3dg018KRmJY9H4S47Y8XGV5zAiCmm0q8ZbErtGAakE2nmoxYJyOnaintWA7Zenp0fP2QJy
	SdukwRWDOtzk/saVcH7hOqksNZQK4zcFD6PLx19FXNjBzdY2Bd6+KqB6bwm1fFEOU1X/SWB7Fgg
	1WhRAoiZABav5yKHyS3YImCmsvMj8DnMGtsXpFaE0wDPettTuFFfZKyXB5DJ7L62mn2wrMOLfxE
	h50waQgkQyc3zbz9f1gXSVsxsBLbTwsrGuBriCvkLGXopxm6sbfm4FZjdU2TLkw2D3jsP4EmSr4
	5Ilrrbkn7TVXIq/Rgrbbej6KXw31DDSbsgIeIfqMBIGksromATHHc3DzWPbS1cagVmkWIaKwt7J
	OTGojJddQM/vCSWxgnwUVq19xQ2CtDUSspD86yWSLURfwLMBY/+gu33aI4Jcsl6yaYV///K4WGI
	321T6OixzTX4RRk9P4DV3hLYvhJ1Jvazaothjdmtmf9QzOXY=
X-Received: by 2002:a05:6a00:1d9d:b0:8e1:9359:d4b5 with SMTP id d2e1a72fcca58-8f21279d16emr950363b3a.32.1797500058979;
        Thu, 17 Dec 2026 01:34:18 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:34:18 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH v2 2/3] rust: scatterlist: add DMA ownership synchronization
Date: Thu, 17 Dec 2026 17:33:06 +0800
Message-ID: <20261217-batch4-work-v2-2-f1f3d101d82d@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
References: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Add unsafe wrappers for dma_sync_sgtable_for_cpu() and
dma_sync_sgtable_for_device(). A borrowed SGTable does not retain the
mapping device or direction, so callers must establish the mapping and
ownership requirements.

Use the DMA API through C helpers so that configuration handling and DMA
debugging remain in the common DMA implementation.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 rust/helpers/dma.c         | 14 ++++++++++++++
 rust/kernel/scatterlist.rs | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/rust/helpers/dma.c b/rust/helpers/dma.c
index ff8f24dae9df..a574fa6fd6a8 100644
--- a/rust/helpers/dma.c
+++ b/rust/helpers/dma.c
@@ -54,3 +54,17 @@ __rust_helper unsigned int rust_helper_dma_get_max_seg_size(struct device *dev)
 {
 	return dma_get_max_seg_size(dev);
 }
+
+__rust_helper void rust_helper_dma_sync_sgtable_for_cpu(struct device *dev,
+							struct sg_table *sgt,
+							enum dma_data_direction dir)
+{
+	dma_sync_sgtable_for_cpu(dev, sgt, dir);
+}
+
+__rust_helper void rust_helper_dma_sync_sgtable_for_device(struct device *dev,
+							   struct sg_table *sgt,
+							   enum dma_data_direction dir)
+{
+	dma_sync_sgtable_for_device(dev, sgt, dir);
+}
diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
index 3a5250f85000..f62c5b2cfa3c 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -152,6 +152,41 @@ fn as_raw(&self) -> *mut bindings::sg_table {
         self.inner.0.get()
     }
 
+    /// Synchronizes the DMA-mapped buffer for CPU access.
+    ///
+    /// Before the device accesses the buffer again, call [`Self::sync_for_device`].
+    ///
+    /// # Safety
+    ///
+    /// The table must have a live DMA mapping for `dev`, with the same direction `dir`.
+    /// `dir` must not be [`dma::DataDirection::None`].
+    /// The device must have finished accessing the buffer, and the caller must ensure that
+    /// neither the device nor other CPU users access it during the ownership transfer.
+    #[inline]
+    pub unsafe fn sync_for_cpu(&self, dev: &Device<Bound>, dir: dma::DataDirection) {
+        // SAFETY: The caller guarantees that the mapping, device, direction and access
+        // ownership satisfy the requirements of `dma_sync_sgtable_for_cpu()`.
+        unsafe { bindings::dma_sync_sgtable_for_cpu(dev.as_raw(), self.as_raw(), dir.into()) };
+    }
+
+    /// Synchronizes the DMA-mapped buffer for device access.
+    ///
+    /// Call this after CPU access and before the device accesses the buffer. Before accessing
+    /// the buffer from the CPU again, call [`Self::sync_for_cpu`] or unmap it.
+    ///
+    /// # Safety
+    ///
+    /// The table must have a live DMA mapping for `dev`, with the same direction `dir`.
+    /// `dir` must not be [`dma::DataDirection::None`].
+    /// All CPU accesses to the buffer must have finished, and the caller must ensure that
+    /// neither the device nor other CPU users access it during the ownership transfer.
+    #[inline]
+    pub unsafe fn sync_for_device(&self, dev: &Device<Bound>, dir: dma::DataDirection) {
+        // SAFETY: The caller guarantees that the mapping, device, direction and access
+        // ownership satisfy the requirements of `dma_sync_sgtable_for_device()`.
+        unsafe { bindings::dma_sync_sgtable_for_device(dev.as_raw(), self.as_raw(), dir.into()) };
+    }
+
     /// Returns an [`SGTableIter`] bound to the lifetime of `self`.
     pub fn iter(&self) -> SGTableIter<'_> {
         // SAFETY: `self.as_raw()` is a valid pointer to a `struct sg_table`.

-- 
2.43.0

