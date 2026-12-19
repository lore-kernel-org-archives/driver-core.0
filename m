Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797703744;
	b=k8yGVGv+0FwFC42lgKpPBYHk+Y7jMTZn3O4+YMAZlnepA9Z8suX4dC/BmQ6AGWmlzUuI
	 DXWQ9em1oGoHn3Q+JHH3efa/rhP+DxFov1kbipV7YeVZIQ+v3jDaq7qsM35FnRyt7kfnb
	 qCxJz6GXTCK9BJNUn7tzJ6WRSSkwXzNeD2k2Jd/HQomKXiQvk/8R8bRO4g3ilskdECOOe
	 S3xbwBrUvDw5SFHbpFE4/CmWtcZl1IZF4eqZ7C3V2+1BGpyl0Gi3vBxDe6/3EF9gmFF4z
	 kiI/BDxejUKoSff9cSTgN/S8k6k5n4riiLOSjzbneKU+giK9EbmiW8QnFMybE2zoCJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=viI2rQJG5zFvZDtOBL639GFIKtq1ogmgKzYm95hVmP0=;
	b=CpxYFF2a91gkJXCeAoVsKYbNtNWGtwnqpSQd6pxeV8O8N3PM8/yVAv9L+iANsOoU74Kl
	 zhe+VrfXRcqu8/MIN+wTD2uisHdFxZTkpTVJN3NBqXDcJ02mYU7setSgOAUoOFRE2NQgM
	 T5r7OjarY8Tz3y3ZqHn85DIxIrcfd08oFh+uUUbvIHWSBRotKhMG6/HNBNZnKAcHoaxoS
	 EONu+8rSHeK+9NsDOantYSQsjM6UuEegaH5nHETvhj6XsamJb/xnUrP5VOsWESt2No96j
	 v+PiQfyQducjPv7XYgzXBhsT5LaG+XcRZIDxNceJi/OwIzqD0F6JUvd8YWYfVM1+low==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alwxmCRC;
	arc=fail smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C76606A32F
	for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 18:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C76606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alwxmCRC
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so2081486e87.0
        for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 10:09:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797703742; cv=none;
        d=google.com; s=arc-20260327;
        b=k2CEQGFCqyYxFgmk5rLyGtkTQ5kK9S9GosuoFus7BKesiCQdCVvedaw+hQEmLeT3Yg
         Q4zQfhKKgJvb4X2fGaIcA6sL2m1QmJu2vYm2exQHTdLLZx31CAX+qdaxlouERGn71sUV
         moixbxGfl4h73NsyfgfCHy6zH7XCoaX6Dm7vODjz5jQ2YXynXK2MGYLuvXOvfv5wsKup
         VKdojOd+1TcSJ6i/CCNj4cB9v7LQw3cJPWE3C0AuE/jQAKQ139P8fPNSbnluZ5Pqj8Xe
         mSednqzPUjHjsxYhT/9LLx/KioSN1zVHBGVgNFoGPQGSdav+FKaF1rZayvTqQkRnvji2
         6JhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=viI2rQJG5zFvZDtOBL639GFIKtq1ogmgKzYm95hVmP0=;
        fh=eemCqCYNKcUkyF21eoNyOOP8wGXKSyCdDHV2F5mL6aQ=;
        b=RWPas7Rcf7nzCzGxmjslKWupIe2IU0FVO3IO/RiBzPln5HwGhUUeLXmbk6vinnLfW0
         tsEDQ6TTW1INeDiYGsCYDa3gXjbU7ZQdLMqfJWzH9VnxhITsH2x8QdVTOXPAf7eFXtLN
         DzA3G5eCLf5ZCf9FuJi3STiPBV/nelys16WgRakADb4WymnwHt5lseZOIPeLhfDDnaA+
         LqeIjLS9tLY+gn5SJAvBemjZ3SFiT7wRCVdzgRRxGNK6ZILH5SWVqfuwL6F2p4J0rvEe
         LoPw3Zn2vfLt37OBF5daDDa+BoDufrl6hNMboAVoBeMq1mSYUgHIQs+ST4oKhKXqQ2Ak
         jidw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797703742; x=1798308542; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=viI2rQJG5zFvZDtOBL639GFIKtq1ogmgKzYm95hVmP0=;
        b=alwxmCRCexSA0L3CSc/eqWVM/Bj5TPNyf5nz/6wNaoVl8rzLc9E5S+ZL2TcMfK0vGR
         PFTmWc1Noym0KRiDV5kWU5+vInSLUE1ZparEG1AYhvbi8AlnkWcHpMuclRP/xdgx0/Bf
         L8NjTZjeEo7G0duSkQJquWVhVlkyQu6IBUT/YmvuTGpAFbSogqYIPt3VKPnDSutLmUVe
         Ej2bJPCalDA32NXJe77kvH7zJhXNSnemH5nAnVTPP4ByLZU4IDjgsdw2u0XniZOmAwM/
         I5t4/hzK3589HAzpba+LJPg9meL+GD9CoOdeB1AJGrB42IyzAJyPUk1ViFvYTszMqKy7
         XL1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797703742; x=1798308542;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=viI2rQJG5zFvZDtOBL639GFIKtq1ogmgKzYm95hVmP0=;
        b=cM4sh3XF5blZkeyr7+F0LeJYMO2dAHk1RzBxo3P/lqUPa3tmf2nwJNJeBsgFvZXD0I
         lr8wM/6LsWWaIms0/SRKICyA1KkhkuQs+s8bKASOObAginAhJblpdWDQZHVD7McdXv6d
         KMcFZiDZqCaxO47+pCtif1+WluKLflB4ZJ0kSJ2aRA7OSiu7IPEmmk9mcJUErK9FFnYF
         GjyYbJoG2Z6yQKjJnqWbmD+utvn4AEMRGElYeMbv2LfdObo30B/sGFnwP+adIxDO3ckh
         vH4aqfIJ4I8SL/jYdXnizV7NbsyV2yJFYJaxnzUaNLDRsbNKw3PE91jRZFDYPx8m7whs
         vToA==
