Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189308;
	b=fM8kpozDnFeCIFHTgB+kAIoYd4iDrXPUuJzqNEAVn4p0EW/6H8QN+F65rfbQr2L9dSLD
	 XiDGLptpVqzdUwS5VVdIglMGIMGE2dgtN/EYjvHDWd0MHg6p5ipuqGBtta8LSIEvBaGsa
	 htErcDm1GBYojbsyvJOPCUNWCqMVMouA9x76rzolTgegsshZME3ZkTihO4L2ggkIzPbV1
	 G4KMAW5vCPlpoVFR6mgneFcR9m0qqVa5cTI5XDHu5daYI/WEwy7soSglIwUxIVJ6n0OGW
	 orU3k/uXQ5BdN7qJrJu/AkVVJwQs1Tc9oQZ8LD8GIpk2nm8OA7J+Mr6py3WkoOq2zTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oX3Gk9xOL9MEYSvABUl2+bJ10GF5uxiKgn1eIFmX5EY=;
	b=by7M3UGM7e5wIXScaGChVeafGe4Pi6CituFBN5b7/5QDGMjExw1FZIITgESDE/0DtqB2
	 G580fOyTKXoQP291bQGptFSqjULRMQWKTR9q8G0H+q1gFiWNs19ThGAG3IMGe1YN/FII7
	 c8thTON2z/neS2/zvxviza7Nr4P0ir13QY+ULhJ5yhIZ3jsIUlx4Re80N/0UoGoCs1obP
	 2HmS5zWQownpS7rHvVx3ZwbrNLgmMCfAD0eSLTgzLq/d6/NdohnTl9lY7HgzvePpq2WsN
	 VyLyJsULzsPxAnYHK9ga8ThZnIT/O4mxQGOqDkeCbDoCKbig8QjrLNGUi8Q4lLebCpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKnwMomi;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83147606A31A
	for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 09:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83147606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKnwMomi
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso6190001eec.0
        for <driver-core@lists.linux.dev>; Fri, 25 Dec 2026 01:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189308; x=1798794108; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oX3Gk9xOL9MEYSvABUl2+bJ10GF5uxiKgn1eIFmX5EY=;
        b=XKnwMomim4hE4e9b9scFhT7cb3RUlfQQuYiPfqj4y5eFAjP6FK2TkagWgOMrrjpe6i
         4ic7fjb6Eq0y6CtvEJsPK2TZv4b7EIcoGHbhjlsXethBO2NtmgETYcKGG9i+TsI2Jvqq
         /W3jxUPZXTTZMwIl8WH/J1/iRY/afgsWxQ3qpCLSm2XZ9xaN7jtymWs9se0hRAvpr6EY
         R6P+1i3Nwe8Bh/bHEqy1o5uvnunAuzKu5yl74W6A6DSZhjHfbq25uowTDS9qhfvEgJJA
         ExMVAaw+NvxNBirh/myGSV6jtbOkmVnnKhYH4Xo/JSsxw5Oj0GIGBHTNAkK8fluU5FCW
         5H/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189308; x=1798794108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oX3Gk9xOL9MEYSvABUl2+bJ10GF5uxiKgn1eIFmX5EY=;
        b=1c3Z4Rinf0ACv+9D9oh6UXYdL202E5W271/x0iJU97boHPyqCTDXmDXQNQIMHHTIo1
         CQtUk6aFMUsWuJaXOAdGPI9jrDoPKkCzZ0fMP5aulDdNWoUjorMcTcPxzQYsC9F98gH5
         9WCXnv8Et7GBLpDKsm4YzkyXEAgy8gH/KL0mO4sX3IpSOrD2JJFjddbNXzypfWnreYKw
         Idc0i+sR+4rpH9xX8B0JCE8QnZ9LTYK/cebz63ETlXNv6+ExsgknNdYj3zI/ES9l13Dy
         Ingku7V44QdpxNU91ZMJ+Qb2ARyMpkh7nuMdDlamsQ6UJGj+I1i1ixqeD8Igz5ZjQAh5
         C28A==
