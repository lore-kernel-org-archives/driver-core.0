Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232828;
	b=qGXpPW2ekKvXY3g+gF8tmnJO/E1kYHkoReK3PpiqDzxY9/pl+Ril9sDSb6+JyGO47sRR
	 PJkU0ZBYKjlbtT+0JHeOGhFORbihZafF6K7F3SI3sX3VnxtRgE6FMYbriuUEPVmvirOKg
	 V9Swq+k18btug72lW+xsakakmgf4LghEcxs0lDjGGP90DcxCREXOmulwCZ3I9TWhx4ot2
	 JbDez9/tpiRFJaaJnewuXEg46H/pslN3k4h7uOmi4KQaIEqS72Skf+OhP/LEta8/k78F/
	 M5rn+wQQElTfUwdUj/p54auMOqlHvNzFaH7Ha6UAyoCusDENu8B60E1fl5RNF3Ioksg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
	b=GvrlvhgQOk5YZzv3/2pGw5oGuXQcdS4TMTNzNcJKGWGtnXbSDUOSUgafl5f7BwRXesTj
	 K1kN8iyGdxUvK/sXew8RTLi2oI9yxCcnf4sDh/9+X8vjTuhopAnfv0v+Ic96k5DC9DlMs
	 CvUWuPnbqdNK1yiysIUCcpuvdSQk4cU+IFeRkHaOtqJKxMjryVzKagwq8hS83hXFY+1EI
	 tSqQDYsZqh3LEbvA+2qEPNUngdn8pcG9ky5qbVGhnAhQ4UL8BQV0j0fhXRJWqQsitap3d
	 vswegTh2Hvmi0vHVN5y152IxXGN6s054/SbSh6sMee8c5+rJJaaKrvybTzph84KyV0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJLBG4+9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E944606A32D
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 07:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E944606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJLBG4+9
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b76a7ecf59so17039727b3.2
        for <driver-core@lists.linux.dev>; Sun, 13 Dec 2026 23:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232827; cv=none;
        d=google.com; s=arc-20260327;
        b=Nub0QlUhqf1Kwd+ePSbakhl4iX9ZFHudb/jLgYBb2FI/i9WDIFD2rHFF6OYn/UiOv9
         e5M23lEu5zZaFMr+7GwZECl1fRU9tNbdtkk7jR+dr/JykLcbIT1I7M0EPgzK1ZV+Exph
         ELoHIE+iNOJSCMlhygHEUg7KHz4e7Yn25WEdNvOye3JG30sRDe0BWrjjeY0JRALazOLK
         SpcQq+f38GLLWmSE+zVx6yCCJXKAXCPrViwTs7RNPDoc6fNiaoRxTf6ZD3hhntXUdAer
         x1ZkIxFV6730pbiXuN/QzQ1olR6pWDq3RmClHpT5kOBQB4uN0ExYiom8Q8VI4tgzu9BW
         ooHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        fh=CN7OjEysLXFacqz+HWSmC1Y+27wwhsLZ3keLDJHAn+w=;
        b=M4+WOJ7L+u8wu2qv9ioYYhtMAJuLWpr8lQ1nN1b26T4eY6D/SMP9rMxyiK8LJlQ31q
         FqSJazhbtBiJ63BQEQeIFJbrxDYc+BNM6DJ7JzjfeyGsJl3nqU/cf1uO+jyebmLhw3se
         ZiLhtsLwGJSo2VmmCuMyRIx6PnJmkbHDM/3mq03GSW1JnUYidbHFGJ6ZVHYMGkL2EMaR
         Vx/Z6ct6QY/fezGIFT08PAqxmvzFaEEypeWRCbFMTViHcvQGuSWDiUOsv7ml/NED10O4
         5u6OQCqK0Z5tPAu7m75TBidd5XvHVHh6aZdSpaTNzvyYun+dVCh+cxyBGqeQeo5dkSTT
         ssTw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797232827; x=1797837627; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        b=PJLBG4+9pWAsixk9Ip+fBSfi4eewiuJbmkwkUQqSWXSsSJRKaLZqQTdTql7Sz7BmxM
         oDR9TtnHewbncnXROQh+krxa2W3NmeE7koXqf1E8FhkWNz5mPU71cjrR31fapS+7Q6sB
         5h/I1vmdv1zCzo7IEojAPgvRG1fmm79Fcv95qyJwZQ6sm1wybiZSUKIJUpcf2Y0sgKGm
         O6+Zs4iqFH7A9mSdfwI8G6FfJ/ds5+7ENL9hbeAsGckD/C2OCzK9X+DUT0nRzdLSMQxV
         OQbIqaExTQIVOp4LlxrSwnBg4/2wbwqMVpSt5HuNBTvZLZp9o0XTXam8UVKLNq27HmJs
         K7Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232827; x=1797837627;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W7WXWbRndTnmCSgm1vf1pnCAevfHLMCIj8U8F/mG/ec=;
        b=eI8HoAu3+x8oAx95GhUnF7F6P9ZL/1rx9yWDixFetf9Dzvgp0ZWlyUqiXHT0JY+EIY
         p08AgGxiJ6m84wO9Hw9K6Dpw9I8fzYzpxH4N2W9ErdlzYaet/Jx8ynwLNCBpRBJGpLL2
         y+v5OfaIIZJ7A8AOYqcikdX1ahBBT3umd1wIbtpnqZyvO/4zOjeu5ylVkDbXHvuj6W2l
         wNh68+oFpLZYb511zGSZxEAHjtq0wF/N6Tw0dM+V5ixAq1WU5KjfFKdFfHMfCkkYvr/s
         NmIigwYoHh6aV0NKt7o317q/7JXjKFuAvBl/lyQ4fzIPydrJv1dCobMj+8AXmuWQoDhi
         u0WA==
