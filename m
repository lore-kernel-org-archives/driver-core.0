Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493924;
	b=JiRs93AZPjJ5xtjGzvSTyVCWYWAedvFYhUQ+w9gxR/AxA2Hs8TCkE1UCGpKqVIwnwkUc
	 BA9/fwzdvC4nzkQDg2R/Uqwb7qOSkwpnm8Y6tmxzB6BRsPOqsp6nZeOxIW0sohO0atSRW
	 0wzX8i1PuXMwYqEjsEuvaT94xt5qH5KhCNHtoOFBK86fValR3/PxuShBhT1oaW54qeeve
	 Ro2GUvbyAA+fdcZtmK9hsxcUIlcOkn/wI5SESIA7YrP8p5FS4lJHOVcidl0++zpH5Krs5
	 IrWqx0GLBimHEj363MU0d3V7ZzBnG7EvjY/OgKxsz6tRTVK+KiGrSA39LDC3faUZz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
	b=A+6IlAUhLOZmCGy3CT23phg+OABsokgXGEj+0sewNqvMYIrSQeIvWBxhgJIcLdUfL10A
	 9Y44RRp7aRdEFD54hq63Ou34841cwPQ7tGW3Ncg6uVlTZgd5ySVihmd9awMNZdCxifJE4
	 oNrsgBOrCaW3ZFTEtg9gfp5zL0cTi1te10p+bA8DpdaAhI9pB5uprCamzv6nryxPHURVh
	 y85O5ipl+qjbx+a5ey6z1DrH22ec75j4XEWOS8SR9F/t6XVMP5D+6FuGcT862YROon/Bw
	 lLVTV5QWt6uWW4yLJQGcB0M3pM+F1PTBJ6n8iCoAi5JcBO7H77MhJRRKKrMfbBR6BxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iq4m0bS1;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BF4606A329
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 07:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BF4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iq4m0bS1
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso345251b3a.0
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 23:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493924; x=1798098724; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
        b=Iq4m0bS14AButdFfhOVNcldIEDtTUjJ7tixNpGvIg9z4Yaytv9FAVGhUWLnmJZVuB+
         HCpzBLGqiMwD2Hmj3Js9Eb8B2wLsHJq1p3K1H+tlvOKIFFAtvG80KSPht741mInqaFlZ
         BmRJ8nEVosdrVaO/CFmBxYjJnChddneMZcZBTyoOtfvrioiEU8+9gSG6X8ZEICGx4TIo
         WyXumVIPhhJuGbQBkeowJroTjurjB8Kbmj4GsR/VspmOI472+ZQVX091t87VEw7hSJgI
         WJGCwRapSHio8lxivxuh1mx1oC+ZhtZ9JTJt3v/4jiHhGSEFrYtD11vLDCFSvcGHOsDD
         fgKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493924; x=1798098724;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQc2uJog29kxlaEmqxHHSxMtTdu0m5+eFYPmxE4booQ=;
        b=gDS+Fxg8qevB09rBOy26BsQZg8DaucvTwMxrZWVMkQthzPTgwtJIbU7YTkfpMNCFjf
         EgXKj+IVOddreiCM4CGQm8VPWH82ONyB+4CmaR2IZUXaP60Jgapwq9XTHwR3lyZvCUlX
         ANHh9hQrl2DCNFYSWCXhgdWsex0nA1pidew2wKFTnrz7Nmaqcr7CEZKPszk4vXSneoDN
         GyKHUJVco2SLLWSpF0YsY460KNpmi0L5h5PSZfWj4hJSA3nPml7T7hxPrwH5Bn18dDuR
         +/iunULGe0+/nIsJshdt4kfNSh+coghHwFWwCbwjtnOn/MEYY3BdEtepvDwJvz75IpRh
         9Euw==
X-Forwarded-Encrypted: i=1; AL+hErEs+lhDi3YDhBbB4Pv/kMCXMOBx0MYYHCY8kcdgaAv6zOua7UJstOI9opoaDAS3R27ovlkUucp9i+j0qw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG5a1cUYOGVcaA3N3AHre8MSnOXe+pILYIv0uzN4lh5/SAAGIkg
	uPmNsqHfzwyWOFJtf54FyO8xTj1tk8HPxfsd/3MDo4wZzJ2m5qTTR60T
X-Gm-Gg: AZFdTZd2LU0n/wcGEhQTgyk/f6xqcMH8srCMEjJUV9dOEKjKChmNni1wEGM6m+oqsYd
	+64GQMENAAdP7rV7O7b6+HbLEC6W6aBW8h2CjvMK+IB7fE77ln+CNjfkMQUhH1FkNg9MvB6vpGU
	tHy5PmnUTghwveFZ+XKCxqNn+wG/R7U4ge6zxiZUW0Epmj2y7bGs/wFhhpP7QhG4s7keipT9AtR
	C4PuUqJ3qcJfEkbx7XSF95R+H1/O21RT7d3dc1aPCUrt8hP0sk0xYd7vXShIPPiJLXZNI2ik6N4
	yqbfxIxn1fFRmmGUhjXL2EbWLC2XLqf1TTJOm1Lp2hIxysMWNYFUanD/NodKIct/3Cy1Q4Z/xR0
	wRAgmNVBd7BhdtxuENDqXzcRAm9jxKddvNxmmEx4iT51uK3Q4LDr1pAjY+D6AHetU14nDYgMnix
	hahPHr6/i58JdRLvwPtlv0RenTumguVrAh7eiwOM/XgOQyAAiSwR7cbCKEVFd2chKmMFcBLwx6m
	1Clcmc6+XfFteLeWUF1r36Jfs4XdMx/219gudSorbe5WXH0lXztut3VfsceSEXNF1UYluLYHXq4
	Ipafh90D5W9P2qg2Cwk/naKsxgSX7sKJV9H21WBXOTEYmYILRyOEZMXRGZyNMCuaAg0VdEDfZL3
	afUpQ3FFpMX32L9WOzYJ4JtFVzeztOTli3TMhn+uYU5MCnrg=
X-Received: by 2002:a05:6a00:2347:b0:8e2:b392:2e49 with SMTP id d2e1a72fcca58-8f210f2197dmr832685b3a.20.1797493923702;
        Wed, 16 Dec 2026 23:52:03 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:03 -0800 (PST)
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
Subject: [PATCH 1/3] drm/tyr: declare unlimited DMA max segment size
Date: Thu, 17 Dec 2026 15:51:27 +0800
Message-ID: <20261217-batch4-work-v1-1-03b589fbc5e2@gmail.com>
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

