Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826934;
	b=JO4KL+9GfNCL50G0S43GMOmKrfWowDFhllZ0duG9AEknG61TX2IclX+/FMtptyK7ahT2
	 DUh193qgq+NCThQTzr2DT6oHnfTiTFg2xaA3fh28Nzoh3wCvzaf7aJE+uZeFu1W4Ovklt
	 lch94dJ6c2w0SShZ4km/yTs/S1xFZbpDL5lh749+hrq5QJK2ElKsISNjHT0pZr3O5qrO0
	 EEA68EAiewh3wJa4U9lNBPOMRjrm+lc0Hsf2159hUPi6AJzHI/ADnnSDccMCIbKDXgKJi
	 8i5oE1Dj1S4s7O+FxUNhosh1KJFrw2gKGNme6iqV/FWE5OT39vLxMI8/hCj3mVmdarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
	b=RRrDjH/thixfCD4iTTgJLAeX4jvMbYEHQcxEYDZFpvIkTvxQ/ghlfiIJbH/Gru/wbhMP
	 vXrkw1581UmHGFW2CQRobkcbVwg8p9WU0EmmV9fRBRMaB98TbMGzSqUBEKA4Ec7I143Sg
	 Aw/ONcWf+MI/sCmRuJEsJK1YjdiPpa9EKzhIHFy0BtyiW5yhijG9Xr7FlXhhzy/xJlOON
	 73Ar13udCsLRmal8BVPvHcA7ZKILY6q4RrPulrvgDE9m1q2fAZ8txiLP6YU1cnfVdYE8F
	 PGAq5mwKUleD/rNn1CcMCd+hCZS+7y9BQMEDTEJoidPX84YyKZ5D6TNF0XuZVTFfYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WioWQkMu;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D2E606A332
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 04:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D2E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WioWQkMu
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso6821091eec.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 20:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826932; x=1798431732; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
        b=WioWQkMuWIL0wExAyiqTmVrEmXu6zcKSTBbS+5d2L8oXw7RJ6LEjHP6REvvkxTDxAD
         Hgeua20A66hOSUt/hAbV9BjEAXR3DGFtqsHy5u3umgZHAG1Bh+D+zGjSEW50XMNoebkP
         I7J+JhpGDdhO5JtJMO5+iBg+uD5UiLzuYNYqt4jbd5tah8EmmqfrxFRVYTpYSl9tBrer
         bJC2M1WgsHWSX7otTMa8LDOz+0CrAm71L2J11s5CYiVhhgBhg1nuDi1C2L/wCL61duTT
         kOFzaIBUDaVwEMiXOgwPfglK3hJNCCGR62NFahfFtTFBxkupCqJyQLHovqUSFTSTRL8R
         rMwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826932; x=1798431732;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
        b=BXMjD15RvzXFZc3D+aW2q+CcZAChaj97dXszm01uh/e8nNLsj+mZMfilvMTdupS6R4
         Nb1xfSc/6ivlP7cWkbymaP0lNVmQCYyiMXaE0qTsg8+prDHCBgCOSzXOJ8hh/aUB8GQg
         Pxvi262yxHqYvm3ZmVHzmIRy/RPB0mvmk2sLIG3VokS82N+plP8+0p3VYPijVYHujga8
         Q5mLSh5hwzDVTNZptb85xf6RADL3SSSmZauVssDzTvaso8iKcyVgsI3R2EPpmO8XeWYa
         CFxosJgSfMvDhAn2+Jtv8TRLtSO8eWzjUPXbZ27jnRZjV/dsIyWRD+cWArx0FYUMexxP
         6KXg==
X-Forwarded-Encrypted: i=1; AL+hErFKSqEgH1oetvd/5/NnRvpnVFEb1w3BllqJhOAnsrelaiiBA4SWYVieq390kGdJ7EV4akGshe2eTFZQMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFS/4k7eoMbyIauWCwIWgwq7OhR+ztK8K7pBYR7pxfloXBWaXUt
	Z/DMSv8oMZa7/XKFjxl0icbZJy99OgQsAbwJBFbjuSwLEZ9y+110uptvfEoDXL9YSuA=
X-Gm-Gg: AZFdTZdEgomOlWWiBVZgbDsSd4zz8QgaJ5YtC7qJC4+5firC76eZ8AKAZZIE2TkAXaV
	9IRW9u5bub0AovEF3m6UR84RQd4zXQ/MLR8tJaqbDoRzcUbxugCfHx4xS3dZOETp98jGLIb/UrO
	p96jEoMgBeVFB2hsqsYOR+01g5YoBCh+4wQcBFmLrdubPzx8EEMAsaVKSYG9RlpZGzy/NdisOjO
	6a076EUadhjcDT0Yf9eol5dBnIEzh+rm3xf6GfWORMMOIpUzXplfXkUVquUjNd6Us0iNQ1jzCJl
	DtLsiUo6nGrengTyB3NIQgx6sRGhWUhSftbob3c61UhQuqyRBwknTHqvJs/XmdP+VbAjUVrpULA
	s7O3sQysBGpgRQCwVxDnYuzp8nU/n64fiZf8xjXXKJtvR3Re4HlD4/mS76i9UFnxhjbAPHj+0bb
	z0B/ikcF7kpDXda8/Rqm0tOUJyyotZ/fhXE5RD3g/kjxKKHHpa1fUEoMXntGotVXFDrmPsVmgQ1
	MrIvuQR/bhzGNMhsze+55jFzFfjCg3bh38JG7NQulrDzIx8dA2TNQPXrbddI4kVML62Tn2BjRT8
	jLWU220mJNYujqKITxgARDLkhYN4HunbXptFJ2HhdAkq4alNyJI=
X-Received: by 2002:a05:7301:9e41:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38a9a516e92mr8240933eec.26.1797826932013;
        Sun, 20 Dec 2026 20:22:12 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm20712426eec.11.2026.12.20.20.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:22:11 -0800 (PST)
Date: Mon, 21 Dec 2026 09:52:08 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayipcCl0MTt0yy_l@vireshk-B250M-D3H>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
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
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>

On 18-12-26, 18:08, Ananthu C V wrote:
> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> max boost is known") introduced a guard for cpuinfo max updates to only
> increase, to preserve driver-set values above the freq table maximum.
> Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> init") dropped the 'policy->max = max_freq' assignment from
> cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> path for cpuinfo max and consequently policy max to be updated, causing
> both values to be stuck at boost frequency even when boost is disabled.
> 
> Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> use it when changing the software boost state. This allows
> cpuinfo.max_freq to decrease to the highest non-boost table frequency
> when boost is disabled. Keep the existing guard during frequency table
> validation to preserve driver-provided maximum frequencies.
> 
> Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> ---
>  drivers/cpufreq/cpufreq.c    | 2 +-
>  drivers/cpufreq/freq_table.c | 6 +++---
>  include/linux/cpufreq.h      | 2 +-
>  3 files changed, 5 insertions(+), 5 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