X-Forwarded-Encrypted: i=1; AL+hErEwvPdWjOMKCDgiT4YevVriWNZcWyfjK1OybKqfg9PYXLM7qiit9dA3qYZvMcxHBsAYwa1Z8U4Np7LSAA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEJSKlPqM+A5J2HkqZKDHWUC8KI92hdfnLi8NgnGFHp3sUDmWPC
	MsGL2qDm1wANHDMbz4g0bJdcaK5f5SHw4B1VYnfhEicUobZ6ZJZY8FqgcxV3Dy9GlXwOXLK0QCY
	s/ypOfqei18DGF9g4uCh+VSXXJJqo+CakW4FRtSfV
X-Gm-Gg: AZFdTZfFoDvJEhdywqhm4k6rgZQxQAE7Zbfw7x6gAflpVL5xU29lmDium0am5TbuYXE
	XGxtzK8EzdXYAq+sy+YFfSBqkczXNLsXl1cGqzHiu+KYOAOq5ssLuygEpRNbwyqZBf2mryt2rXb
	nuNK84j37lRJXQ1q7O1aOk/3yQn/ZRoUeo3nuh6+EMm0TTpyIaib2JvZOOLgy3PJGOPl5OF1nDB
	91fEL5bJZ+d2Gr8KjPmjj8gyM8nC/m/nSJU8B9HifVA+6SHHVu25FDSPkjsMQNM4VZkViaEubpq
	2lhdUhdcwVHQcv5N0V+FzPGJyXsUhHHs2kvq+lArDPq+QxCZP3SGjivacaqJrbOIm2dvUcJMTMf
	jOo2pKl8/OP2I8gnuZLJBINPblD7h1be3XJPLu85jLL5BO6DnrNbq2bQ3/4+K7j+Rf8cfmNDwqP
	MgYdp3XwG1f+3c/7lQTZ6E4a7Va9pag+OtIETAknGYC1cisfmykQMNZQPOFpesaQnQYwAhYD6oh
	ya6w+Co7Csc2WL0zmhXY3UOBCnHEWn7xLPhEdk=
X-Received: by 2002:a05:690e:4806:b0:67d:a750:ef7b with SMTP id
 956f58d0204a3-68067e21da6mr783967d50.132.1797232826797; Sun, 13 Dec 2026
 23:20:26 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 01:20:25 -0600
In-Reply-To: <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
References: <20261205133717.1004788-1-wakel@google.com> <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Wake Liu <wakel@google.com>
Date: Mon, 14 Dec 2026 01:20:25 -0600
X-Gm-Features: Aa3M54o_n72Mt7wwHvVo0lVvsBRJKOgozlkMHOljeQUxKKj5sl1v5EX5aenBDC4
Message-ID: <CAOcRiAFpLF9Y=OQTPJeDWJTnv6vMjccu8y_LAMvZojiNs3-cSA@mail.gmail.com>
Subject: Re: [PATCH] arch_topology: Always call cpu_smt_set_num_threads() at init
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Yicong Yang <yangyicong@hisilicon.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Pierre Gondois <pierre.gondois@arm.com>, 
	Jonathan Cameron <Jonathan.Cameron@huawei.com>, Hanjun Guo <guohanjun@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sudeep,

On Mon, Dec 07, 2026 at 09:31:45AM +0000, Sudeep Holla wrote:
> I have a series of fixes that addressed a set of issues reported by
> sashiko [1]. Let me know they address the issue you are trying to here.
>
> [1] https://lore.kernel.org/all/20261111100331.2945297-1-sudeep.holla@kernel.org

Thanks for the pointer! Yes, your v4 series (specifically patch 3/4,
"arch_topology: Reset SMT state when topology is unavailable") addresses
the exact issue we hit on arm64 VMs without a DT cpu-map node, and your
series also cleans up the ACPI XArray leak and raw_capacity error path.
Please drop my patch in favor of yours.

One note on urgency: I saw your follow-up asking Greg to queue this for
v7.5. Since this is hitting a real userspace sysfs ABI regression
(/sys/devices/system/cpu/smt/control returning "-1" instead of
"notsupported" and failing LTP sys_cpu_smt01), would it make sense to
queue the series for v7.4 fixes (and stable, given the Fixes tags)
instead of waiting for v7.5?

One minor edge case I noticed while comparing: in init_cpu_topology(),
if both acpi_disabled is true and !of_have_populated_dt(),
parse_acpi_topology() returns 0 and parse_dt_topology() is skipped, so
cpu_smt_set_num_threads() would still not be called. That is unlikely on
real platforms and definitely shouldn't hold up v4, just mentioning it
in case you think it's worth a follow-up.

Thanks,
Wake
