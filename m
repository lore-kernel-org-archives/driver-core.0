Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493917;
	b=E9Shiz911UaGMcJ10YbvkO00eerBvSwYe5UnSn5r96dw6E3HJs+mVEkDFHC8HJjhMa5M
	 yiKpEAOH9Torl1xIgZ+VF0e8nFf31dw5yY3K40qngsxEjHvcg4BcQcvDBn1O4czyZAgTY
	 v5rJGPOptD60McdD5lW/NLffl7hmbJw4dHPEjB1BkvR1tTefcX/aN18jx1mFeU21O89wJ
	 M9SOAH0CFht504fuSux+bbX4KGNb5YVyO1vPTxVnUQDPuHu9pFtpmqzY/atx0oBriKumb
	 zXGHQmTzLewUOMuh8RqIdu2Q7T3ZOuU+Sef4MrDvJfubKB3mm7ZqPveMGOiajwvrTSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
	b=1EHjrHSPdvM7KkrwS/z70plWxQROJeeWQVXx1QFqlk+6oOiPrTRrxMtyq/ZoTXH9PGdG
	 YkcJCA7j45PIp6e7SrIfCoa1Uic2X0BXtreIUBH0emDbniEw1kCzlRdpufCeXYSAISJFA
	 SAqchRmbKOWXZGz2vn94ZhJtUExkCWKSaq3pE2d63H3sFfhR0W5l1zoOqY5Yte8Sptu4/
	 TdgT+2Fb1FufibDwLe5+d8KVEyC2T64lxiBVCWi/6p8eLFsid3QIE0zuGz3ILVIp+KD7X
	 ZWxv5NnqIAGL7N0a2zTALpLSAwls8SaQZAkaMol1OCGHm1pMBsMiqH4j807SdntlMgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQEIA+wX;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C3C606A329
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 07:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C3C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQEIA+wX
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so302296b3a.3
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 23:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493915; x=1798098715; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
        b=JQEIA+wXE51Ock9SkgT6eODiymysXXhWCTdGTMMz9+wJJvyHQX8s9hGDlIO1+4uibl
         FXWN4UN33o8plGizM1ZRXTWvQFohATluTt/iXC+yRBJz2+JmnztX3ZVhUbBtbHWQN15z
         1NlI9AO1ZsVy2+N+PL+sgMFNc+RXHgxryUNiyTgN25SeAq8iQU1hvPWUgl8rXSSLFf7n
         sRdErYisgq7nrhCa5GcWs8PJqUVovgvuU7lyjsKHglC42TA/4H5bIq8e6fHiKSFULWJw
         7qwsEeETFkDMZ0JckMMvFOB0I6x2vUI3aJCtpq3Ef2QS9XdTbDHgUaeJIUUxjwAZAAyd
         3tbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493915; x=1798098715;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LptYUz+sFGJbI/Q/a8OZMVANF5LeExla0F178c7Wv8A=;
        b=IS6lAPq//KeDME2MayJfoDY5xnuzG3aR8neIByQziwX4tDUGJqC0LKhPx+wcOZybDS
         BMT2SjRStWweX2lEX46Bc+m4DGSvZvorxD/rLU4l2EeJcI91n7n2AgHG2/dOWI7qsC/I
         hoNqQrNFYLLvgUTI+BVd0BdO53Cg1jF81Gf1lCGREPMRwXV1LQc7uEzqVVyeInNLgen8
         dXzqtWNJ9F0W/jr+DdGfFqYS0rnFrADY9XzK1zprNAMjgSDhy5uniGvv+8tbi0gGiyTf
         56GaAOMnkoq+o7jFHD7RbBzaSh0iCZ3xsCCg3/i6TmfVxaByiYEhzE91LbbSPC+IkyT0
         EcFA==
