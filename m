Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500025;
	b=lYFZeQzvuSlAVp4QnbhUHbexpTYhXgMNvuW0jDkxdU0/aPshlVC88gca5GdciAC5Wvcf
	 E44ziaVj676h0KkEhmKe3jWDL6nWMbqQRODFFHpkD8PGsXmmoY47VtT73ge8YKGxoEQfm
	 SMSMIB/KcVKgbkJJoyXHSl5N9cpgE3oClJ0mlwkmmKqOwSCXgkgj4Gzjs67JaOA9H5Vmj
	 6tgrkaCFuKGzeEUjJ4N37lIOYV72SjfydFYu/bh7FV15pwZ8yerg+UalnrAIp1dUYe2I+
	 ftXrLGcIpQFvF5/wYh5sE6rOfLzais9OtXotQYWUVBgzd7miRV4PRHoPXPf7d4Pj37Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
	b=MxlHy3bVWFIuJACChSYwha8ATX/xZrioMZE5aqieaHgQWNQAdRPyKmD0G/7qqRZH+CRZ
	 /PZGA27YwmZJyM6Z8HgqvIztQ5GaIVx1QsDoxEnevKBsZzSGUxxolZPg1SNrrIDR1yIlA
	 bxedb5bNtYsZGF9F1p9SgcV2bdBZ1QEp0Jd6qFwyZQdyAfbsqVCEoSPgE1bqGNIceV5QV
	 0QcZvZA4iWNsOFwWP2xE39NxzKWa9ZPJPlIfdQMjjqkDhKbRyclMFbmRYpG6R2s2l3A59
	 8aWYQaj12qcLKhucccLWrad67mqW7umJ3qdZmInnsUbPOZsS51FopNxQ+xNJOjMb4sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvrhxXVU;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2586A606A682
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 09:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2586A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvrhxXVU
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so385172b3a.2
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500022; x=1798104822; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
        b=zvrhxXVUjT/1bjpltq7Ezk4jpoPhXUTrDYfLmz1v/knEiM0qStgWJnD4eYFdSh5YiR
         4HgsbogSLrOwi8/IZuWqscma0j1JLeolsFKiFyxxKWc30PeMaWdC0MippszKrpzySTJ9
         Ayr2BJIYrCnohtAXjPPxzedTHViPir6p+AN3oIONQb0L7IdzKSWOA7lKyvNNs7CoFRSZ
         msZX0My3MG71bfoN3ufNQyfL9HGPLfx8D2SySADKl+77Y30ylLrlETeH0pcjSOBwnApq
         fKTRSSMoeYO/H1hc30ojutltVluBaceBzIW329Def5/81NNmU4bokedTH9VLQkaI10y1
         AB7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500022; x=1798104822;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
        b=tJiCah0ikaPTOc3EcrML76MTysKALtzvRoBqBuaeSkbGWPx56BK4oJVBUepGJaivux
         H00xBdiWEfkgLjQIPw5SSP7pjLHNqc6JMDzCpNI5X2SLI6GLE7CRUVTHjPsjec0CHjEu
         rVMDW9c/5w0px9PegaoW6S4M+dXgoVTMc+E2Xjy82tQIWqHJedsI5Gxk6nfBeeLEpXf2
         XXX6b5InOeyTZ5voxS/e5bvLTBDORVW1PJAvD1N3gOOTw6DFrIUBKjWL3Qbi6wBxDCO3
         iQ4I3/5kIht86SA8Xj/hm9FSwo64TsBplSEl4789sjIcqxkKXSgOf39a7sr/tKKhCN0A
         OyHA==
X-Forwarded-Encrypted: i=1; AL+hErHW5+od1iyeuZ0ltB+1oSKAzcX7/sMWicO+mAwcfBka3dVS6w5dh/inP+D5tcPxmCmxeSWuplmAxb2QCg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHpjeAapX9esZqUKCCCb1UH3dtVUsCs0JoWFZSc1LfMaDlsZefP
	GfY+HjFNcudsHBP/FYmVyUD2Z6ws3ZX0i7B0WlA0dQ9Lg/cU8Sja9Ti/
