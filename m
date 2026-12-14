Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276620;
	b=HCRfHkcVMyB7+3DtQ4ZPXA7tLnxbChyxZlZ8xbGwMtmHa/dSNG8NzafgbmFf9dDNie8h
	 c8Ty94Yri4Sa2qjv7kgVEXTeKNk3raDnNDcNCuhJGUTTV8Pe4DRkKRAnOhB6Mrumn3hux
	 LOvmO79J7kalM84lcWSOe3aHh3IXz1V4kNAR5h8oRxlrozQPlJo70NBoRBRunQgeaniJW
	 XUmV104j2Q4tmaAZSF6OTWUB/0NbP1/r7JVuqmS4Pyqs8jE6kUq8ZHJ3g9shZFMAnZO2e
	 ah7T6KNXRAHFFT0rYrJHlybD1uFZYq6KSHhTbEiKbC/us/XbPmYpp93x0ulgBF9LuqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
	b=mj1NyfkXLw4T0DZ6G627OBRT8wof26X1fhtPVJ/w6zXQrjGXwfdieDtsS3rW60Ts+rr+
	 yZgoyFm3Cci7IzK13DvUYSTrWbGjkIm07e67G8Xe3RdcrssRvihwJG2lHN0dgkTqPnFPE
	 woD+Yg5e1YeEuEsj+iIM02zz96KiGIwTcbdQRbOr7Zi0zzKfh9gTMLKrsPcLYPoQYKjlA
	 2zJ2+sao6AKV0LoSCtomrtxmtjSxcwWMuEv+3pIK6i5CwUN8A1QojsGu7h3YaLwNZzVjA
	 4eGIg4Ml8rFK8Mr7lThuahlsBTmxeyVGYLy/czfdHuv0q/jX3M4xTOy7oO80oULNpKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJS6HNTM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED82E606A32E
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 19:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED82E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJS6HNTM
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so77661fa.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 11:30:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276618; cv=none;
        d=google.com; s=arc-20260327;
        b=Lkft5Ccj2t+FMszbLO/Bv7cpv75RUISarGANF6veRFJEa2QYATpFYXlmiIe4nhwNEF
         tZPAIB0kHglizjdxa5+4aGX+7Xk9joD7Hy2DJaQoewb3SedeOoxkHUsAtyGHZ4S2yaVJ
         FbCWdcIWOLEG7TO1wciw3OHzBHjG/sDXgTWUb+wVxR+6iAoq6QGBn2fPv/vCn7DcgXmb
         W7Gwb76/N7dpTzWxfa/2xrcCukuZgtPEnK2rQPe02p0CeZ/27uD61Nlp6BMiFWJPiSi7
         u3ejnxT5CGPBtSnNV5nEM5OP+B0ZU8YT5PkOJ0qdRqukJbikGK2mFMI4zgqwhaEiOKpF
         cCjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        fh=8HzigYXZ0Gm/BJV7oUs1wD3DfWVpETEzRDEEMg932aQ=;
        b=GAD7X5RdTdsTR+CzOvPSRbNX9dm2oB8irznpOIoMufQRqBrzUH5CvzNW7aDD9a5t84
         hRONidPXLdVP/QiiP/sJRk5Dw7qCqYacvIb290I0GhWwH+oG1tFT8uZ5eMLR5NCFR/bP
         jYty0uT57UoDzGp9qWkiPiYtF/fUqP9AnO8VsEm3V3SpzJPdCOj0psTtknvfPs1z5RMx
         HfVA8Rp3+9ljEcNmXaH1vpDajpNGjKGRaS0WFJXC2eMBRnRCgMzHGy+qGi/utDzn1fOG
         j3qhNS95tKUaKJNgEwm8SH3Sd3ZmnBhyEkuSLx8e7873kG8u9a5V0uZX8lh3q/B8ngcv
         Wjog==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276618; x=1797881418; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        b=rJS6HNTMk07WbPTPVXWPfC7or1lFsYzvLte4bprNK/REMvV2Ua9chGuoSoj3zDO9Un
         gHqnqICUND5pKfZPhQBpgCBzH9a6fqoeYGALkHQEtVCb/9TB+eE8dWpJLyG/40DXurkt
         XJ1K50IBsfd20O6yGuG3WlRKcG+IAMEmmJOutEHEPWwuygfY60T4wvSngTL3RA2dy6tK
         KHbimyinVD0X2a2UVvYhkWFKlaAlD3GTCap66uxxJDP7EWEWTe0MOScLv20n6e2m+ptF
         muqI+ztln3h+idfP5JRv+ChcH9GQNC2iy6pHwD5hVSKcnfiWFb3xnHSeiPnxL9ebUqPT
         BiOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276618; x=1797881418;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        b=My+lvW2eGgO78/ejb0QclWWMPKrxiE1xi8D2aencT2vviHSWsgQFCdw/twejwgn/at
         VRDI96Qb3W4x3tT5nKKetUMhRhzUkbELtlvj+zMzI/Xvcr0J97AzTUp+1LTJCo7rOc+T
         DTE4oy3uOo1kopgDeuFf+mK/XBgPvIr2xZEz+OgemIYbJLH0xPebay1HeDZ9ZajZAA6w
         5KWU008Lqduka7aVUharW1YwzXuCp1m0VKa1F7QZlfrPYRwh5MvMQY5VDjPr+d6tSae7
         thepx6Y/zBJuaEE2WlS52WwZT7SVPOsy+dx2udV4KKKkjyStGW6TQvug1rMUscRiX6Kv
         njRg==
