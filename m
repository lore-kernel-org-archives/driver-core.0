Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798599787;
	b=uzzggS2NGl6yaVSXGzyA/jLMuzvnWGIMRyH7e9oCSTrSI2W/dRZaSRi+goRDGxkIFdFd
	 EoK33UYs3GZj4lO1dfOSLuzDypL21TUO7PVokO18HO8KsHfpKAYjFxoLDawAgS1QQnvgi
	 str2ovxegeR3Pecigl0SshwT6a057iwBA9eHlvl0wkilqr9c7AJERr01KiSFrDrGrT7yV
	 ieCnzoWPSRZ6QrpLjf2K3G8qrm3Wf9cOjNlfsGws4kpofbLj/pC8OtoxOVcm8FaQYYuQE
	 jQt6ajKPSAYPjnpGH8zi+poeZGiSdgjfv3KFJqMgcHeZbQH/E+ln7fRltNeLdgSN8kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
	b=k/FpSan8r/kJUN6/ATm4E9pFfL7vjXJKad1kw351gMWR8yDZvaQhozhaw8fOXbMHUdpX
	 6uM7tJUwSWwCKvgPLNW/plnGthnVkLvuYRpdtwL4fSKB3gTDLfENv4oPYs+bHVptJMs36
	 lESQqnJvQrpD8UZUAzkz7+B5Voesx2rMsyDVFryBMF3IREAwcLia8NT55WcdSQlNwD/8p
	 iqO7rr/+/BSKj7juAqDZo0R/bGA+NC6OeNlKe9a0dXBGkdLoXpH2ghMMuuLLQXDUWyL91
	 OKRm2lTc4PAm0oD99/alGsUiu+rLDAZAMh3M0sOMgnoCBGTymkitNezoGuY1PnbKigg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nObHoiy+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE868606A684
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 03:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE868606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nObHoiy+
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso2566208a12.2
        for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 19:03:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798599785; cv=none;
        d=google.com; s=arc-20260327;
        b=gqt94PArNN4ypqxtSF7nQmx1Doe3fSnH1xsHxGh44z3yexinePRP0lYT4vp9gTNZ9l
         0nuqm0PF4xgtc3c+GIniXts5mdh6qkTFEdvzexyhJZvV0rIRWwRazqkJM3A4DWl0ASiK
         mkfq6JiwpLuQoRiBajCgZgkKxblyrgC6eh9Gg33JDeSknTMGJM9Nm2MpL/exYNer2KIE
         VGNIvWSwx9GBHwbwprvK6c8MXIXdAT+Fc/9KIhIDRoQUd59fr+a2kHkAeSxk1yXhOMQ/
         uTllahN8lSorJI6dtRG8wIq/35LPclt8t8o+/iTcxWWbO8EJ91flRowNxHeuxlPFjmX0
         sxSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        fh=73CkBRNRRMM4qkpTqMIsrgByVgkw0SAEEGrPUSnUmmI=;
        b=CM7VBN6fWpTtyeaslWSMq1y3H3ewwJXy+3Wt5BrEZOoLZXqUxgA3EVZF70SAT4kRyV
         sYrgPJSgkKTtrXUD7A47n3Cnur96P3zLSxm7Dl0iL0LZTg5Xmj1RwCAaham+tmVNAyul
         uaMlRdZakGPt55c+BuXP9Jnr6rZ2+abVhKAKJl2ldWbeqebyRpYgoexk90lCgKT3cxiZ
         6eGJ7AFFHHiuhkAg25HYhOe1o8Zi+Il5kaJXJf5Iy6f6OlZmxLo9mG5RSTewj9Qq4l+C
         yT3itzscMImQBgY/HY0VV3+tEwGs4Z04IEVSBR22oJNy1k7SZQesamaZ91klcQL63ReC
         Ff3Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599785; x=1799204585; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=nObHoiy+q951rc0mZybA+C/LouYnQt3hY/Prxhw2naBYmiqqEQuWYRNOj6gplxe3aV
         OW955yXOsO48Ei8WPPC+y52lklCmF+XBmNdvAdKGXIBbVoNxPWhndNieGdEW9EmxmDP+
         lvDEBalSD+SDcOj4wJxfncUFJL8BBjDGGLMpgHyESzMsWhcZQwhtvUZIis1TCwRvM0DC
         YyML/HdafybkfHrkWNm/eLYrbrt32eeH+n80lFTUxhxjqaqn2FRNTd4ZMwqAXyWpllbO
         G8pxHxT5pZYbwin6Tuc+j5LEGnX2icSsnqQ5cZDHLrO2uOzGgdfdo34koBgODQ7R7HdU
         oPbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599785; x=1799204585;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=Hdkg1HSar7CZUvTJssN3spXLTomah4shmyYdKosX7He2/9UtjkixRsICJKbgRBS+co
         X1OMlj+rdv0qhY89qJUHRuF5WDYG9nOrevYj4U0MYtNTfJgAqpG5fg8bi+Tzj4H3IPP9
         f/U6iYTpN6qhTSF0iu7grHXml5141PK+OvmwshBMvyaJvfpntiaQlnPzTMZKL/u1vwIf
         qWg6XJ1LS+CFYC/GmNXJcjZGmmPAmvZz+TLCuUoa5qfrUIiiQqPsK8XZ0arBYU4xpYry
         T/rg99g+O39cRGBoKsrSXJIxzrZSRVWRDQO/ZU8UuOypz5CeC8icOvPYW9Mud879CGef
         zuPA==
