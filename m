Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601750;
	b=iFF9ZckwuEyL1e2oslxFFRKX1By7vheRmJjMyRR2yoxa2CF9TPzrkc/7T8ywkjTY6z0P
	 rXpAswGv3Dcw2NtSlLeR1VAtbIhap7LTS7Xcuuu1FcjlFS5t+YILtivfYIkFy6sv11CzB
	 sI+s1SWaTDPPa1eCJwspsnQAFspV2m4N8FLODyiqMYnCGsTLGRL9MRcYR2v03YKi7+WjD
	 1MvsUa+xBTrX/w6MNiuVYiP6xDu0anQAghYlbmLFeZQ3R5fLQW3lNP9GeYCu2g10cdvDE
	 Dwsgz2y54rW8JB+nTJkhhT/IBJZtF/uVQbWejD2m8ko3n/yieK2qmlvTRzbS0mxe0Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
	b=jdDVAlW2kLqGSuMfEYnm4teAs70qirwsR7Qfiwa8CfnEQTTyaWu0Z34+xBHraspZqMMy
	 b6eaFQXlgn35Gtq8vJGuGN3WFxFY8Hu3VCsYOy0o/zxz3hFnfJc6pxaAkvDjOue7MPa9y
	 olzPT8E4m+rhTBa2kiDukIX4sNZMBFPuVhm1CAnwx32YOPsasfJmwPjhqrLRZXIPzDKCn
	 ecdH/B8ahfjzpsFZ95hyqzpatRpDWHYDUdykt9IeG+ANSFqOiKWIZ3ecz+GBloBEmGROs
	 J9SjYuvd3+2ERUBfrMLG9Zzpp3wLS/I8u76JcC5oGJH/4211OjsJy9aRvvuiDYKWuBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkpyb8Zs;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B8A606A321
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 00:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B8A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkpyb8Zs
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949657a20d7so265464585a.1
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 16:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601748; x=1797206548; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
        b=tkpyb8Zs9Z7KsBPvcNli8Q3grP9hV1cBmYdR4LIMr4QhrPPuQZCHn5dMBJeXBMI0Lj
         FyXPizsDqeKXBM4SEBYHSx5bbYso+zbR9yXOdsxZkMfaU1+Qw50SE4keeN9XMe+SHoI3
         HcGgx8KGq+9USIrC2DvCfEcpHGh+8z1i1c7jcX9VVKr89IHejlTlfiBSkQIpV4yjgFVS
         fecxnVMSpZEBXb5YZHDa6SDFkQsuhVPgiqAJlmXV6Ra6fNtmRtPaswbD+xsNPO26ORxk
         DEdL/0oJp1gYSjOUq1PA43gEOCmYdjs8slLNgZ7J4BYsRQbhiXWotXmdrmwSioszsNPV
         4Pig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601748; x=1797206548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vv463OuhapmOLHSpPoUXzeOLa+ZlhsbP/0F3j7lUhFc=;
        b=AXMscjeskOe83PJ9bsBcCZ65PV0fgWb2rBNCm7/b6Lz4qwv3sV5iwfQTeYYCCsYFur
         e/8goxnvHt9lxLhl+wM2x78FiiNWnNbedfwjYVKc1WMk1mevP5QL7Ry+1DUFh28B93KY
         5ztuBlyCMcdY19Jc7dFrpOr6r97fvoDt5dUxjXzSR5LfOLPlCH2bTYrI8l6LowrCaDnN
         9wIUmk6lvTVwOvuPVbZZoOm2OMnJJan3OuBFvVYax2r2Lc/dMKsbihFVwFLNXZv4KRC+
         tZUz0APuTxufcWv3sC6DBODgV4frdnCGdoPm6jM80d9bZJ4JjTyjZVtS5ipTNRNCbgto
         3ySQ==