X-Forwarded-Encrypted: i=1; AL+hErFb9yWCMd70cjG/k8nZpjsbhteyxaHo+zKZrHUohbN5dSOWy1p111KAHC3i2j98BTEA+Xr+OvFWcbAIlw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE8u1zxC2mJpJSH11ONBoJF2a5ik2NaI+rSc8xVmjRvA7oivilW
	mtDOxzB+NwSffCAGiKxlsXkpyQ5C9iwAi+lo5V5AuNzjsLzlXPTLd6baIQAq8+HhVPqPmDCrWWy
	o9PQIrP3w6bwIQIGegQxKxVSHkFJRnPQ=
X-Gm-Gg: AZFdTZdwX0PtfaNZ6FaW/V2wfKSlz1jmr1GOmtESVyOFuApOPZWmBW3Q26EK3HNYbKg
	nGZBdWy2g5v8OVeV3I+MQrHuaM5jRfo3naPV/POkyz2TfybDIhQkwoIZdPtq0bICc9zeW9BEAq+
	HpCwYSjQOSfyx2OX9ZGCg124LbdwAUfFYWgahl8+AxMF4Iv37wPTumBF4EU0wqCUz9LIx5JWF8O
	v8LXZGQCvTBC8OHOKhFOorDJNM5uDlQCsqX/FnmBc0a+O2Qx7QIshIMJFnuMSwMNES4i4v0u33v
	hdjwnF/OAIn6FcPPi3M5bpEMC5UwY0vuSSj4EC7NZ3/o7mIo3kXH1SEqW1VSyWR0bAWzoVZ697M
	FDqsKWVyjuAfg3PFkU4kNUxz6+as2E0m4kAxY5cd7IYDb83RN2Jg3eraYr14XflYICd7SwUMX+P
	vTL3lJ98G7QkxdjfbgJVcMLEIZdRl8bCVFhAZqP+5qRjfmpEU=
X-Received: by 2002:a05:6512:2381:b0:5c3:b245:7ac9 with SMTP id
 2adb3069b0e04-5c518360670mr1845360e87.3.1797276617938; Mon, 14 Dec 2026
 11:30:17 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:30:05 -0500
X-Gm-Features: Aa3M54pSQYVfMIGJVYW5Vc99s8Qnfyd_QGX3Se7AGqgypQGVozOIUnT1M8Q45c0
Message-ID: <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> Please test this series on other PowerPC platforms, particularly those
> with different device-tree cache descriptions.

Tested on an iMac G4 (PowerMac6,1, 7448, ppc32, CONFIG_SMP=3Dn) on top
of v7.4-rc6.

Open Firmware on this machine describes only the L1 caches, as
d-cache-* and i-cache-* properties on the cpu node. There is no
l2-cache node, so the unified and split L2 paths (patches 2 and 4) are
not exercised here.

/sys/devices/system/cpu/cpu0/cache/index{0,1} report the same values as
before (Data and Instruction, 16K, 4-way, 128 sets, 32-byte lines), and
lscpu -C output is unchanged. No cacheinfo errors or warnings in dmesg.
The only new file is uevent.

There is no id file, though. cache_of_set_id() never finds a match for
a leaf whose fw_token is the cpu node itself, because
match_cache_node() starts walking from the next level. So "additionally
exposes id" in the cover letter is true for L2 and up, and for L1 on
big-core systems through cacheinfo_get_arch_id(), but not for L1 in
general.

Tested-by: Matt Turner <mattst88@gmail.com>
