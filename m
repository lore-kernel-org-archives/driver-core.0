Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955426;
	b=YcRzCqmHJ417wNaICv+mHyZLkPB5o09tNgaJ1ZXCVKX7wkJqetPI5AkB95A34tcgzUvd
	 Ep/e38wLzgl+7G6QeWDhuN7ymwtEUqhQ2CozYwt2+HQf2g04Xz+FQuCowHC+6zETdiOqc
	 lOvCfCXF+6ZJ5I1apbWM/Qc6w1N4WuNY9t/kkPKL7ldwmxaWwx6mm0tTqkMVhN9Fie/uj
	 BT0HH0tIg3Ed6WVT+gccOVJXrnJZ0WfDMi4shXDvYqf6zMfchmzOFq02qt5E7Je0rw8te
	 WtIW+XSiwRvSzW4p+pIw9tQC9k/EXiTaHIpY6d7naiOPJ/XWAJt+GnQW/SLILkWk2vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
	b=VDiF89nyur8AydAfQv+6Kh3WnXe90HGzNuAORB8+fzdw/IBl9NkNhqpDBD/cVeBp0Fvi
	 MC7yBYUzdNpDqYu5mUtlf/H9j0ptgamCIbBQJpNMzdbbEpDZ3OImjxVfrYAdGN+Pl7YN9
	 HI3NxisZ0lHjgdf0HENUtrOQyjLoeqUFfu923blnE5LLY3eo7w5hH8eTneahLSOSYaYlv
	 ujcS+8FFKiiO3f4DhLzpHeLv/dw35lxGNdLce0DgJqY+FCZbu65FWHXtXi/mju5Gwlz0G
	 Glvz4K6NYddLnnl0vP2Xw0zHoR9IFEZBwaP0TCeaYFk3EB+53aBdyRqtlLN8l4sKo4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnO35hrx;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B987606A31A
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 16:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B987606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnO35hrx
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56077e73778so8385481cf.2
        for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 08:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955425; x=1798560225; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
        b=fnO35hrx1WFfJ80atbQmsRB7T2RMkdIAVILVddDOMm3993alyZMb3A4bkq7+ITXYue
         1EQktddqlPx3bGlHHhWhst0YcvWzlE9H6fKwTH4N8ycn3brKnc+70XTMVj3mq2c+8YNV
         CJpRtzTXFFb7fmHPbF/86WPzz1ydANfGAJx2L1cZLWCTdFQGF1zY1aXSqeC6vwZmowlC
         eeSgu4oT77rkaI5jkhWtx50Gx+6oJG5KEiGdlXwNWNuZm8/NjyNLaKelMBeaS4+FIwqZ
         9KzeQ7FPfenpvfNMZupWPfHQgXesN9unI1amZdhdAkLiPZVU7+2xggCOWuxlDpf5X0zt
         9k+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955425; x=1798560225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
        b=qOJxZgMpeyjewS1oMd/bOkuFiFE1SBzgvLyoU4fqgx2zjPeZrdEQvFevQz47w/J/K+
         VoV6IB/y5ieTyF2L1SQ3bpSsJP3P5IuTZf11DCqHDXSzi5rUhohPTqbIBH8FKUXQsbks
         IB3n4Tq5NEFlmd+fv1bDS0IFhqE+PzhJq7rFCc8kEDLDNtPROTbMc1ctGPhrIhTGPiBO
         Bqv4N3Xyx5e4Y10D8pKZE84n6ZH54VsFoncJMxPh9zCGVHqhQqyk9NWwRSVMPsQ/oU34
         L4gNDPNeVYgF7oUpiCOiuuAfQdjV1+D08LQ15rTjpUXR58xVBtVdGQnBpfYL8O+fdocu
         i8Ew==
