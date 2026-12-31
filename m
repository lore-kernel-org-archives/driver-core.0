Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721988;
	b=muIKd+7rsi3OQFNMeyy18B+NTft/N8IO/CzKOw/xjEhxFYfGWWQ27VfPxvwBg4bGRUKU
	 rrGgTYqBQMXGoZu086ryxOho+P6MT1j4nlIWE1c6reG7XO8rfJcUvXO7ekK/DIyCd4gwS
	 m9U0UqjuV9nrMWuSffDdjF03ccr0rhQBotC9RnxDAS5ZdVjb3a1ZGEAvGJO1MMe8ZEqfp
	 hsb/qwMlpqd+5OcDqGmwuR6hWMT2DtPD+0oAR7RSgMQaI5+I3CesgxYfIne9Hoxzs0We5
	 KgL7DYyukQK3yQCm62FcCxwQtLPXkHyPB7srsYdF3OBZ3zQk4Cf1KTs9SLz4Jzlt6yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/EfKts1/OeSHGuQtBtE+Rbgqr4XCmtK/K70XSgp2+zA=;
	b=RMtvNB0JDxRhXMusFg/N/GGUv1uDFDb5pD1DTaRDvXe75niDo+Ng1e0CqK8K2skyRMOQ
	 a++Oendk4dl2U+vPogFUOANs39fZO7wPnp+zht9r8n7K2jUg4BClrxQLwRDVQfW/GLAiu
	 deEPUrGGZvjcaL7jwNdN//xDAZ3x+igML4ZHm7Mx2+Wrj/WfX6mCLh5fZKPqodS5OOOQY
	 N8Pbw8YImgtNkn24zDXJdjkcxwZ6MzRITTcWyyhVE4BRwqRQ3bgan9b9BiJ4Uh61PAVYK
	 CFlqevCRkpgZEyRT6hh9tc4XlbCi7tinnfiSmyw10huGadXnxOiU/yfUnD16/0joBQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5hheJqg;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4E1606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 12:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5hheJqg
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38abd15807eso1975151eec.0
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 04:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721987; x=1799326787; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EfKts1/OeSHGuQtBtE+Rbgqr4XCmtK/K70XSgp2+zA=;
        b=y5hheJqggr1iKzYn51Wm1yDTjOvW+z1U3bm8javAJk5HUZ0iaJcbvzT2HwteXgIZFJ
         MrmJgFte649ua/njpF4HktMvREpPJHabImaLYFJGFEnR3FaPx1tjXWX+f1eBUTkhUuUJ
         yA1GacdCCY7M+6sscuiuzn9wxu1SrFawcXIALwYThS2R4New9Q78wA2G8CJAS4YZBeyr
         TE3s9xQElP0ykU/Z55WS6yYv0mcosBfcDbE0mNaDiva9sWFIz4Ci9rs+62IYrDQvlfhk
         WvxAVl/qUzASq9z2pGAZ6QacGSLdKlt76hDKebY1DmoIxspRPWZDaWz4kxt+4iRdJ8CX
         iVSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721987; x=1799326787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EfKts1/OeSHGuQtBtE+Rbgqr4XCmtK/K70XSgp2+zA=;
        b=U6KgwuDdNJi9hZV/hOVLVh/rIOhkSlrHgiAvRlEyNA0IDo8JW22RnTYqLsY9i1MEkZ
         o8nHL8hF6JUNxrIBkKAxb2I3yT7Tg/U7mP3Dj2qAAbRaWjaxHIYgI3aTbJCzmv6PMaiI
         pOX7ZTl4Vohc+4kxa0M2/IuWz/M09pMTRiEpDXV19WBoiyEysQJwmxC4hB7NlAARlpC8
         rS+b0WpqLfktiLL2W7H8d9PRZYByCy4thsNQs75eAm9y+X3Pq0ahsiYAPa9Xe8qFtN/N
         9unShHkE6UW6FKIeqRob11c+D5G67U7ZL3awayFvONU6XRLauShNK6U1Eni7/unrSGbu
         MnqA==
