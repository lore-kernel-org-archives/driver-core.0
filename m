Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259033;
	b=yom8k3aIr/bycN9cZ+dIO2wc6Mr05EEe6CDR9gQf0CYvmoZHKCMIHYbWwXIT6ecnI5cn
	 kDJQcjwqGfHEPZ+7VzXidTbDgLwb1xJ6StLV61pgjygdKkjHIg1TPgFh85vb1GAiRWDP3
	 +gYfO4GUtiIsdgL9UwCu7XWgDsKL2+mcu8fWCg7rCRa1qFxqb/pCqzUXM8eKs3nMzgDrX
	 gGpGUuxZdAwfGAzCiotyi9r2YeUQJJPpOWHXOiQmTERiPLg9fevrbEamLleYJ9UcGtCBr
	 9dmK2laeKd7uhucLnNf/zJreXlF9LX2MqX1XVSAI5kbWnSBfP7DiDjRVQa+QhogDbzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
	b=muZqj+6jVciqgpIIUMeFiiJKXnfVp8irW+Ebv89fepX7fMDURXXwGfwYTBvSMK26bfu7
	 Tu3nFW6KADP1GJ/cnlcCn1JKLdGQmd25Srz1fgnW0wCqrxmG7lY8ErxfXnff97Ync6y2f
	 XZrLpyf8UlSvOgxOjpraEsGpOdF4Hc+alxCp0f3zXtAIz9nhwGT67KDlM+YsE7IiyDBYD
	 s6YB8sxSRRpE3ygMzf+t+q/4UDLpLvXeGJSSv5cbViiqv+OlObZT/SzEfwo9Uw9qAMqZ8
	 84MLDWI+WVy2/bak/n20mKjOoxh7CHsHHfnCTs2KgMBzocLgzNx4UhoWGXNVRzO/BZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paTFYJt8;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECC4606A327
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECC4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paTFYJt8
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so25162335e9.2
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259031; x=1797863831; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
        b=paTFYJt8F+Yj8aoxljTXTrWy7brgEhOm0ZLMEDDmVcsg/YrXZke4gmvUb9IuOM24FG
         HWXZwNdBMAvppMbxHmwKZQ9j0EH0SZjuUK3olskCpfPDp81wiEzxNcV6zDsg5D27NSEY
         4yE1Btcfc+vlgVy5mVa9fIWVHPGq0Cee52F5FAW0/Hwb/Pwen8bsYkUYL45A7R6iV7nW
         Uqx6WOYMuASrIt3vxXukCiAP2g7r/etU/i5YoyDrrfdrr0ejo6412sjroZ1a0cfxblTN
         NdF7d2wO5Q/n3CVr7Ium6PgQuOwvmS0vEvD9gS1Ly+JDndlCkPkpeUKlejlJ8zM2eOvw
         gjwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259031; x=1797863831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
        b=r8hceD7YWyqdT9RuXxdc5O0eXhixcpxuPc8hImCVmgfWu3ADJcicHTEDSnNE0gS3d3
         NykL79BE9lyTy4vy87Bu/BeD17VkTdxfHt891Oe0ybMvtPl0WPuF+wS7U2R/6D1H+mV2
         mPUSzTF6wm7STNvQhOITSVZj0Ljkp/yyCsI9v4b/majjb8XFrOQFu7thMv9Vi25t1f7u
         W0tERY2elxqm10k2ttwN9dNxUf1TuGQSmYFveP+8qDKmE6YuFsywkN5om3yHtxUr6ZId
         5HJEhUf1LyKaE3DP2qTz+5SHDRE0BH6EKZ29DXy9daVaRzhoW4PM9qdtaemRHwWlZBop
         +Zww==
X-Forwarded-Encrypted: i=1; AL+hErFv1uy4oX1qJ0DYl9tz8t7lPvp4m+ff6+eGkpmBDkEi/jYO3d/alPbnrdM3Qb3xYNUL2u9dIoT4vkY2AQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z80IYhK96El/UuWNW7RtrDG7cYC3ibatqOIFF97KJZT8A9h4kRw
	59S9XwiKATQgjNaGYXr/r8+B/WD+NdAkCoX2c3Wfvgq7qZObqvhOt5B4
