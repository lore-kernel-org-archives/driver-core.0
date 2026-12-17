Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500080;
	b=O+7zZp+FDQK5zBCCZqxk8Th8vg+eLncrQtqiYqBIoBaef1c/eguZMle0iJN+P6vLSevv
	 AABUKVylNYCdp7ql9B9eosnOkaRx3Os/vGISWnCdcojrEHOhI5HWvxeLElrGk31BvHeL3
	 7ZGqgCus3EdBRm1SQWCQBoov7Zs2ecU4gqMwwhG704V7bbA3KbYJmFxEcMDpGIhmy9gIV
	 4y2Zgek7dZJlVvq5OAqASsGNcHZOaXTIKGGOz5ck2z0UEh6uE1G2T/rUlEhJxlq7bwAej
	 fZhpzS6KAM+q5E3VbUML7gy5VzDALc7x2LqmrYLmUKzYf+vDipUdstuOXKxywyeovwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=APujz2JEwJ88XE0kAb4QGTV1/jfW49D6Elne7E0XGX4=;
	b=4eyAGj2DcSZ+wnpSousJUHFj70vk1HqdYusXhxPlsLPTYVtupJCisNSnwP+ePRiPOPF+
	 +hVYlURubh8piQDWV3Wlq/Giy6wi1ANajUDdx935K2KUf70uyn0+SWB8vExGGGm7RdBiA
	 nKUelNV509Dj51dB4CXAzRuyvYeNA+0KhQBBWMWsSd60qcGCR+4C8RXK8MV4wD5OI+q/4
	 e5G+1akfTiYqj+IbzvToUksoVKYCp1rg/hKnaXDg3BzcGTkC0Q23skF7ZaaKzFf+Te94A
	 cFKgpAUjIZkEo1vMPNmhE1jRVjXTAbGRImL4hLrNGu2ZWmnLV8E3TNmHC/hQeZw4WKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2p3GrSa;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E6A606A337
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 09:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E6A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2p3GrSa
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so277751a12.1
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500079; x=1798104879; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=APujz2JEwJ88XE0kAb4QGTV1/jfW49D6Elne7E0XGX4=;
        b=n2p3GrSaq9ksatl1Fwu6BxLwKP+JthwRenDVNt+ZSYwBO7KKtS1Hpy7p7t5nwB/gVy
         zKzUgsyGIGZrvEfyZKsOSYpSBhUSz2jGp5TzE1MvtY+BqC9H1hSBpXkjKjRX+ah6cBz9
         iW9lO7w08oJQzoEzijhGdsVE2lfk0MYIPXF5NITBAAaKgvbt/qdIyYpxfkNxMAv67piB
         j9ox/mhpyRSEguOiDKw2SScjGfVoGCKflaHCNWrOxgZjF37j0t8YZDTuTlk36CzxB5CA
         C931TyrNNoDcqIGSn675E2pkSSMTf7ezjmOEEVvdUCyYq7+dX00MeAB/i1nXG8U0HCJ5
         BfCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500079; x=1798104879;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APujz2JEwJ88XE0kAb4QGTV1/jfW49D6Elne7E0XGX4=;
        b=DURVyuSf/TW+wrTZ0lAb1zScLjRIwDBtx5zie2s9GRPCNsdneMlnvucTjsn9Sb1ykm
         ourmrfyT8vKhzCSttzH1F8gEFAN3b0vLVtiP7nqqcLPQm9YYo3H9rdBjPkCtGifY/w/p
         IFAnDdn4mMPXihtbqvCyASbtwIhnjbDh4AMyP5EJ3AwgntS/Il7Mt0ycaJJcYMNXN0Kd
         lHNdhRg1YpBe061u9suP16HGbqL+yeK9L1ecNXDQdxPSPF8feY6ML72HbkSE7lEQPSOq
         LWZmMOImLEYbx8xr/kH6G/ZTbIW6gRR4xJKZrrLuYNq5YLfUyobIGhSXfd5CJi8dK1FL
         RfmQ==
X-Forwarded-Encrypted: i=1; AL+hErFsI3MedMiRucJVkZ7eGiPttKrQXoa+G0ijkCwALA4gmdoDRPcfiDcXPyXcRntJ/SCZcKDy1i8Wk/kpWA==@lists.linux.dev
X-Gm-Message-State: AB4q+uExhv12tkTaQ89DuFknz745t0VwIDEYxoTdrbuPX07KUZQ7PKVg
	HHgy3FtY0ht/Y8ohQykV5CwsopTHuSF9SK9glMGoCoqurY+kqZ4TibSu
