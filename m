Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796954806;
	b=zReSh0uXwnIYDHN7tkw9WUSuvkQp3n80JxRdyrq9qalSB1DleJAMc2S5OU0G422QirL8
	 9q1tNq6OcUMjrCIqiuqcI6h1PjMEhV+qQHP7r7FiIky3axNBmZfKIIE+ItAO6C74Yu7tp
	 DxsYQhKxLdbCOWPOaLucof+8C/9o2f9U7pr7lTvCwl6wLsNrI18a9EjHIoBDUzpHLL83g
	 t3GsUgIdWlEkADbfHVwfTSaxYo/ZGWcaRMngdLN2824TW4ZixPqMVIAUPsoc0xJYFczYQ
	 vyGSwtFKeOm0iAlxkPZa0HMp1vnVDRXsghf/tT7p5/l1twsGy4K7BLZvap0pfeKfPeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JE2ny9DyqkwF5sfleZecjPoG/dqt6EjGqwveDX0i6co=;
	b=uFJ6uuHgVO8plzFYXufRvOKjvrsLtSo/rCSubVmVyUILqL/RRiZ442oyFSJBtSEX7peP
	 FSF8PPKd7qo4nN9evnE0AMcyvdT2hVhlpRX5CTzS1XtKpqrtlWUgN+PKhcnfWOMy7tFkw
	 sZ9u0ps5c/WyAx0HTbdPD/FROWwxOPBO0jWxAPeUTTN5uJZBNCkUrBaDzDP+QIhiToq3N
	 /O6G5WtdnwawD+m0vU3StFQHig96F2Q+czCCSp0GeTQOZiOriFXA6QzkYFpWylgKMYUfk
	 vBnOzNdjoKWHuHeYBWWbOqhFiaMgBwspB38xh1pssGZut5h13T4j2nAIn7JsBPGHY1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdiG+zi2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB814606A31A
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 02:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB814606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdiG+zi2
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-545a4fb8d5dso170949b6e.1
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 18:06:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796954805; cv=none;
        d=google.com; s=arc-20260327;
        b=YIsGv3ZDGlKSKs63dQ4GASC1N5LL00qWUIauWD7nqy6beqLL0K+9POTHbU8jQn8bmQ
         Vj3/p2VwkPapLlJd+Gd4YrMdJMF4016XVwIsBsT+AeH7IQYn/oyO69dAdoAWNLu6qn64
         JuFJdim1vQlup87sMKdKi9ygbuU6pmcxzs5Jy7CCszS7sBVBfbNVhpWNrG0JF7nEA54M
         vg2R+GPgKiAgAuwkHZyz1BqUac3hYmN5l/2zNfpwaXbuTuZZeMrf1d/bY37AR6cE+ifB
         tiKslI/4TiBfA62T5laHmbg3P93x9XWfJ8nDoB1FZV/sXrYK/KV7CI3fIz7O1YucH7u8
         IKZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JE2ny9DyqkwF5sfleZecjPoG/dqt6EjGqwveDX0i6co=;
        fh=b0i0AHXy4w0mnjxvjtZM0lG6/y8tkXeIa5LovY6xHkw=;
        b=SSewGn55lP6oyV5F+NfK6CYdhtCvknHVxHTsH/rXRRNt8/uOICC+Z/aXGpjBruabDS
         KVeBEpTKtjSdQYJ9oQfnu/jNKBmkdXpPEyHT1I9lqL76sUDMLoY8AlPV9WvkvFmu9TtW
         WZiuO73ZOC5Ks9VZg+8NsZJ3vSQJXYiy8n54Al88yhIAZK41NoziSOY67WaWJMS2A3CW
         vZr9BJjN+iqYmJZOOPrWOm3L/2v98mD0u9XJVoBvjrBXKjlTLDh51c393FULLR6tcP37
         5+p0AlLdjngQtnCc0W4uNXlPasIKdQ6xXYtpfXyU3NZ4U/Lvy96lm5rwOq+eUXf1t58z
         toqQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954805; x=1797559605; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE2ny9DyqkwF5sfleZecjPoG/dqt6EjGqwveDX0i6co=;
        b=MdiG+zi2fq6IUFj+sxBArb9YfsaysR9aX+4IXgGhswU/VbgZtyRP69xRigD1yiCDVF
         jXNCrwtXPPDapOCD6d33DqbnIBM1BAzyrEfn3ZDAZeT1ZmuaTrPaHwzWBaSuaArC+ybD
         bWly/9oom6XgALCF8MF7JWC8yawB7FjWT5Yka2Nkqy/JKJeng+LWnAnFulfi0s+zS5Ya
         IRvnZbWNZtJUfaO0siHWcKtDLEOmemPz1x1doGwjJbU0MzQF9PjyBYyQ8N11ZoDjvO9m
         gZhkveE5b4B40DZ8qpMacO2Xxzs60mTrtRxg+R4fBpEhaarKSid2CI3o0GsSm2+hTLpW
         AWLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954805; x=1797559605;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JE2ny9DyqkwF5sfleZecjPoG/dqt6EjGqwveDX0i6co=;
        b=lS2n59Sn6bHaWGEJbXJcafvhbQ12QSff6khRKrBahDShnrXy/YWYaj6TTUgsz7weRk
         fWpe4xsfjlEbu5EJ4pTOx4SrCqhTHqsV5haywQZzrUlISUD4eKgyc3B9FjPWI8MyJF85
         ecFPvXaU3Sm5RfQwvhSxJ/MVAF97Io0T2InzdCDzCF0zWivtICbMsukhF0/NkJYARkXE
         jAKBrHrGH75Ik2WOGphQWHhrjjZpGllcS542rmK2NEZTrq4Uk6G+6fk5TcrK0DyKAs7G
         Jtiknkukc0rP7zTdEff6GRkFqUnW5Bur/n1An+NrX9JNbZ65iM05wVCeLynImdr+4daH
         GQRg==