X-Forwarded-Encrypted: i=1; AL+hErEJ7hp1HBLzwEa1Scb7N/rGOcwcQcCDjcG6bbz3HAQ1DANk2/gH/jLraqkfYYZjh+qaDwxQLKi1bTov9Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHiNz8siIZPG3PGte+G5InDUPTqLsIgzvO3SMrJNEoqx1IsM9ZX
	gJqvFNol0OOMQMYBERTOV/BDXwSOnSWneH3TAwnKQZHC5soW9MDfI9iSLbwWMATr6ut/6AMFirG
	j6ym5ptTxCLXfGaKm5qu+balA91WDFPQ=
X-Gm-Gg: AZFdTZee20OL6UywrDe0etBiTNm8//k8dMPyW/CxQ8Hy5Zib2LjzVeBgo9a7zpqPSsT
	p41z95QoBsIoArMdu5xQr7Q4pwWoDDbfbK5ZeBUtMsngS3eMQsqR40UwzttaNsecQlFYQasTIkZ
	obIMjEMw0sAGYs3gi0oMuqtp99ecVZ0U4+VGnu8119ZQOwAyeItSlbrfWh3sYM3oaHbyI/3XOYo
	zyrw/tT/NNdBlFwZ/fsi6viS/SE1UE4P3SNqy7rE6BWsLM/fovtsNyYYJIKb3ZM5dbcB1o/ZQPy
	as9WSbydz2OsZdbsaLJgmBAmR2eRRg214/b0b7i4NNpXfnzFD6I6E3dwKA4NMQOKBeI0Z0Bcmi/
	UZ9pJEC2c9LYNnpRJOU8Anh6XypORWje/ji+gTWDWTKZbi8UbdpgbWeiUIEAVMa2QUbtvZ7I4pa
	0N6DQ=
X-Received: by 2002:a05:6402:1e8f:b0:6d6:a9fb:d5d5 with SMTP id
 4fb4d7f45d1cf-6d6a9fbdb07mr8307827a12.45.1798599784780; Tue, 29 Dec 2026
 19:03:04 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179789462207.15228.13611865095687990943@gmail.com> <179856790261.2757898.15253633021806116856@geekplace.eu>
In-Reply-To: <179856790261.2757898.15253633021806116856@geekplace.eu>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?= <alex0plays007@gmail.com>
Date: Wed, 30 Dec 2026 05:02:52 +0200
X-Gm-Features: Aa3M54pX6zYgcfDX3oaiV-rXdureYSJyMcsNJuqXSS4Lkt2K7yIwvyf4t-Wxwn4
Message-ID: <CADv=UDeLo3aiBtDhKi14evQ_BEcAVLbqxKH9Kgt3deKr2yUoJA@mail.gmail.com>
Subject: Re: [PATCH] PM: sleep: Fix deadlock on devices added after dpm_prepare()
To: Florian Schmaus <flo@geekplace.eu>
Cc: rafael@kernel.org, lenb@kernel.org, pavel@kernel.org, 
	gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org, 
	xujiakai24@mails.ucas.ac.cn, sashal@kernel.org, mdawid@gmail.com, 
	matthew.leach@collabora.com, Hugo Sales <hugo@hsal.es>, 
	Arun Iyengar <aiyengar1990@gmail.com>, linux-pm@vger.kernel.org, 
	driver-core@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026, Florian Schmaus wrote:
> With your patch, 4 of 4 attempts succeeded.

Thank you for reproducing it and for the detailed review. Thanks to
Hugo as well for the testing and the first stack trace.

> submitting-patches.rst now asks for a tag for such commits as
> well, so please consider adding:
>
> Fixes: 41112a787f91 ("PM: hibernate: Freeze kernel threads after image preallocation")

Agreed. I will add it if a v2 is needed.

> An alternative would be to restore complete_all() in
> device_pm_sleep_init() and keep the no_pm check in dpm_wait().

I did not do that because I assumed it would bring back the PREEMPT_RT
warning. If that is not a real problem, I am fine with it too,
especially since it also covers the case Hugo described.

Rafael, I can send a v2 with the tag, or test the alternative on the
affected machine. Please let me know which one you prefer.

This reply was prepared with the help of an AI assistant (Claude Code).

Thanks,
Oleksii