X-Gm-Message-State: AB4q+uHhpUjsxA2xRJn8THqXNClmymsGgz/ctheCSY6fBCuLZdOXkYR8
	cjMxrJsKcXg93l7iNtK3izzBlKxxQagWn+DFWG1HVEQy69roh185cVhmCoZyL+GmsIx9WIwoZXY
	A7OOfuYXTKNJu7iZ1t7TdRKt4oG76zdMyV7G4YxVBiw==
X-Gm-Gg: AZFdTZf+i3B/Yw5NntwnLSCEbDO0V8wGAYb8uI42V9tJNGTyii3q7bGKyX4otitnLzB
	P7b9P+S1nHaH9mFlLWBe7yDsIcP7KTBvs8zbCA3Q21Zh5jdKjC7JoB92GE1O+1RS2c1C0MNC64W
	V1+jChFQLtZZHy+Fvys2K4EoQyUgPb9eVkHFHpLNj5aqV9CZtyF263hpPnna8ZZ1mEQzLtT4Afs
	BfuI/X5S8JD/LPcD3XB2DyzMTQ45u5ul/HBuMNRly73qs5Rcu2ytyDNRUjHlW0Me5SN5JXZatQN
	FhLsDc5Qm6lzmn+H0A5AcTac/0o/SDF8WPXK2H3Os7yIAOd75Pg8ToYYO8Pe8CQmvz8dJUy1TiD
	RH/80rKjPLMUdAgQAkwMXlPiram1hBlIKjDJwCpEgu6/INV1zvzJvhlwQRTgn+t9Ij347wiHWIr
	owphjmeGLLBKdc
X-Received: by 2002:a05:6512:5c5:b0:5c5:5670:3258 with SMTP id
 2adb3069b0e04-5c580abeed8mr339536e87.55.1797703741834; Sat, 19 Dec 2026
 10:09:01 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Sat, 19 Dec 2026 13:08:50 -0500
X-Gm-Features: Aa3M54px4HbSdT4kVP8sVe5ZuDDMG3-BysLPEaiJxMcYFvveTm4HwridH_gnmmU
Message-ID: <CAESH5odB_YXo5wsY5b94=nXVyUk6R4xtSSaN-_xpZauMTPPs2g@mail.gmail.com>
Subject: [BUG] rust: dma: Attrs::not can reintroduce DMA_ATTR_NO_KERNEL_MAPPING
To: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Commit 18fb5f1f0289 ("rust: dma: remove DMA_ATTR_NO_KERNEL_MAPPING
from public attrs") [1] removed this attribute from the public
constants, but Attrs::not() can still create an Attrs value
containing it.

On v7.2 (8d3ae59288f1), I reproduced corruption of struct page
metadata through safe Rust using CoherentBox.

On v7.4-rc7 (0c2bc7e77f8a), the same allocation returns ENOMEM due
to the checks introduced by commit b5ef0dd28e11 ("dma-direct: use
__DMA_ATTR_ALLOC_CC_SHARED in alloc/free paths") [2], but the
underlying issue remains.

Would it be preferable to explicitly exclude this attribute from the result
of Attrs::not(), or to restrict the result to publicly exposed attributes?

[1] https://lore.kernel.org/r/20260321172749.592387-1-dakr@kernel.org
[2] https://lore.kernel.org/r/20260717180442.110954-11-aneesh.kumar@kernel.org

Best,
Georgios
