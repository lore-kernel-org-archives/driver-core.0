Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493934;
	b=NToDFHpEKYnKyv9HatUe5OZdRiOjBI5t5xNyshVYcPlV0oMfvsxe0lRy9sx6x4zYsL9g
	 4zF4pv05E9pNsJhDLEyeHx619qg8UVsDSTDoJmQh/peONmvw2YtWnysvmunD/IWM0fYP+
	 NfHF1eCGkJRjEEWBfF6c7UYyeT0WKPYquBNexjG0kGbqBENA5+sIFS+9Gaw7QTdZr0jPt
	 7q3W4SKN0TrNK7V26vQJJAfM0pmvYn5qCyVSmyHLyU3tjZXQVU5UQz3hePQurF5q9TUAJ
	 mCgDUx1MqEbAGf2h4xrwL03IQZ3gta03rwy8li7e+q7yNIRQEpXQ5HEMRSpMp3ILbJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=Ke6PwZKPriGKTAc56qkNZdpzZ3OB2WZE0AhOlodI+d4=;
	b=BvJnUYI3crp5UqpBDmEmEkRs2LxGA5YnHOaSCS7msX14kpyaK3IgqzrTqN1yLLb6YGgM
	 4hAambfgt6N181PBLq3CT5aBjqXGq5kZCqq62+QrStUhYDnu+SpR18HVCD2F+I6CTmXk2
	 cyFWsPDDkKEgCOrqVH6UhvwPlVJ4C/iwhORXwesc4iwmdOG5gEv86XtQFBHXwpxQhmWI+
	 /OAg/zPZst/MRU4ZKD2ZKn4QWlzInFA38pv+v+bFubCdeUgVzEVA/TE39ZFFv8AW7MOTt
	 9x2ln0t1C7rBeotGzVSlO2Phr3ReAHVzYJU3PixTobFE40aD/x+y9wb2GnJSek+Mazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJVhAHer;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFFD606A329
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 07:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFFD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJVhAHer
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso324433b3a.2
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 23:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493934; x=1798098734; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ke6PwZKPriGKTAc56qkNZdpzZ3OB2WZE0AhOlodI+d4=;
        b=YJVhAHerGacHetG8EQTTZ30755GHaKP2eHmHPo7xVLaKd04TaE2hyXaWt0xLRNvS2C
         xPxrgrEM8pb7wPExF8el4QBA3fjtkEQqN8i5uaCo2cAtCYSTBra5IGHWWjiJaxQ+IJi2
         wqaZDyivUGeREjCW3pM+aCcPO9LqLkuJoDv8WZtwM3/roZX2lnCO9aIDFGOEu6AoEhS3
         FuGt9wuGZY9YbMU9WyUjH7GNhiKF75yD4agTFoduZKPARm0ylZUTv9L9KUr3CgXsHH2s
         TGdekDmK9MdyAgME4zmN+zsjwsfVR+V4VULt38Rglo62/ghrqI9M2IIAVwbeDJzkj2+U
         jukw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493934; x=1798098734;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ke6PwZKPriGKTAc56qkNZdpzZ3OB2WZE0AhOlodI+d4=;
        b=X9JisKaAZoJ7nEOYPAl4WAbQRa6e24vd9xQkW8uQA+Jt1ayhSfxmYKNv6XNwgu4ddT
         JX6bqSLdxmloP19DbvRbe3RRrBbMqi6zWjC/h3FIGAJmxYkxBNJ29zfmatqDsKCd0ST8
         /7JhtjOD1wJZdX3oO24Kia+WWTNGvXZGmVAWbxF6/1s8fspk5/q6tmVSUDxviPpK3CDd
         VQPO2LHkydbq77w807yAqZjQvU4WVgbGhE4QhlflKXKC/k60Dau7z5ntG3qPQKNzSn2m
         2Wq3Ii8HPyTIFLRk6qUz12SuuN9Cx1qQYzpKz+MP5AW9rQcLqQpiL+jdKucp+YLcZHdk
         TmIA==
X-Forwarded-Encrypted: i=1; AL+hErH47fjamOW8OlNBZAcO7RCZZKY3a4VW+gP9UeFvyEsJq6Rh2O50m2IeHUzjpjHSy+PytAxS9OUpzUiOqg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFLqvWHt5Lew65jPh0EbJk+1iCb221y+w1K+5a2Z7oLxRcTP8G4
	ivQZ6Q5DYmCYrDpdNCIQVyp1K+t4X5XYvPP2FZ4YPoq6CviFFa+t+Sm9
X-Gm-Gg: AZFdTZeTZz5WF6R6dNLtOdaAhDOD8UUcfm8TFPa01tz6WiJgSOuLsoJm51K2GRAEYy6
	9rnWZy8ig41NL/UkwFwMxsjX8+n/F9WKgHUhlDT6xJ9z3AF7IolZYradK+m6NIsOl4RMZlzOgno
	Rt766jMy+6vSG+ggTrgb1BNB5bzljX/ArCVpb7h164L5xTBnLB1EVU+P7fNFDDUqmYND/o2nC34
	tF0FLt3k1n8+0KRD/cmqkOn9HK9WhvJK0UOZDgCHkz9Y4emwebcYMA0XRbDbkBeospHB0BmOMNB
	6U0c0itpL3vvqX6lyE942hKHjtf4pG3D3h7A+NSoZ4hyJaF48696lEUczlvBMtgrEx9cc63C/UX
	w4D4SfHpyQpBWVM/sBicsnFYpgw1dHOKmmWNABygh9yJtXmiIBHscrHm+XW4sEVk+wmpzMd7bft
	H02W3O7xNsPLlBypSysMKUJHbvN1JTEq1A0M1Ate4tWsYn4hcDRT5WwWduWnFHAapu4z4j5NGyL
	C4hbNG1+bcCiyB2UKHVq9GP92aBv2qqH4Jy9DzAipcSUzdhVQOr043ktFe9so4oAz4IrjOuOV4g
	RrnwOVQWUG7aT8umMQzMUyNs2TSi2HFUf7WBBdfvAVFsYSWDaJ6CsjzmXK/+7NHPUjk1HnMmg4Q
	lV6bPxedBN+Ipd/1HMWKzBaptiZwOVBrQmkI5XTLOkB9+Fy8=
X-Received: by 2002:a05:6a00:2342:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f2120c5c31mr817017b3a.35.1797493933524;
        Wed, 16 Dec 2026 23:52:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:13 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	David Airlie <airlied@gmail.com>,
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
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev
Subject: [PATCH 2/3] rust: scatterlist: add DMA ownership synchronization
Date: Thu, 17 Dec 2026 15:51:28 +0800
Message-ID: <20261217-batch4-work-v1-2-03b589fbc5e2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
References: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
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
 rust/kernel/scatterlist.rs | 33 +++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)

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
index 3a5250f85000..a95ebc75640c 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -152,6 +152,39 @@ fn as_raw(&self) -> *mut bindings::sg_table {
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

