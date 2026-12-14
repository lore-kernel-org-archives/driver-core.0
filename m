Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260378;
	b=uoZ7VwaCxkFmldfjuxctg8unXM5EmXGctPRzqzWwfNL6ocBPWlGR0bHyT/frBPjnNhkO
	 OZVpzXtgG2M5FWab9tOlv/4NKXldM1gtJ/wGUprr9zUG/gTS7F7Y1zPk48vk6Xt6pMYad
	 P8L54KLKpuNmFd8D7y1+YIVfNxgb0hYNL/hEDTWxnpHAoA8Fkx1OieAEIy9Nslt3KKo35
	 /9k9c9uN4sfZuxbN+8+UzXAGpi0QRNCXvKTvw1PZq4+kFMwPmIq05ZScxTOuzUln9hzUS
	 iOL5sP8fHjwSM8qWLNDeNSyMBr682n1hfVKmCpH8GKakhm3XoPU7iWxyEJ5cXyDHdxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260378;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=BYF7MzLo7lE1NkuGw1dV/SyQyOgolfu675LOxndg33s=;
	b=1LaLuJbU5fUnDJ4WYA6ys98leKDOFRUC5VBjIHQAj1lfaIlSeMlzfzIHpvaYdu66Zz/R
	 Kfpjim4/XuwMFyWYpsdxjN0klq8q27eEkcyJvBEz5HWFQ3T2eW6eIsxc+8tjTToi9FnLx
	 Lycc+zib/Z7NLe+IbLsYUXA6eT5B5VwTuziotb0HgH1KOZVUbo0T5RapXVtNyybn6j0d+
	 WIlem+kK4nfYnWpWBmLH+1SbmuYdGqp91Zp3/5eLWVJ0mkRCudPZr7kzAWLAxfZzluRxG
	 fEoH68hr0IHNDUoXGB99zJsCT4zT5bi56XPkneG1sAKKPPgwvnESWKWmb+LBArND37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB415606A31D
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB415606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f02470d653so1004401e0c.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:59:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260377; x=1797865177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BYF7MzLo7lE1NkuGw1dV/SyQyOgolfu675LOxndg33s=;
        b=xLPX5sMdZctClerMJgF18Apa0JOh8tF2Lt122cdN+GMrP5bzzMZIHSnRp1mUVz3q76
         kIsoNVPu0hXu9JesEKNCPT3jMSSQtkwp2a3RleDEwrQhlv22TqsqPsoTgN9MNG+ordOp
         gLOS+3uYDwNrwcBBgt0TYtHrHYlGnmjbDDDsB0qEz/SLZlt11yOrvV3dJgZOUo/oN/Cr
         cvKRR+IIn5+KF0ob97A6BdDWm8RmNlmkuJBqA1yYDrW9JtPXBhOLXqhdwVP9i+acR5xk
         HWlmbYsvwXcSl1+SehfXG/YbSLddC1fyB6tm0kd5vIfWeTSxifbfO88QBJajkY1XoJXY
         2fUw==
X-Forwarded-Encrypted: i=1; AL+hErFGcLKOQDpgnl2xZKWRfCRSeiJ0w/ZauL1pFB7jzZuXhvvP9pxoA5SoylVFwq4G2IPAod9afxCk2E/bbQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG9+vCnDBpTXzVzqLljYakgsPYBLetCrrEi/QnyUjBBph0cB62z
	Rws6L4DhocymF8WnpFjoU0W0YwDWAbQMzyV8b2h6aU5oO1b3gWN/028yJTJGL7mA
X-Gm-Gg: AZFdTZcY4MCAN+TsTKxgpFP1Nb2RjIZ3jGQwdP1v9NLPAyVQ6zKmOdOk6og8IG1sSz/
	QgH49xt5BGZ5QwHUaEOIJMylJTuHhr3VqZzXYZ1xQOEBw6rIDXSf9mL0WdPXWc1PlUnmAj5rTnW
	8uxKAsMvvqhbeO0644ZCO1YnxTgLgy4aTcScbBiMU43wCpfsH7uq0suWg+MtzEmhK0dJWMoXr/d
	cQz/vPWsFXmcRetRBT4eL6dce8FvqGMlqsJO1M1BZiC/5iBQGFOqJgKK/rlktdKd/MeC0C6WR30
	KsftstnlwHBpsc6sI/GmLs/X6oBvZ1Y3OX8yVc56RC3/gFCcDxQAo9+kxnkVNAdNhbBkGu1hWsn
	9wCvBjNMuljUEclGLs3A4oIIaLgljEgAqiarfzBQjzMk2DBbzeKJAQMZpRXWGAPawQoXvmZqTOB
	F9mXLVQP0FjF4msKytxDwNF/tF/RCe4n8gSGvefyReQNtA3D+WadJIWR7RTVn+h75gb9Mbk7BWF
	jw2YneiPnxmPU+S5ygutzLgiiYNu0BXGJcdY+RdRYn59Z6otGt502z3Msm+hGr7Ip/rZhFTODMr
	/BgdLjE3VGiDTXGAxcOEEk7TBcpXWLcu49XV0sPYSKw75oDXUO/ZF6KqtCIa9pyVN8g1TECrNTP
	l5m0k7guIThjOgqaGLib7WyAPlPR6Q/fsCQ==