X-Gm-Gg: AZFdTZdxnWNkHnZTuMC6xj9O1PhgvXxrnTD7qZPqSnt6MStnvsXSo9MXOE1yjnCVuub
	wm4BDgY4YlToSOA8P++s9oNFuFG+7+P+xgBT1+vhBCDhPEFVKiqjDzYHgbMHjAip1CQiUQ5BkGM
	86xXmcBjOMfHg6Epwu5oJ8aDfIWkIAUI6BhaifLagInH1FOrQehsHAo9Ir9cKp47Q1R44UDougz
	uE1nIqwBLEEHHsIyZwwTLkQQ5C9iWycZytPcw4llhpdrWGcwRLMEVOjvInK4FfZ6CcSjMPqH65C
	T7ysxu5V4CKI9iXxNm3IUlxcPml4REr23qogbTrUWCa3SFYTdMGtwZo+GUH2H2DxyqBJyjWolJY
	E//AxmsYhCKd/zBBdZ8H7MmmQptcYMJwenxzvose8Fnju3sTEJqpj8qm8glXtjPE/yuE9EIV0JI
	6R9XAFoU8h6LlrkvdE1CknI+k3S8xABnCWbCvpbx75ZAdTpacBl/oZPqn10Vw2VmG7z9i7vR2sB
	p7PUlHyLY6UH6LnM6ONSY4pu2rgCAe8kIVfvSekWn9YmmK68vS+MtQ9KQFu0sHgKpzLtarzE5jl
	a4tpOhHpXBmX0+MDDcGrcDTVo91eNwtcrM3krlHvmILTgC+pKzNAozcSA9BLvLWDqbCE3ZFAn/r
	79EzKf9T460eAKBt7rErHhy1EyOJWLc7ntef88tyOvhD5hWg=
X-Received: by 2002:a05:6a20:4310:b0:425:87e4:3a8d with SMTP id adf61e73a8af0-429e7fb2ef3mr1427691637.31.1797500079106;
        Thu, 17 Dec 2026 01:34:39 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:34:38 -0800 (PST)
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
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/tyr: synchronize firmware sections for device after loading
Date: Thu, 17 Dec 2026 17:33:07 +0800
Message-ID: <20261217-batch4-work-v2-3-f1f3d101d82d@gmail.com>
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

Firmware BOs are DMA-mapped when they are inserted into the MCU VM, before
the section bytes are written through the CPU mapping. Return ownership
to the CPU before those writes and synchronize the completed section for
the device before the MCU can fetch it.

Use the same DMA_BIDIRECTIONAL direction as the shmem mapping, and obtain
the scatterlist through sg_table() to validate the mapping device. The
firmware BO is private and the MCU has not been started during this
ownership transfer.

Use a cacheable mapping for kernel-owned firmware BOs. SWIOTLB copies
through the cacheable linear mapping, so a write-combined vmap alias
would not remain coherent with bounce-buffer synchronization.

Fixes: 44e7e7f7cffb ("drm/tyr: add Microcontroller Unit (MCU) booting")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires the DMA ownership synchronization API in patch 2.

 drivers/gpu/drm/tyr/fw.rs  | 15 ++++++++++++++-
 drivers/gpu/drm/tyr/gem.rs |  3 ++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index aea151ff1f93..3c9ae8010fa9 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -19,6 +19,7 @@
         Bound,
         Device, //
     },
+    dma::DataDirection,
     drm::{
         gem::BaseObject, //
     },
@@ -166,7 +167,7 @@ fn drop(&mut self) {
 }
 
 impl<'drm> Firmware<'drm> {
-    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
+    fn init_section_mem(dev: &Device<Bound>, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
         if data.is_empty() {
             return Ok(());
         }
@@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) ->
             return Err(EINVAL);
         }
 
+        let sgt = mem.bo().sg_table(dev)?;
+
+        // SAFETY: This is a newly allocated, cacheable native shmem BO. `sg_table()` checks that
+        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping live. The MCU has
+        // not been started, and no other CPU user has access to this firmware BO.
+        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) };
+
         for (i, &byte) in data.iter().enumerate() {
             vmap.try_write8(byte, i)?;
         }
 
+        // SAFETY: The mapping, device and direction are unchanged. All CPU writes
+        // above have finished, and the MCU is only started after all sections have
+        // been loaded. The CPU does not access this BO again before it is unmapped.
+        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional) };
+
         Ok(())
     }
 
diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index 3bf3787f5c3f..b0ffdb7e914e 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -118,7 +118,8 @@ pub(crate) fn new(
             ddev,
             bo_size,
             shmem::ObjectConfig {
-                map_wc: true,
+                // Match the cacheable linear mapping used by SWIOTLB bounce copies.
+                map_wc: false,
                 parent_resv_obj: None,
             },
             BoCreateArgs { flags: 0 },

-- 
2.43.0