X-Forwarded-Encrypted: i=1; AL+hErGAlWlRr0Gpd/mmu7KaNEZYK6kUhQlfNCQClKN2w2rnbTAfztcpC5THzF4PvHU4b3i/GykdHL/4UuUfFw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3OZFms2337iNRUyUMenDyjcDkxS+boMdGvS510mWsMd7+RB5k
	pqNraWfJTQR/1qeJZhExuuEC/upoL9sefV9bg/vuj/PzlDa9m7m7GeL3
X-Gm-Gg: AZFdTZf05C/gTAD61rtgsg0np1fvUhMSAhycyycqBuSQVaTH9xMcoLUACmRLQRIywJA
	jE9T6j526uyen+a8Oh4vhuR60RwGRRVDTgH8xmCRqChf1dB6W30cB7RySRbUzWPfsHlqfV6hjPP
	QLrpKs2Pi/TO6xvudsJsRzvp+Dyflke1tm3TcwWCQEXRJ0MImjFd6i8SLz5yZQd9XDfW8W8D6u5
	qJauQYxdWv1CSDJcE8CP5eACagLRHwsypGsM0jNgz/eGojRWoTsvcs1ylLutsk1d1da8F48W5De
	moEFedMRfAyIXtnt0tdk0h3WWc0RTygazAUrFp1oyAEKXInwG723p8EwyldPWwYe7uBzt4+j/10
	9XSOzlOX+Jse+xzSV5yYqI0KlAjUAIAtAbGR6AjoQ7C6sa13butaH+6/NbBG8s1xS71Q0ONMRX/
	s/9Sb6JJX5XIf2+jJ2zpsUaQO81cV3yEQaM9X4yzCRgrEjSdHpssxVM/tIV4UfUR/0cPJztxbTB
	kWyxreYCSha8uKZnSnqahMvHtqoyGzcABxNB0QmXw2boJzqWM9bjof5j2LL9kaNvKD+IcwPGRGz
	VstTu+k0X2LXuCRDAbkN18aBNgQ9rsMRsxJtL9hAaLR56+gNTOEHDhieaA==
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id 5a478bee46e88-38b1834725fmr42620691eec.12.1798721987074;
        Thu, 31 Dec 2026 04:59:47 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm71429374eec.22.2026.12.31.04.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:59:46 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Ming Lei <ming.lei@canonical.com>,
	driver-core@lists.linux.dev,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: Re: [PATCH 2/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Thu, 31 Dec 2026 18:29:28 +0530
Message-ID: <20261231125930.82514-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026123100-unfazed-wired-8397@gregkh>
References: 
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

On Thu, 31 Dec 2026 13:04:02 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

>
> > this bug triggers when memory allocation inside async_schedule_node_domain
> > fails,
> 
> So not a real thing :)

It may fail in real life, since async_schedule_node_domain() use GFP_ATOMIC
flag to allocate memory.

>
> > and then it does firmware caching in caller's context instead of
> > scheduling asynchronously, causing deadlock.
> 
> Why not unwind differently if the memory allocation fails and just abort
> everything as obviously the system is hosed.
> 

It may not be good idea to abort everything, since in this case only memory failed
to allocate for `struct async_entry` with flag GFP_ATOMIC inside
async_schedule_node_domain(), so now it runs the scheduling function synchronously.

even we are not tracking the return value of async_schedule_domain()
whether it failed or not inside dev_cache_fw_image()

See:

void dev_cache_fw_image(struct device *dev, void *data)
{
	...
	list_for_each_entry_safe(fce, fce_next, &todo, list) {
		...
		if (fce)
			async_schedule_domain(__async_dev_cache_fw_image,
					      (void *)fce,
					      &fw_cache_domain);
	}
}

So one of solution of this can be to schedule firware cache entries
after dpm_list_mtx mutex release.

Thanks
-ankit