X-Forwarded-Encrypted: i=1; AL+hErHHJfoSXiec8PVEtfhNDDavh19mvj42X0AZGeZ3N2w8zQf5+Rde6m+VBvMy4A0ItCiLSNeJkR+xnXOZMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHowgYGnwlEnjSiTw3Xp8muQKXERYVz2+NqZtwj1GC929XwUTH8
	D3J+FNKtec3N4IsGiMP8HCegEsZZo/DXF96pKU3HCFSBEADu7Ma3mbzF80tAddhj1FiB+MOuSND
	QvrrrEsPkJE3uMcZrTXx4wnNI3rbvElI=
X-Gm-Gg: AZFdTZcnsZn7v+SIE7I+h2QOtIGpi4WtpJ7K+MZ1G+Ta/RZZahSCVPNQeGA5FOf7ffE
	iTDFS2rFor22FFQJ42oTNeVp9gcJLiT1j8q3XBkL+7reA+coA7zJ0Srruvz31sckyJNaUzv9yn0
	7IzQ5d2bys3DaGC4cWaaZPdYdEoUbCqP78ARD+OGKVbXo5RkSQk64j9I6Pa4S2VR0urOI3xue8T
	JDZg2RFUCT7vyAtupb6Nt9YuzJYfiUh+MhbgPaeax/i9tTi2SGowPXvdpYWj5iZae/hV/abPLIt
	AW63/Vr5QwJwbXAHxtLQmWS8BL4RTuBi7Ql3pNcOmPjPTOmFmrtaNSDnz+oMjtjQjcXvYZqYgRs
	nWEkC8cwIeTzyyKw7EfjBTHjUA6fIQJImK6GXDK6Gc0u+vnVift3hMvubDadwz6E2eSx+EkcWBV
	UeirFUZtYgy20k2NG8h+GE2r2lgx14Qy4oRDfsDWimpZU8XfafTw52
X-Received: by 2002:a05:6808:1789:b0:4fb:bfc2:1a64 with SMTP id
 5614622812f47-57fc6283560mr1777965b6e.31.1796954804673; Thu, 10 Dec 2026
 18:06:44 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 18:06:33 -0800
X-Gm-Features: Aa3M54q6tEyuYUXfJKohETkXFOS45mZ2Dh3aGRoz5FDsqRgbpzBaBSUy6d_kL_I
Message-ID: <CAGEkeHccVutRC0k0J_whpx4e-sO+1CesJvS0RUQc=ZrnjRuU_g@mail.gmail.com>
Subject: Re: [PATCH v3 RESEND] kernfs: fix race to increment for nr_mmapped in kernfs_fop_mmap()
To: Kevin Mitchell <kevmitch@arista.com>
Cc: Tejun Heo <tj@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Chengming Zhou <zhouchengming@bytedance.com>, driver-core@lists.linux.dev, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 04 Dec 2026 12:18:19 -0800, Kevin Mitchell <kevmitch@arista.com> wrote:
> Counts of files to be released (nr_to_release) and mmapped (nr_mmapped)
> files were added to kernfs_open_node in commit bdb2fd7fc56e ("kernfs:
> Skip kernfs_drain_open_files() more aggressively") to optimize
> kernfs_drain_open_files(). A WARN_ON_ONCE sanity check was also added in
> kernfs_drain_open_files() to ensure that these counters were brought to
> zero once all files had been drained.
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