X-Forwarded-Encrypted: i=1; AL+hErGLb9zUiHUW00Ycp/TfxFdanGPfGOVdtJdhe0sFby97pMw7aY8OhP6FzuN4MkCOy9BLCwutrBXaIp1TPA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEu2RoPKtE3tSz0iYRRQq1ZKuR8JMGzdCu7HM78ax+EFIYw7mgw
	xSQwS9AK+SiLEN5nfmzzpHAw4JUmBq0VkiN6yO3FW8gMA8X4Rw9iCg7Z
X-Gm-Gg: AZFdTZdNAtRuQzcHi65zOznPRMLQDLWR0Jnl31eff5eAj541h5sRSo9rHKPmDp1IZ+f
	f1aGglBjBNbTXhz5yvgmjxKG44CJrJhgUmUq8RtMr8pMalfwi9yfr/3nfcBgZtVi+iGAWj9+etg
	1RA3SjZMJDRxY0TAesJT9NQPIvCJlIMU/M3yKXbqxtPeB3wsOhELJKozwXx0j47WTdUl5Gd+QVv
	/HjbsZ1a9jWjWEahhQSjGZ0J28T3vC8ulUXg/SpNQXvZDrKQCY2Fie9viKTCe2E9EjJD36+YH6E
	+Jh+A+8nrF4M9wtRdcW3gKhrfLgafoPvB2j2PFJerc5pUrEjTWavgUC3brvJO0vCf+zofW9UFgF
	oYxHVfwe3diBhUDiTQbMKfDiNG70/39jp20ubdJg+K68vPgxJqwNp7m438jPJrHpfLF4y9s/nHj
	HtkfQ0QTVbLX2gCnV8vcz2FSIjKaG0rnWXC7mO3KyjHA0b45ONjxQW280whFz/yItjqGRYMPwe1
	WVuvbTGAbDhhG0LYmAWAngUS4PRV1Un3fFdmFtpV4fZS9Ir0CDxVFlqxErIDE2fqxkXnZ42IOju
	VcvvKhTuq0H1uuVJhNxAggKks4a5dI7dKCyfd+t9rcvkirnzQJByrYIBmoeLOF90/U1veteDpdr
	u86WJQ1EjUmGeoAb1SZ8ZpZmS9G5kof/YirW06ooSfQiaeKLc
X-Received: by 2002:a05:6a00:a257:b0:8e0:5374:19a7 with SMTP id d2e1a72fcca58-8f210f22944mr762130b3a.13.1797493914803;
        Wed, 16 Dec 2026 23:51:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:51:54 -0800 (PST)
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
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 0/3] drm/tyr: configure DMA segments and synchronize firmware buffers
Date: Thu, 17 Dec 2026 15:51:26 +0800
Message-ID: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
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

Configure the DMA segment limit during probe, add scatterlist ownership
synchronization wrappers, and use them while filling firmware sections.
The firmware path transfers ownership to the CPU before writing section
bytes and back to the device before starting the MCU, using the same
bidirectional direction as the shmem DMA mapping.

This series applies to v7.4-rc5. Patch 3 uses the API added by patch 2.
Each intermediate commit was build-tested on x86_64 with COMPILE_TEST,
LLVM=1 and CLIPPY=1 for rust/helpers/helpers.o, rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. Compile checks accepted explicit unsafe calls
and rejected calls from a safe context. The final exported patch emails
pass git am --whitespace=error on a clean base.

---
Shengqiang Zeng (3):
      drm/tyr: declare unlimited DMA max segment size
      rust: scatterlist: add DMA ownership synchronization
      drm/tyr: synchronize firmware sections for device after loading

 drivers/gpu/drm/tyr/driver.rs |  5 +++++
 drivers/gpu/drm/tyr/fw.rs     | 15 ++++++++++++++-
 rust/helpers/dma.c            | 14 ++++++++++++++
 rust/kernel/scatterlist.rs    | 33 +++++++++++++++++++++++++++++++++
 4 files changed, 66 insertions(+), 1 deletion(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-d702039ac7b1

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

