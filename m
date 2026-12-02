Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183084;
	b=QYlzCO/dm/1oN5VzIHgqHdqVCuwSpTyIxr09OmAZPpd+7eiAHMXe5xKH2Dlz6g2BJDvB
	 LT+Td1A99IDsXSrcRqQZz3JZgaJ658r5X+rnHQ8VxR32GT3QRHUH+98RDxZuIP6eWMZ9C
	 4XRqWvqlMRbu1OZOr8V4pgcS6EzviXkebKL3Tlhvv5R8GTXMIfcO4mon5KJouraYH6cY1
	 Jt28U3fLWtbsDZH+jW8TclBglVM6CPA64tGerqtpnG7hRYqZjLF2dr0LaPL7/idFiq4hn
	 VvECVOignXeEVgsfAeQp6lCBncGpIFPylKZQM0iFL43StcDlReqimaMScaDczGy3yHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
	b=I9m9Nn7mqsmGMGhxJJEtDyVoSUW10jh1b9Ecu5keRzY4D26dstJpz11cuoAOn284/IQI
	 DE8DnR+KlGxYTyd6ursifPjgaw7T0CErgayzrRs20xk73W0mHaTt5ziFUlpmSHZiXMKWi
	 niKXdqp+E4lSGhjzvnRcRXI6KtC2uFUdIvJ2GP0BF/ovZZukBU17HRovCUxtVomARPzoF
	 pNPHwgyKG+81zuNk8n+4NF2ou/QtU+UJEvDzaQ/pSU1Fi7p9Jz7EJpJmkoUag9EL+dbCN
	 WNiWEUIjizwqfxtpK6KzG6FCcEVNy/p8Ag32uOzJCQD7HcYrGd4/Ktvd0eMQoVXam3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SeREMm/y";
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ABA606A323
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 03:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04ABA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeREMm/y
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b335eeb340so109449507b3.0
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 19:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183083; x=1796787883; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
        b=SeREMm/ylMMp7aQbOFGOTKMRIsImPZyD7m/aCEEdSYbxkwhhsZ88S4iNAIx3FKQt/L
         2f6iArsnoE7RMcNNCTtX4E4ahXXM6QuUYj+culYEk8QZf/yQrd83fWVDNnopFbWRvdyM
         buCgy3Wf5stGym/dg+pJvBXiBn6MqzwBVvfpbOiWLGFZggjBCTa13/tGmmTS73dEjfeE
         NTEfp8Fex/zlqvjc2IBrpwXJoPm2jl2D/XqiDYf/2b7Gnn0xFdDm2m8kg2kmqCYYnRre
         pMGk/KfAANmY3MR2o2XIoLkJDfkRdc3Jinw1whNdbVxt4qHyKkuyvGtBzuEcPlfXtF1O
         ukaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183083; x=1796787883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
        b=MUCoLD7BxpUGYEdyIx5+JiE1RS+tElx6Ko8o9DuKT8zpfNixEwotPFc4vIeiyEUzTv
         bJrWgpeoMH6LTBHB2JMdQTbSGcaNAzNgzn5JwU6ph5B1srJSzKALsAeSnYUElX6YIuGz
         WrNbyjQrMprFCthdAn9FBLFBXBLKtQ7ynAwqEc9YYnKj771V59Rolusyd5TzOJFMkbgR
         HzYHN+Rq5mHdspEctutpVHsgl3kZjBARVhkJnN0xsiUrZJ2UpqBAiyrt+rLlUsGElXUH
         7+Tnfr2FK3wA7WpHszdUuyA9fAWHoUYRIR2fp9iJLL84hsC0nvTNIqdUEp1EttmYVOoL
         iGAw==
X-Forwarded-Encrypted: i=1; AL+hErHvto/wzXHO365uDg6M0ZMwJLG01H0jrOFeQEcPCb8HtnLpzNgu5c5IDRTEk1HPLgcm78XfNNJbVusCvA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/+krxfwIirnOoKpRsGZ8GhCaIeXXykP+juTdK8NAIudBPFw+Td
	pqeqwK69ixSL0btz3W3cXnWz3heEy3+Yad6Oy0HlTT3f997leb9eEGft
X-Gm-Gg: AZFdTZftB7bY7fHaF4A33fBNmcYkOvW8YItoTP4Udh7mtUGT8TiZBPxT8njbv5Pmq4q
	g8FHGJjM00XMkPwvDem3yy5OT1X4nXDNHTPfVD1D2+POGRPY0Y8+xKMu+1lkWBQwh2V0nYh3Jly
	KLHBWdaVfv9CM099X0OPCS0Mbkq90tI03VY1pOtyHW6yKFGfzduSq7EKSZM5M/7xCzw5QuGjUkA
	2/lTgpJjY8r24OoredUKDZ15L+hn9cKaiF49jmTooT8EGwpa82uMAocyBwHlac4Qhg/XhAYAjpq
	uVHkaND05kbTTIrFwGA/b3DfWqJm2tm4g8eM73yqif6PdipiKUxKxo9mYXchVj478T7I4MR0cVV
	w2DABftcE35c6XZKTni+Fj42g+rtsRIDR0YCoGZeZf9RlIOn27lzymZz+IP2AlZZvFU/l58gWuG
	aUqygXT+vZeVrPGA7TFCdqU7yxvCvuxaG37VJ87Yr7etyWGfOQghZOH7Anx9R2JeuM4OViO82jF
	aK5qgi9qa+ntAeI/6P1ewPtSn47x+CHA6oRY1gZpkTuWF4JLpfmyb5xcWbVUcsvEhjmq7uJUPA+
	geKkY2UkjayVnc4olH4TsCtXJwoFIsVYWjFklKHCdwFqVZmeXj1ECnT/WzUWcV5hyxTgrtr+ie/
	VBLbFVZOdQ2yYagLvR+zKAPOL6aDFYW4P9t4BKxVk8+9JSXUK
X-Received: by 2002:a05:690c:448c:b0:8b4:d84d:cb72 with SMTP id 00721157ae682-8b52047e764mr144041507b3.54.1796183082927;
        Tue, 01 Dec 2026 19:44:42 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202cb0b0sm155679487b3.23.2026.12.01.19.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:41 -0800 (PST)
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
	okerixx@gmail.com
Subject: Re: [PATCH v3 0/2] sched/cpufreq: fix schedutil's boost frequency handling
Date: Tue,  1 Dec 2026 22:44:35 -0500
Message-ID: <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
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

A data point from a first-generation Snapdragon X part:
Microsoft Surface Laptop 7 15", Qualcomm
X1E-80-100, scmi-cpufreq, kernel 7.3.6.

policy4 and policy8 list a 4012800 kHz boost step above 3417600. With
boost enabled:

  - schedutil never requests more than 3417600;
  - the performance governor requests 4012800 and the firmware grants
    it: a pinned loop runs 17% faster (the ratio of the two
    frequencies), Geekbench 6.7.1 single-core goes from 2518 to 2839;
  - cpuinfo_avg_freq reads 3417600 throughout;
  - after boost is written back to 0, scaling_max_freq and
    cpuinfo_max_freq stay at 4012800 until a reboot.

So the symptoms match what the series describes. I can test a revision
on this machine if that helps.

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
