Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058305;
	b=PpsBbq85aqlooCMquyf2ZkTsTijq6x+fGeP+NX7rqC4Tgpc3z+1SHTgMgJbugX4iYzkD
	 yPNT2uFXSWBBPRw7fiUkpCRvPH5bB+NZ7JmaFftCNpVEkYGYpML8Kz5i8COueZXKqY482
	 aGcalb6d4tnJd4esgCFa32yUEVj5CHhXYrtXnstQh5QYZ9dEwKzLQu0um/cDUPpM7AjZW
	 dhNlcC57bXU1vc07xmcpI92+YjQ2gVzD+HlSxk1jADn7+79SdcHtd+2waBf7dkc3ydjLq
	 0Cws5WCAPAAWCEjbLTV51hBagr+5N2B7qTK98jPFigv1jaPKq7J+WmbUShJt6J8bjDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oYVM8Yy1e47McKB4PgDffoL03AzxFOTT+5zxNBwjJxw=;
	b=wYdeN6NnLyBGKwffIGwFTYcrMvCnF3ytB7Os04gILW24gIT9I7c+QhHm/N1j2fwqNyBQ
	 AaozmNa6Zj3/Zme5BH/RruUYpktmhYCC3vj0L2rek5qB3qDEw32X6OITc/kSJQfpEkKV+
	 DJIOmIPUbhmEBJknlRFYAbMFWBEbgz2SdffJJFwIp75H6y0EkrB124kcI3WPG5dvx8x7Z
	 ZdGxxAangZ4PyMzeV/YgRmXy/l1qnpuN/vfZYO1rx8BhfjGH1HhQOCEZ4lA8v8WQaFNJw
	 eoiIvd455A9vCRpNB8EoPCxhk4FFTrGQQY+v6VNZTFc7nyi5qdKbfr1Cc663oCqb+IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZCcQ97tG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77B3606A33C
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77B3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZCcQ97tG
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so87957235e9.3
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 09:05:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058303; cv=none;
        d=google.com; s=arc-20260327;
        b=jVKsSKw1wh/9m8tDrWb0FtUKU6TDrRC27Y9i+ExXyWirJ97jpZqeqrXvALFiTH7R0x
         Ac0CgqtwwtgYsgJMfjzdSx2DasbHrkGxWoP4BBZx+n27X/EDU0hD1qldpwfbfLXcufCT
         92ma9sJXeJBQvb1iskACuy06oPeXs7d37KbobG6g6hMcGedKgNgPLFFmvQGp7LjPFNp8
         1wXh/sBDuA1vb+gsjbehp5KdO9vR+oYnDF0mxAycgOXKZ2kTS61C0aeXTJ5qpDm/btil
         qty2uH0BFi+Q/TbmgcShoocx/Z4qxC+44lgWUvtUbBadA7VPMT3f30ERfO7HDnQ7CAet
         jxVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oYVM8Yy1e47McKB4PgDffoL03AzxFOTT+5zxNBwjJxw=;
        fh=hibK1hRrcVokJh/uBCQQfKgokiICKIAYQqdVKDnPjR0=;
        b=QTz28tqLJP8QSq7DPf5t58M4luv5GBdwu4Vy8JpoMwknnNgzMCOSKDfmfUnMbKdRtB
         Qk8pj3tvYgxZq+HqwrlS1Suob2j6LvhLLpGM95DZn3Pz0ghJ1sZ91iQKkL7Mw/F3oEah
         1TTxpv1vgggMz8OKMc+eApjq24hVz1m9AiE8OG1exY4ySgXaUAeLIDdTQaIec+HySxa9
         S5e7Gn+BkNqBeXGE5FUjtzvNRFFI3GrwLIUSLhDJeOcXCmaU1JoWrb1lnUKSwktWfRGh
         iMQY9eKs0GGP8WuFwhejr1e4kCQjR+2IW7Dy8lX8JAEAKEkgqDuI+kN73fcn0UyElLNf
         OXYw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796058303; x=1796663103; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oYVM8Yy1e47McKB4PgDffoL03AzxFOTT+5zxNBwjJxw=;
        b=ZCcQ97tGD1uEJqSBPSX2MYZOe2KZOCYIaUITFPYETkhs17w1fONSO8AzWEWVxXu5Np
         JatROeX/xVqinixyVTiW2TXxXzg8qiQ3jMyU07y91VRRplCASOQKcN27r5cIBGrOG1kx
         3ccDWvy0GxJZsxPfj1+Le4USCjduQ3SW5JyAz4Shs7KJQb/or3SDhGw98XiHvGPa6FNN
         dIW5X98PTFvqDZWfp4SHZDQ5b9f2SfKNaYGKdB3pEkjqn/LbS2ZFNFJZjhCsXUdgS9Gp
         QIGwSBLCzeG9y6m+0taFtOrNLxPkGf3kRVyKhxJzsR6rtVeRZZRxJYHgJ1Dz6NlqVQCU
         nUrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058303; x=1796663103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oYVM8Yy1e47McKB4PgDffoL03AzxFOTT+5zxNBwjJxw=;
        b=vFouIi0Xd+mAXwizQn8TiAMZj83l+i0B5fBG8O/70m5Pb+QSexYC8L2+bWwgkhsXGc
         iQqcQ31WIlM5i+mr4SYQ/OGxYlmX+aBpivnWUzPrrOSkO5S3M8rIfvtoRaVGHza68LJq
         mJLtPx0S23keMI4A8MRQmLlhBdi3gMmYbUMI3BHjkqLPj/jR4cbtWKuUQlazTrlY/4Pv
         mvf9d3QCRe34JFyDAkqycnJIP7GhQFdmhtgG96g/m9qf9HTbIa8TdSAnaF5nU8gFI2u3
         qfpjI3tbbantKmB//xjuTBS/ceYGYgNLuZ/T5i2trr5RpZ8unLI7ZtHzhhrTr029pgG5
         2trA==
