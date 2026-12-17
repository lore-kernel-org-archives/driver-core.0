Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500034;
	b=sReD7pLisQGf1yZ8Gey6ZdOiaSJ2U0ikrVB2J7RGvKefUNWyfc3NkigQ/9hOqCXY9uEY
	 0IljS0H6pgp1KDb/qYCbtIgfaCvHI6zR2qnl5fBB1gBk1pLMf+TTe0nE8ZmZNvv6WO/60
	 nQLLYJCjLIiF7lf2E6gKJKyx3m4OPRq9pwQq9wHMOW+YyHp8H3wTz2V3wxUKK6qgyLcp4
	 svH8+1JgYiXNNMMNYBW3LWfZOx585DMIMWihqweBtUxKoQDzDNpoScYsvl8VIbfsQOxoI
	 eoj+53YECL2WvvM5/kHsz4H2mN+T84qSEBGn1HzD9J/JCq57js8/5XDazn2KvvDk1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
	b=I03c57m88iZsKZMCyZ6pYpQu/2qR09Hl48y4sy7kFJustyiEt69m/AmmMp7apRqh3UgJ
	 Pf902Uq+NiraIx6ix5UYhxBreJGA3BNK1JQVVK/r5RZdFq8RamppbYeMBp/W46mO9b8Az
	 zueG0x7GMpR+fE5YMxXtKGKG1zT5H2REA5FoYe254XcuV/+CsdD7+7mXXfgruT/rEKrlL
	 jpPXJEIu/BXl1wUnyC7rRg89iwrefY0tIgBPe3a6KVE9hoKiln5RiJW5NqzjGF+eCO9HC
	 aPHUCJl7BiSjXAfWZMvLZrjrgFnDvDJn1ahrpLaKwVCeVYM+fxI4uiLvCLQlJbChI/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArFVR2Ff;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF01606A31D
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 09:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArFVR2Ff
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so399771b3a.3
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500033; x=1798104833; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
        b=ArFVR2FfK7jNUXWVGSGH6YTEMks2d+JxMudlUmp7TxViUlk56KGAdZGnYqGoUFMGux
         naPZy7NdbUXcqrMxr14M6GzQ6u0az9pPgiWX7iR+2Blj1G4lLr/Md3qvpx9YcKG5T1jW
         hlr7XsEju9WSByi07B2CS69uvN8PZ+Q/ipfkUeAEG2RzeoBQr2EkIgtG5L7qHaDkQFc5
         EU6e+3/KGqQaNdUEABby7tOpXNuVQrbA+WfqpZYynMq6aPrzNRtN9QKWaVOVgtbOvAJK
         kZEFTyvoKc7mlDNN6Fw8f+aaaCqrYsg9TnwH9Z7Fq0P9qezKSRgeCtErdvKJGGg37HEq
         tC7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500033; x=1798104833;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
        b=P8QFzPoHaZco+oZnH/J0EMjgh+SszES/Lvgilf4kumwDJQzc6bqAcx0mAqjRHzw0Ge
         6bzzQuOJr2irgmN7JOpKh/6318JvOoDQvp+QYWuTrz1jB0k40YTmoRt3VqvuURJr91Po
         7eshssVJJvVfCfATaYuuWwKE0V2P/SMWpORD9d78V8RchldDJBR8avhO9HkLUDr3yop1
         hIU6JBDzf+nkzQxmhNHcimFnrTSB54ZSU1ed7+Al6bobUScB+Ev9FvM8gqJDoOIK/Asn
         JgbIO3ky1fhy7RjA4swmw2JY8WdAs39ckIjuIPY75j06sFqTfQNBsoLbY5d1QVas6CiQ
         /6PQ==
X-Forwarded-Encrypted: i=1; AL+hErEQgHN31NkD1PqqRFYfgS1zRGts690mR9Vh0ssWWHI5VJBqjkenY9MJPmufrZCI+ecTpM883QIcTUrXqA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEzKGkx6m09AAEJYdvWiqSAayvmM+S3O2ZwBzWfWsEIRBzrJk/i
	/k+7hW5xzDqoVSouKP76nclqfkGZ7WFexskcy+2Xa1vVvTOoSchscxlm
X-Gm-Gg: AZFdTZdRBC0gdO0bavuL18Vcp/nxQElRTAsPeA14KaEcG4VG0QunWGvAKHW5aW/rW5N
	0UYmSg+pJMyxmZ0HlHIOryza7wmqZFcGnUFo2q2FYuyywznQiq1WKvHGuqHUg233T+X6on8Xrif
	BUSOhGKp39UaksSJSS37Cax1SBwODphCTR0EKwuXhGtmN2/fTftweX1Pj6R0j99hS4sEO2s+LA6
	t1uK9SzH0gFfagVcoA4vF7+I3MvAFdZgcz6wH36gpUH0waL7klqJmA+GlJPMtwTdbVDlSthBmyN
	6ul41pSwhq8u2y4V8i+cQjOugPT0hWiIhjuwlTo4z0Il6H6dTj78sqBiVYi1QqwrunySJMOvQUY
	xFes9sIPtzlZVBpQO7Ov/CF8ZImlwHmk4ggkmdCkP5ww9NMo8Xf6rOwrIlgWgxUfNcaEFac9OWT
	E5B5fKMcnV4Is9Hs5ZrieW9CRBcPfZsKC2xX2ChxfSwmG2bosBCQY+ys5OGYESF4EGy0NWYdS+k
	v0al3Q4KW/WELWXMzTeor5aFeA8GsqwjVfGlTzR42yG+5ncqhCxbOR+3L+hwjIBvm0f8QQ8B4O1
	qxMBbCKyoblOIdiVSnoXEL1b1Ia70SkD0XYaujbpIz4xXr/twoCDCg3ZlJh7B95lDNN+TTPEsWE
	GYyVCLV+vBcNm2d8qFFwvCya3FNEx3s/seFPWQiNvw3OdLFc=
X-Received: by 2002:a05:6a00:94e7:b0:8e2:7fbd:c11d with SMTP id d2e1a72fcca58-8f211bdd9b4mr1005702b3a.25.1797500032912;
        Thu, 17 Dec 2026 01:33:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:33:52 -0800 (PST)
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
Subject: [PATCH v2 1/3] drm/tyr: declare unlimited DMA max segment size
Date: Thu, 17 Dec 2026 17:33:05 +0800
Message-ID: <20261217-batch4-work-v2-1-f1f3d101d82d@gmail.com>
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

Tyr maps shmem scatter-gather tables into GPU virtual address spaces and
has no hardware restriction on the size of a DMA segment. Set the maximum
segment size to u32::MAX during probe, before any DMA allocation or
mapping, as Panthor does.

This avoids imposing the default 64 KiB segment limit on the driver's
scatter-gather tables and permits contiguous pages to be represented by
larger segments.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/driver.rs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index c2b99d67369f..65bcd3aa296f 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -143,6 +143,11 @@ fn probe<'bound>(
             let pa_bits = MMU_FEATURES::from_raw(gpu_info.mmu_features)
                 .pa_bits()
                 .get();
+
+            // SAFETY: No concurrent DMA allocations or mappings can be made because
+            // the device is still being probed and is not used by other threads yet.
+            unsafe { pdev.dma_set_max_seg_size(u32::MAX) };
+
             // SAFETY: No concurrent DMA allocations or mappings can be made because
             // the device is still being probed and therefore isn't being used by
             // other threads of execution.

-- 
2.43.0