X-Gm-Gg: AZFdTZf8qg5zp6bT+pi3wo4QXsev/sDePjDlJSMeMpORM32IVn7QpdoZdiQ5kYcLQgn
	g7hq3aK1EN2zZSQ7njv88l+yPT+JjLLcplZz5u5oHRbSGCo2K3T2OxyhBDDJPZ+FNQ4oKYRFutq
	CwKvM+U8XUOBakvJEAjHvmaxgXOK5ThaBWAuLybEv7xYNcgEQxvGOZds1B/cm6cGwxnioebKZRx
	eUL6JDnElh3j2lEBuT0/iFWGq2kHetSl3B5oN2yrXVNlhLX1gM47+B89bL1rzV+XBoDyP7uP+xZ
	hU4GSpSXiYzGHJYGG93L80MfGsfNHHMM1qwiNmK03uzKOfNq7GKHwMdIuQn8Q7fz0s5iRpLGyPj
	7Y0WpxKaaU3OwdMdVknjGUJeqaBuoi1cSAQn+Kw/F2N2VGWBZ4aPCoXm+J0q+Guxz9w5LXg3g+B
	rQXV5p9mjIT3eQlqRnFsvDThzACpN+QqdPdqs7Is7X4aaM46hyThevfu3itgjIbxjjPYEHmcv7U
	X2x70Rzf8Jma3/4+Jub/nMNdTQsFzTxtzkVgb4dXvyXj9E2d0jfjrvnRbJeMNxpttNTPL2f6uKR
	aJ9FDXFa/DlQa9eULLWEUds=
X-Received: by 2002:a05:600c:83c7:b0:4bc:355e:a1e7 with SMTP id 5b1f17b1804b1-4bc36818cebmr112368405e9.4.1797259030832;
        Mon, 14 Dec 2026 06:37:10 -0800 (PST)
Received: from buildbot ([2a00:1098:3142:e::8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm3834695e9.4.2026.12.14.06.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:37:10 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:08 +0000
From: Dom Cobley <popcornmix@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, Pavel Machek <pavel@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] PM: sleep: Do not mark devices without PM callbacks
 active on resume
Message-ID: <ax//FEXqGfWk0NfO@buildbot>
References: <20261102-b4-pm-sleep-hibernation-fixes-v1-0-51fac96d080d@oss.qualcomm.com>
 <20261102-b4-pm-sleep-hibernation-fixes-v1-1-51fac96d080d@oss.qualcomm.com>
 <CAJZ5v0i4ZpQJQ_9kgfdT=h=UQj6L83G4d3_eqtxLGhjidwLr-A@mail.gmail.com>
 <CAJZ5v0g3zU51Q4sQvmTNH-Jtycu1D5Qm9c6r2t_DCp03ePzV-g@mail.gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJZ5v0g3zU51Q4sQvmTNH-Jtycu1D5Qm9c6r2t_DCp03ePzV-g@mail.gmail.com>

On Fri, Nov 6, 2026 at 9:05 PM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
> So yeah, smart_suspend should not be set for devices with existing
> runtime PM callbacks even if they have no system-wide PM callbacks.
>
> Please try the attached patch (untested).

We hit the same problem on suspend-to-RAM on a Raspberry Pi 5 with the
pcm512x codec (HiFiBerry DAC+), which has only runtime PM callbacks:
https://github.com/raspberrypi/linux/issues/7844

The codec is runtime suspended when the system suspends. On resume
device_resume_noirq() sets it to RPM_ACTIVE without running
pcm512x_resume(), the next runtime suspend fails with "unbalanced
disables for 3v3", runtime_error is left set, and every later open of
the sound card fails with -EINVAL. direct_complete doesn't help here,
presumably because the sound card device, a consumer of the codec, has
system sleep callbacks.

The same pattern is in a number of other I2C/SPI codecs (wm8804,
da7213, max9860, cs35l33/34, cs43130, ...), so fixing it in the core
looks better than patching each driver.

Your patch fixes it: repeated suspend/resume cycles with the codec
idle, playing, and just after playing all work, with no warnings.

Tested-by: Dom Cobley <popcornmix@gmail.com>