X-Forwarded-Encrypted: i=1; AL+hErH8AggjwSJDX6LoLjKHN8wkTHXNX8NydjKcBvYoISOAQwSfzrFVGywF6WdXKrBHuNvl5Z8LWF/GJspIFA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+Emh9sa4Wyh3BluiVx7gw7uzNrC/tugtGMMJyMZbM7UtKkOZd
	rnE7tcycrcq0wzhNMsBUBxSW0HrkQpnMuy4zDoUpNKwEitcqbK5C5cwI
X-Gm-Gg: AZFdTZdMJXsQkq45+1YTo4TZCnWH1kV8yV8NxgMEvNygsrMKeWpyty0ZTwEFxcTFcAM
	EC3XUicrvU8pVVJGtjeJVYI1Xs1y74HAOr26VXmhFi0Xyh5bGA3HJvzDidCsnlPcm/z0HKwp1SL
	RdlS7cG0/cLMhaBpOf2QdgQCCh5IJV0a5kxobqPoj+4elRS5wP2WQ7Zh+m3TKBFyo6nE05lG4Yv
	RUK5b1AzOKAhN/lcJfDOXtjgg+kxqQMvpGYe6HDWINBRCDjKZZ2DJXkbY0AuFxy8nT0OdGifu8l
	6W4Bq7zMD9ynYXIEeuLFOWWrc/KSkQ4sBKLyuc7xAEjYaIttLNvsouKRHqU1+L278NLg/vEoBNW
	22KSnqxuBKwejYXehSG/y029qUj2g8ZhmuG7+ghs7dEz9KT4TKUoziyGJKiMsfL3MU0TQYFg9T3
	7KlabJvY4Buzc1wbgcv3y/LpnkzJ7BFaLIlrjiwtfOYlPuD5r10GVdZ99ZJujre/+gImnEFWMbb
	JiTnUL8H3NvJy2P29wmPaKEd4ddsyim2AHbfZODfnPypGcFx6Xb+YhfiddkQx74nWcw6enmiMVp
	indpk5kr+unghsS3wlJgxrsRLFuw0gSMDzjjH2m1eF6oCraHIV9+zr0GlaTZa4xpxjzIosU=
X-Received: by 2002:a05:622a:560d:b0:560:39fe:bbf9 with SMTP id d75a77b69052e-5608f3c0780mr38375501cf.7.1797955424934;
        Tue, 22 Dec 2026 08:03:44 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm63094291cf.10.2026.12.22.08.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:03:44 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org
Cc: rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org,
	abdiel.janulgue@gmail.com,
	daniel.almeida@collabora.com,
	robin.murphy@arm.com,
	a.hindborg@kernel.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH v2] rust: dma: remove DataDirection::None
Date: Tue, 22 Dec 2026 11:02:54 -0500
Message-ID: <20261222160254.2340035-1-georgeandrout13@gmail.com>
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

DMA_NONE is intended for debugging purposes and is not a valid
direction for DMA mapping or synchronization operations. Passing it
to these operations triggers a BUG_ON().

Remove DataDirection::None to prevent this at compile time. Users
requiring a placeholder can use Option<DataDirection> instead.

Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
Cc: stable@vger.kernel.org
Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v2:
- Remove DataDirection::None instead of rejecting it at runtime,
  following feedback from Alexandre Courbot.
- Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
---
 rust/kernel/dma.rs | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3427bc..19d05f667758 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -322,12 +322,6 @@ pub enum DataDirection {
     /// The device will write data into the buffer for the CPU to read.
     /// The cache for the corresponding memory region is invalidated before CPU access.
     FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
-
-    /// The DMA mapping is not for data transfer.
-    ///
-    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
-    /// will not perform any cache coherency operations.
-    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
 }
 
 impl DataDirection {
@@ -361,7 +355,6 @@ fn from(direction: DataDirection) -> Self {
             DataDirection::Bidirectional => Self::DMA_BIDIRECTIONAL,
             DataDirection::ToDevice => Self::DMA_TO_DEVICE,
             DataDirection::FromDevice => Self::DMA_FROM_DEVICE,
-            DataDirection::None => Self::DMA_NONE,
         }
     }
 }
-- 
2.47.3