X-Forwarded-Encrypted: i=1; AL+hErGdUumQFBktRRh6Hy0LhSig8iC2ljy3owe5qlOJZMUORLd6DiRcWLmVHB7b3qT3ZHJYebd6Tg+cCM5dFA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/i6kwfrLI0x6UOSRQFDNinkw+lFlMBneDwcnsj43PVW6sEyhn2
	3vM487HvnQZa3tYLJmxi1LIoL/RaXt4EIOmdP1cPfRYaWjWjIoDat7iD
X-Gm-Gg: AZFdTZcbgoemxoYQZHR13Hlp35qPh3NCzF/vmuYjM8+XznJN9/rgjEati+nRMCCPM8V
	8ko1ahz9jvnx+uwmes/OKTuYJQ5Qf+r1ee3s2IzH3CBlGCSnKM8HIlz6mt8YrtqA1t4Yq2EyOeF
	AU0VLgp/CZl6j4OWtPn40+QA4SbcvdvVoPtwWG65QfaKCmi89eK5x9J3Mn5PzbiA1hK/43XTt0X
	AIBmvIofU/uhTX539dISeDsv/LnB5F/NL1X5HXfJdxRoWsID8D3Wgr7kafbOdvx23+Fu3GqKMO6
	wJ8CMoykosSujPTBsSiFLmPXOycTrKcKj3EQywwMVEiPtghPMTqOM5CJPREJck71tfiJ6zkVUhm
	bdsrB2ESa91eAbzrAb08mUI36KUZt3aC/aG9Q2V1VC+6BoqJ687vRmXZZS6a9lueA/QLkhufHtt
	wkBS1AJyGGQKtCburw2WcD9s24d0z9VphLJMHGJTDU2/Sh4wur/I0rJd072DGNo/JIWpA42QBi4
	iSi/yu+MveoOBZqtlW6WbcNFMnj3SgjDv0hZfHZu6+cDW8i1xICHf/+tWs0S4pG4FS4vQIpADfL
	Is4dPcYIjVFsKdowux6hy4+RlFJAV8IVrMVRm0ScZ+02YzgvMPPJwRTDERYpgD0MYpcIOLd2Nzo
	M5inaloNjxsop/+vdcG8H3Mhvmq0w8WIv19JCTX/35oty1gw=
X-Received: by 2002:a05:620a:4451:b0:949:6841:60d4 with SMTP id af79cd13be357-94a827e0aeemr1342520585a.24.1796601747375;
        Sun, 06 Dec 2026 16:02:27 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5166c5sm789111085a.37.2026.12.06.16.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:02:26 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: vincent.guittot@linaro.org,
	sudeep.holla@kernel.org,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	viresh.kumar@linaro.org,
	zhanjie9@hisilicon.com,
	pierre.gondois@arm.com,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	rafael.j.wysocki@intel.com,
	okerixx@gmail.com,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v3 0/2] sched/cpufreq: fix schedutil's boost frequency handling
Date: Sun,  6 Dec 2026 19:02:13 -0500
Message-ID: <20261207000213.13667-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com> <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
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

Hi Ananthu,

Following up on my earlier mail: I have now run this series on the
same machine (Microsoft Surface Laptop 7 15", X1E-80-100,
scmi-cpufreq).

The kernel is a distribution build of 7.3.6 that carries v3 as a
backport. Per its changelog it also refreshes cpufreq pressure once
capacity parsing is done, because capacity_freq_ref is now above
policy->max at boot on DT systems. I did not test v3 without that
addition.

Test: schedutil on policy4, on AC, openssl speed -evp sha256 (16 KiB
blocks, 10 s) pinned to CPU 4, with boost 0, then 1, then 0 again:

  boost  time_in_state ticks   throughput     scaling_max_freq
         at 4012800 kHz        (1000 B/s)
  0      +0                    2426139        3417600
  1      +997                  2838657        4012800
  0      +0                    2423797        3417600

So schedutil now requests the boost step (+17.0%, the ratio of the two
frequencies), and scaling_max_freq returns to the non-boost maximum
when boost is switched off. cpuinfo_max_freq reads 4012800 in all
three steps.

With the caveat above about the extra change:

Tested-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com> # Surface Laptop 7 15" (X1E-80-100)

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