X-Gm-Gg: AZFdTZc1nFWzJojzdOFsFiJKxVzEw7ibY+2k5D+ZZKKLgjtJSEaNYAQFXWuee1ch9qM
	7Hv4/xd/e0KKEHQbUxYUpA8CZe6BqPDJikTnXGQJsutb0fnyZS+zpKoXA0XuS99MXdcFTPDPNsu
	HA7oqRAG1meqyEqPzfyOAiHMS45rVTNwpy5Dnw9MgyX7hijWiEDaqQmvodrYLILOPfAzPexOtuk
	OnMNxdEUSTi5pUVlHA1752vRZm1dfiMLkXj2QDs4D6SK9meWcIv6tD2SHkPuBOx2aDDVCTtYMxV
	GLKT08WAByjR/VVZdxgSq2bQ3X6RcwWMs5au0lqJMI+WOvrUEwDGjJWbigznnfzw+13WK+ITV2S
	URNzkNnCNvvxtSAJ80pWRAPq0zncd0iDC8ixSvZdUlcT+txbRTOqSuKUXNRkfGD51/WmQg4YC33
	nuXis/oClQgp0Yf4UZVVC5qL8X0WRcnzrJjPxXJVrhNwklKR7KYRK1g6c+Ddq2y8vo2qSTbawoW
	EUK9u5svZRD+t/0n3qFs1ChjnJY7f8RQ9GqbXEuOfYSo4U6tqJz3tdkfmrzE9TakMQ5eZzpztdi
	fPmNr0Czz6I6UhRqgG5WkGyWjDh8TwMgDeY6JlP5JVQ6AfRl6IHKxQh8Lb9tldjG4F+e7UG7CbA
	07urutxkqGLXF8Ysel47n7zJ8Htgo2/c8qbyaVmx35ZtpejV3QRXga2sERzn7DnVEN/ZF
X-Received: by 2002:a05:6a00:2ea3:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8f20f861ad3mr1003882b3a.6.1797500022257;
        Thu, 17 Dec 2026 01:33:42 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:33:41 -0800 (PST)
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
Subject: [PATCH v2 0/3] drm/tyr: configure DMA segments and synchronize firmware buffers
Date: Thu, 17 Dec 2026 17:33:04 +0800
Message-ID: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261217-batch4-work-d702039ac7b1
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Configure the DMA segment limit, provide scatterlist synchronization
wrappers, and transfer firmware buffer ownership around CPU writes.
Kernel-owned firmware buffers use cacheable mappings so those writes
remain consistent with SWIOTLB bounce copies through the linear mapping.

The series applies to v7.4-rc5. Patch 3 uses the API added by patch 2.
Each intermediate commit was build-tested on x86_64 with COMPILE_TEST,
LLVM=1 and CLIPPY=1 for rust/helpers/helpers.o, rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. A source-derived host model preserves firmware
bytes across bounce synchronization and detects the former WC alias.
Compile checks accepted explicit unsafe calls and rejected calls from a
safe context. The exported patch emails pass git am --whitespace=error
on a clean base.

Changes in v2:
- Mark both scatterlist synchronization wrappers inline.
- Map kernel-owned firmware buffers cacheable so CPU initialization and
  SWIOTLB bounce copies use compatible mappings.
- Keep the DMA segment configuration unchanged.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com/

---
Shengqiang Zeng (3):
      drm/tyr: declare unlimited DMA max segment size
      rust: scatterlist: add DMA ownership synchronization
      drm/tyr: synchronize firmware sections for device after loading

 drivers/gpu/drm/tyr/driver.rs |  5 +++++
 drivers/gpu/drm/tyr/fw.rs     | 15 ++++++++++++++-
 drivers/gpu/drm/tyr/gem.rs    |  3 ++-
 rust/helpers/dma.c            | 14 ++++++++++++++
 rust/kernel/scatterlist.rs    | 35 +++++++++++++++++++++++++++++++++++
 5 files changed, 70 insertions(+), 2 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-d702039ac7b1

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

