Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045343;
	b=URHr5FsF+Gdc3uaw7Ch7Ek8T720onx6MuGXqK5eU7TM9UZO9+Q36n1D3zNKeV/kuVqdZ
	 2HZpis/3vDXx5sFoVawGGnbzYOkDMN3wbTGgeat+0Hozd1qXLcIPWOr8qU/69Td7IXjZe
	 BDve58PNfFAEmdE3c9jiqmeKHUjNyl3kEzs5z9XbUJ8whaAjXEKpXRBBdKb4+u166iuqy
	 skQnuyJo/kONRRktEGIMdiOY6V1SunToP3ZCXGV3rh7UQyo93e2S/SCETxfYfBIlDfpZ/
	 5ggfUCwU6ev5IWoAAhlfPj6mp4+BdlDFhp6e4xUuRVzM1ubXq7NHCWPryNWnd6Ax7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
	b=G0Fj+EfBeGZsz0ab+53ZvVMX+EAWSCNfE7koQJ20yQmHTF4lPoQxDsGfvkFC1tvDmL9q
	 tEm4RO6MTzcFU+FnsG8ccEstQRtWl9Mu9e0ho+673HxXStnTE4u6qkECk4x9YlKmAQj3w
	 XxtSfxQWLWawgOC/ZQeqLlsE5NsN1oO8neTOgCciUM234fNVS1NRuHJ69EQdXXQLOqG8Z
	 HB94ozVWRByakspaCpc+uhX5qBcEvu7+R7hxSUdAD5j4LYhhoIy4T9+N1mjfUN6HTocw2
	 UzGTUz/iZg7pYbU9ZYLj/dVMAZ9BApxBjPecDquKwqq/V8/WWR3d+qnUttRUvsk3aOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHSu4OpZ;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4302C606A337
	for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 17:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4302C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHSu4OpZ
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c649bfee7so149434385a.0
        for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 09:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045342; x=1798650142; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
        b=OHSu4OpZGt0gi/DB5h3QwNEpbcm9SU64S3Zl9tuMdJEiAUP/S4tNRoLj6bZLZj+3Gr
         MKjPQXZB17h2j8Wu1oH6HXxiBWlqrQ9vT86U02PmTxevprgKffa5+v8xr02Y8secNnwl
         3k0KfKvZdHRZBDtf7gmJd0HUdX+JfM9hEk9gFfQq/h6DUm82nAsct5bSyfZm6wAKnddq
         4pV+wbLWDdSuy+dEvcbHavTg7IlFrGRNjGzZl9r2cO5WwInwNrRVgFZvLYd1bNmRSDHO
         SMPMhFt0d6Tr/i+h32EbUQdAM4Jj8LcWOtGRj63cN8oPyKM3Hih1BCfcHm6RYVZC/rl5
         AlVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045342; x=1798650142;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
        b=MBK9Z2tUHhTWhA0KlAT+mYdiqupyM3i4sdHwaqpe9L2he3RLBrFRB/cCJWbk33gJn2
         M3ouSgqV0MJdrB4Cou6pXxQZrJbjVmD+XUK3ZU05MbZnFRpxKJFRAHdfGdcAQ1rvbHLE
         FttBeH9xI/v/uC8eglUOtuqNzPxYLbnG11M7RO00p5l7a2S/ofAV7v8BcsAi3osL3y/A
         kpf8hVlo3fwGtxxMtMK2a1RWZ4sIJlx3QOjgnZsGxeLpejIb12dAGDtOmeWXrGBD3FhR
         GuRIbVcTUObGd2X381S/PXPxJTdiArAxxof/9kxK2Z38J2SIQfgNi3iegvy9JRMaIz1W
         POJw==
X-Forwarded-Encrypted: i=1; AL+hErF4WLv4+ZBoj7w9HFh/425bdFRPC4In3Ngjz85aUaS5z5s1sCEwpMtlCUs8R/HFzEQ6cKPEqhI7FyU7Lw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFWg7FeyYQ0NuDAswJQnC3ggi91KnU0CAJLF+Oa7Qr46GS7ntMB
	kRM449oZYhFVYR4bggeD1KqC3mSQtKCamDHuD7J8BEINBUsPeuY6GAdg
X-Gm-Gg: AZFdTZex18YzDwkrrjP0Ds5OMQkTtfpjQ14UTna7zASuFeyCr8rZ/M+ZzQEIIzeAOGz
	p1eYosWEOm1K9eKRcs43yoopHlJRgbwYMTofajnlrA7Cds+lTWLpjqsgODK3m5y8U9DlXn4r9E1
	VTDZhcFlO81GIsPmXiKz5ru2tOdEalHz4/OUM634IpXGGt4PLWgaDiJqYEppf28izhp7mgqhTqn
	aOgT4XU+PWwN9Cy2f360rAjuNIob2uzJr68wW1bTYSfp1c+FwBdX5UCi+HjFV5YKL1LVCC6jT//
	s7+FD6u0swiznAvGcBf6M0vAtCg79h2R5AUFXXtlE0R3BU0J9NtDyFlUqq56dx+b63xsAv1XMvk
	uqNPthqZfJVZXWdJFXvjmCzm+crOsYElo1YsbEs4gK1sMYYMpynBkTeMA9ezuTxjc27XQZws3TS
	hcozdulbX5n/mmT/LJcPj5lR2zgvd8LTDbPtHzRVZlqWXOVnriTC7x/CmRzsrgojBpsPNBtCW6P
	U6oal5krCROXxQVxAl891IbyBT19kcTnW0HYCD329xNlZzs4KrNJINP8SfTghPag2kwIqByMq35
	dS9w2AnXe0fIUSTG5iMLFP5RfyRNCzHPWiIyOnE5F9xdQvd0rsQ64ocMe8RCPZYPNcmoCKg=
X-Received: by 2002:a05:620a:c44:b0:94b:735:c063 with SMTP id af79cd13be357-9562d278e95mr1065118285a.26.1798045342098;
        Wed, 23 Dec 2026 09:02:22 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm1133134585a.27.2026.12.23.09.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:02:21 -0800 (PST)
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
	georgeandrout13@gmail.com
Subject: [PATCH v3] rust: dma: remove DataDirection::None
Date: Wed, 23 Dec 2026 12:02:02 -0500
Message-ID: <20261223170202.3897519-1-georgeandrout13@gmail.com>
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

Fixes: c2437c43cfb1 ("rust: dma: implement DataDirection")
Cc: stable@vger.kernel.org
Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v3:
- Correct the Fixes tag.
- Link to v2: https://lore.kernel.org/r/20261222160254.2340035-1-georgeandrout13@gmail.com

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