X-Forwarded-Encrypted: i=1; AL+hErFKljlkYURs2tDXS8QP7CCZWZbSpO/kF+Qtq31hNWaXTVN4FZ22NIX6gwSLUp3xJUrQENXaFBCq3YBBLg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+CtF0k+B6QCpb/XE9PKzTnAkCYZ+SAQVfz+UrjB26NeWFHc4LN
	JMrKHcmuVnjY7bbAar2YeZTTGuWSYbJ0204MkZI8KxqoL4/fDWinXDpiOIJoxZ5lanrwdCN0N9B
	j/TvLNuY5ORSfD3Omx/qhYFvUvj2XYdOgQeOhF6fR
X-Gm-Gg: AZFdTZdrecimBe0H0BS4PgexLKXyUIREiME7gyGPpoPFXLwbXoLCo3I3n46J2Oxp+gO
	kVCggae58winhQiy0EnK1KZgjS5chQ3qrIPbMFNBMcoVh9SqUTV1sqT4hyazz8xkqV+5IPQ1VWz
	sGIPGdRZtXSPc3C36lAJ7kN/eXhX9KZsya15RjvIiWZUtXVJJPvr97lF4nUAwDMq7Fwv8iZgqQe
	qC0NZmEkQxFN9eHEAGX8neyHZ+rbtvagH02gMJ7t4HsLtncNHnRRHTbjkcLVtioQfgPRtWNGP0U
	mTaLTvaELYjwOcnKTvx29i10shZNa9fZC+qTPcUdBZ/Q1IAcF4LESy0ghASdg/lXJQsnN/l/7/K
	ZyKDINjJUCubspuevlAKgK3OZnkqoQrcMc55sgCBwLeXWb76vjHCkCZgMFmnF0eG+pceG6kXfcQ
	==
X-Received: by 2002:a05:600c:6708:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bb88940848mr611335765e9.33.1796058302382; Mon, 30 Nov 2026
 09:05:02 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261119-rust-workqueue-v4-0-707c68994940@google.com>
 <20261119-rust-workqueue-v4-5-707c68994940@google.com> <5eec17370f67438e43bb1c82b1d6a16b@kernel.org>
 <20261125181752.2027207-1-aliceryhl@google.com> <f9d8ff6a6c4a4d098e0d461da4e40474@kernel.org>
 <CAH5fLgjvFXX6oZRkH9OFCun4eNGWKkmoeCfVK3_16Yc75dfRkw@mail.gmail.com> <2ac377700fd9cd17c32aae2a9d3dbea7@kernel.org>
In-Reply-To: <2ac377700fd9cd17c32aae2a9d3dbea7@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 18:04:50 +0100
X-Gm-Features: Aa3M54qUEsfFkpWdNjjBVrk-wSFwz2p7NQzGyv5ncBHPGPKLktqQxQ7qxZcXVGQ
Message-ID: <CAH5fLgiHrwhyMRwTewySJM4yHyVer_bw2fjzu2RTG5o3jeuiMA@mail.gmail.com>
Subject: Re: [PATCH v4 5/5] rust: workqueue: add ScopedWork for non-'static
 work items
To: Tejun Heo <tj@kernel.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, Danilo Krummrich <dakr@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 5:12=E2=80=AFPM Tejun Heo <tj@kernel.org> wrote:
>
> Hello, Alice.
>
> On Thu, Nov 26, 2026 at 12:43:07PM +0000, Alice Ryhl wrote:
> > Of course, there may be other ways to enforce the non-reentrance
> > conditions hold, which could let me get rid of the lifetime. But the
> > lifetime is there to handle the cleanup before destroy_workqueue() is
> > called case, so a percpu refcount does not come into play.
>
> I didn't explain myself well. I'm not saying that the current scheme
> doesn't work. My concern is how easy the interface is to use, and I wonde=
r
> whether taking workqueue lifetime out of the compiler-managed lifetime
> rules could make it simpler. Something like the following:
>
> - Every Rust work item and delayed work item is bound to one workqueue.
>
> - A Rust workqueue has a percpu refcnt and each work item bound to it
>   holds a reference.
>
> - Destroying the workqueue waits for the refcnt to reach zero. A leaked
>   work item then stalls workqueue destruction, which seems like an okay
>   failure mode.
>
> Work items bound this way never move between workqueues, and neither
> delayed work items nor ScopedWork would need the workqueue to be 'static
> or carry its lifetime. This doesn't solve data or device lifetimes but it
> decouples them from the workqueue's, and device accesses can use workqueu=
e
> destruction as the draining point.
>
> We can add whatever is needed on the workqueue side to make draining work
> well, e.g. an operation which expires a workqueue so that work items
> queued on it afterwards are dropped without running, self-freeing ones
> included.
>
> Workqueue looks the way it does because it's C and leaves all lifetime
> management to its users. Carrying the same model over to Rust and then
> wrapping it for each use case seems like a missed opportunity. I don't
> know Rust well, so I could just be blowing hot air.

I guess we could always just store the address of the workqueue it's
tied to, and require a reference to it on enqueue(), with an equality
check. That way, it's not a problem if the workqueue gets freed before
the work item, but we still enforce no workqueue migration.

Alice
