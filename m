Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651354;
	b=xR33R5ReQLdp5q4LjRxz6nrhO1xYtJHcwNM+x8c5fpnRLhyldYxSeTJwegRVlvHk+BHf
	 gM9hGPITsOLfIL7LZMhUF+ehzM8+tgB9lIdmuV/rbwpdKCC1WUTYC/mC5zdwfQk73cuZ+
	 QA95mLHibsqxTQIDhcLjPA2QzBWgpzIAob3Zlo3m3caN3WIE2QcJNcZULZQXsUaBkvsan
	 j4m6uO0B321ikgwNlPHV9ZeRbftXM9wtqoy/qTLC/U/97Xsyap57tZaC/zPj4Wje8DUnh
	 vktFFOpjtIRmGqi/XDbSG3lSxz7Ldkzs1eb3GV/DoBZeVD+5KZXwFJsZErVn57xLQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
	b=jtcihVymOl4d59HZXyedLgLX1SjiD8MoY+yVk/KGiPLd/i+CaLsc1UKXATUOGwayE1L+
	 2sF2XURoRWO2KDXviGIOTX0MmZ+iQJ8GHhzlSGTKnQ3HgVyEyFQrfaZBsACxi0CydKplK
	 FsMIupz4F0BopwgFeL6C0WjO5KYCK3E1rvg4YMPcENIFjJ2GXReP9O0H34WcTd5HdVwoC
	 XELThl2Qb0/wVi3un0qqM1U0YJED1h/NncyWj53z5ocxZQf+RtgNSzYWg3GVjPfXuz+4l
	 vaoWYfTQv/I3o99L9rsi7tIlQ9dH6YzJhhzl9lq3HOjkGynKmhTUK97xKYUUH34Ynvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pVUPTPWn;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B738A606A33C
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 13:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B738A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pVUPTPWn
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-49090fde23aso2628843f8f.2
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 05:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796651351; x=1797256151; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
        b=pVUPTPWnk20Dl5paEjQDbMwqEDLN7pFRH8dfwybUnlDo9eRSGuJ9hGX1+WBCOqfHza
         iVIM+LrIEdiRC9RNFN9BF158dmFx8tzkBGH0JznmqXH2/mv9ol5/ABlRhHEQonZldyfa
         GNcJjFvrUFcNoSxCqfPxJRpDjBqOv+TiU+0onnZh/FKTlzLGKpkbxY+ufNk30OOmfG6K
         IWbo6WBgTkP9GG4BoIbYqAMZfHSjx4b7Jh4woJzDyh7jZEXkz2TSZG9uEZHmOxD7vO4B
         U8T0GPFIqBZMWfDAvCrQdoLN9lBMfUIKN/myGXMLjSXoqCeTiu872hvqEeVrcA+mnToA
         Kh+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651351; x=1797256151;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLm302L+zcajE3cAo82gJwQT2Y/+a0egN+/saWTos80=;
        b=swEfevgO3IxgyjJBLFoJpUgukZ8DuaoqYjd4XlhW5ADSp6efJwn8J78px4KxYnu7Pf
         S2lVwGNeWfFgh0aSPNIBYBl67vepDfDH3n+5ue1SnR0oaAO69b1jG87hMPodX8WyUZlM
         4eg8zAnrD7pi5PoyzSHgL4YLJRJj7so4LH1n/SaxBVCuZIpckutCUG1iIIat6CtD+pGh
         +2wNIvRX55MVjJtBQhBI3uDiUBT/TmdsMngO9CSFKzge/QWS6Rf7rj/qRXGT6305Yv6/
         tsgLBCkMCwTvudtoYZtOXJz/zzxT5B2rDl9ZlBKBaxXnr9C4AYA802EG9GPbU+Vwahsl
         5pGw==
X-Forwarded-Encrypted: i=1; AL+hErGg1hLHhiTSHmzi1K6zpSnv7I34p5QvzM+n/ym6WIV3XyySPXjuaaZaP39UNbPQHtcaCfHgKBrHTd79ZQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHePla4NqE/b5jePeKIqdAGYpik2q1aLgpr8uEvoaGKTN73CKsi
	yYD2A0/L9TAYudYSLLkhycywwI6iD19pDzAVJ8HqworacC35xjxpYnc0X32/7aAVLS2dxJ00G22
	puLI3utNBsd4jwuAWlA==
X-Received: from wrrm16.prod.google.com ([2002:adf:fa10:0:b0:4c5:4468:fd71])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4812:b0:48f:88ad:7b54 with SMTP id ffacd0b85a97d-4d4e5406c4fmr14406633f8f.19.1796651350007;
 Mon, 07 Dec 2026 05:49:10 -0800 (PST)
Date: Mon,  7 Dec 2026 13:49:08 +0000
In-Reply-To: <20261206193147.618146-1-dakr@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261206193147.618146-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207134908.3591254-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust: pci: let drivers opt in to driver_override
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, bhelgaas@google.com, kwilczynski@kernel.org, 
	alex@shazbot.org, xinmengs@nvidia.com, ojeda@kernel.org, boqun@kernel.org, 
	gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, 
	a.hindborg@kernel.org, tmgross@umich.edu, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 06, 2026 at 08:31:03PM +0100, Danilo Krummrich wrote:
> Expose SUPPORT_DRIVER_OVERRIDE on pci::Driver, defaulting to false.
>
> Commit 9472d33e3998 ("driver core: Disable driver overriding by
> default") introduced the support_driver_override flag for drivers to opt
> in to matching through driver_override.
>
> Upcoming VFIO drivers such as nova-vgpu will need this support to bind
> PCI devices through driver_override.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