X-Received: by 2002:a05:6122:2094:b0:5f0:424b:dbef with SMTP id 71dfb90a1353d-5f1802103c4mr2417245e0c.8.1797260376672;
        Mon, 14 Dec 2026 06:59:36 -0800 (PST)
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com. [209.85.217.41])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326besm1972834e0c.6.2026.12.14.06.59.35
        for <driver-core@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:59:35 -0800 (PST)
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db17787a16so819349137.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:59:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGmthsIOrlbttOwEb0YbgIbJ1ak1+lO0PVSXwOhWQd9w4VoYxqR7w4ugRb8v+yqcVV/8bn+s0ZdPtHR8Q==@lists.linux.dev
X-Received: by 2002:a05:6102:161f:b0:7db:13da:e31c with SMTP id
 ada2fe7eead31-7db8e184f4emr2582471137.35.1797260375599; Mon, 14 Dec 2026
 06:59:35 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260508123910.114273-1-ulf.hansson@linaro.org>
In-Reply-To: <20260508123910.114273-1-ulf.hansson@linaro.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 14 Dec 2026 15:59:23 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
X-Gm-Features: Aa3M54qcHqbyMgKnC6PlCIu3GY1K6Es7q_VM3RKNx88Jyh-jpf4nzcK0BdZs5Fo
Message-ID: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
Subject: Re: [PATCH v3 00/13] driver core / pmdomain: Add support for fined
 grained sync_state
To: Ulf Hansson <ulf.hansson@linaro.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	Sudeep Holla <sudeep.holla@kernel.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abel.vesa@oss.qualcomm.com>, Peng Fan <peng.fan@oss.nxp.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Thierry Reding <thierry.reding@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ulf,

On Fri, 8 May 2026 at 14:39, Ulf Hansson <ulf.hansson@linaro.org> wrote:
> Changes in v3:
>         - Dropped tested-by tags from Geert, due to changes in patch2.

FTR, I had this series in my local tree for the last half year, so
Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Unforunuately I have to drop it, as it conflicts with
"[PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup"
https://lore.kernel.org/20261209132530.168320-2-ulf.hansson@oss.qualcomm.com

>         - Addressed the comments from Danilo and Geert, more information in the
>         changelog for each patch.
>
> Assuming this is accepted, the best merge strategy would be for Danilo to pick
> up the driver core patches (1 to 4) and host a branch that I can pull into my
> pmdomain tree so I can take the rest of the series. Danilo, please let me know
> what you prefer.
>
> Since the introduction [1] of the common sync_state support for pmdomains
> (genpd), we have encountered a lot of various interesting problems. In most
> cases the new behaviour of genpd triggered some weird platform specific bugs.
>
> That said, in LPC in Tokyo me and Saravana hosted a session to walk through the
> remaining limitations that we have found for genpd's sync state support. In
> particular, we discussed the problems we have for the so-called onecell power
> domain providers, where a single provider typically provides multiple
> independent power domains, all with their own set of consumers.
>
> Note that, onecell power domain providers are very common. It's being used by
> many SoCs/platforms/technologies. To name a few:
> SCMI, Qualcomm, NXP, Mediatek, Renesas, TI, etc.
>
> Anyway, in these cases, the generic sync_state mechanism with fw_devlink isn't
> fine grained enough, as we end up waiting for all consumers for all power
> domains before the ->sync_callback gets called for the supplier/provider. In
> other words, we may end up keeping unused power domains powered-on, for no good
> reasons.
>
> The series intends to fix this problem. Please have a look at the commit
> messages for more details and help review/test!
>
> Kind regards
> Ulf Hansson
>
> [1]
> https://lore.kernel.org/all/20250701114733.636510-1-ulf.hansson@linaro.org/

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