X-Forwarded-Encrypted: i=1; AL+hErE12G9kaem2VkAkW+kzc1kbiFZsX9e04YULn6PEU/oaBSR98HHm9Vn0g/9tuLGKm/JxASuVbThlyL0BMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVcw4XWKOpM4f4wAa5yfKxtUB7P8E2FJHAH0TC3gsmtLfevYA4
	qa68tCEdHHLhtr397Gm9nKjxQ3xaPCk5cB72/LYTvl2vkzJRAZDhDnGj
X-Gm-Gg: AZFdTZevOD5JEGGWxNvFYVK5NFoA0woAA6ZIu5UtWA1rrE+Gm+ij33kFYJ4lZyvlFf9
	k+ipxQ0/mGIsvU3+YFtjg4FrMB7QfPJqBHDi5oqtn45A6VMIrxq3sJoLkQGff3u6fnbLRYiqxDw
	3MDU/Mk8zLeb45R+H3DjHGjtZOVeB6g8+5VjXbLh+gdVapR/v5Vz0Et7wRO9YilDRshl5cSJXVs
	7zQAK6me5N5vVxX9sVvV4gBrtuUIF8EJCI1efhJ7DqHBAqoJ4FDyak0h125R1lX7MjDejQXWUwL
	FgeicJATFtp/JGar2svjmNSgMK2y8dB//NKuJDcyVJOayY+7qUZwlElsCFeVJ9pBetz5NMsAuvo
	uqDUxHgFn5ANaMDwE30ldQP/AMzWWgA5srlGsEvSrFdS1q9E4xTRfnWEfI5B3xy5thHhBQ9+v6Y
	+buWZPvMAsANERMepZi2Fv/yUgZbHAq5e4LaLEiP/cu710nohYYbSWNRVf2CbaZ6o9C8gmHG4uX
	CM0MLTonceM1i+K0Pw684VLgE8hbLA9hXp9v3BlsSW+mJJzISlA5NVCJXtqTWnkwTnBZ1w66QIv
	KLU4asNTiHLrE9Gsfc+tGHfGEz1Mx2O4JtGCSg/iyZrYCYjMUlQvGg9kuODirp+n
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr16509356eec.20.1798189307453;
        Fri, 25 Dec 2026 01:01:47 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm6403381eec.9.2026.12.25.01.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:01:46 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: sst@poczta.fm
Cc: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v3] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Fri, 25 Dec 2026 09:01:33 +0000
Message-ID: <20261225090133.77773-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aypSPporLQRNYe0D@nr200>
References: <20261220083029.57763-1-vineet789thakran@gmail.com> <aypSPporLQRNYe0D@nr200>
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

On Tue, Dec 22, 2026, Slawomir Stepien wrote:
> used sp->no_drivers (introduced by Rafael's 57c59c0bda8b) here, so the whole ACPI bus is skipped. I
> guess it is worth considering? Not sure how big "gain" would be anyway...

Thanks for looking. I tried it in QEMU (arm64, UEFI, acpi=force) with
test-only counters in device_initial_probe(), using my two-patch rework
of v3 (same logic, u32 flags). I compared three cases: without
the fix, with it, and with it plus a no_drivers check.

In all three, the 47 ACPI devices had no dev->driver before or after the
call, none had a driver link in sysfs, the bus had no drivers and no
drivers_autoprobe file, and there were no warnings.

The only difference is that the fix now calls __device_attach() for the
ACPI devices, which takes and drops the device lock. That was 24 to 28 us
in total for the 47 devices over five boots (emulated CPU, so not a figure
for real hardware). A no_drivers check avoids it.

I think that is too small to justify a second condition, so I would rather
leave it out, but I can add it if the maintainers prefer.

Thanks,
Vineet
