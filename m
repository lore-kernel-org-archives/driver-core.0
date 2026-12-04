Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373482;
	b=J8FU4Yzsqrh0abeKiptnpGUPSyej/lKwPwe1WjVUBCQRENfbvvSlaB7thfBTg0sxbvOu
	 qBD9dhy9e7qoAnuPAhSepsg0R4lz2paXDgvO+k8slMNRm3v8fH1tXRG8cH0enXhVkqmnd
	 acvU3RAZWnAFOcZEVAhbSTs4iCISq/MsoMon//6H0mGjYbTXYVbGRmPD+H/hwyZgkt75k
	 eq7WIk+64gQkRN2Aic7LNGC72tLPJK+X3B+H5WM9A/4RDtXxh9IOWweP1/MEMkIKeugNJ
	 19httuh3Ch7HCXUjbfrMzoypw0ND602+xChoXA35/zYHNMX0H09AneUMo6tVE/l5kvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373482;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
	b=E80Pohkn5j84hKwCvHDqkiC26tLOCf4dWqJSzl69g+GUA4SgMTj6u3TiP21fPbgg9koO
	 3L9u4hA+dRlShQY5OR7WIg6rPmoOwSn09j5dykYPrAh8mATr5cWtwhNu46gcJS00Ogbig
	 /1evOgNSgtbSGKnhJhOeUnLd14hL9r4B0eTGPIfbmU40qPfg9TvGn3TJXYNLmhbdQ6j6o
	 QV5Opn9+PslKZjk/LVbNThYvWMEH0dEDJEchLWYycy2+DteI4G7hDYiIIEn9pL0gMv7cu
	 uOczuJKgyKN57hakSGivUcPdxBdHvEPR5lz0Q/mQdvpr8EDqmYyPI6KNvyY0nX4TKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F23606A684
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 08:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F23606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso6011655e9.0
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 00:38:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373480; x=1796978280;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
        b=XbdfazJbsFh4IdVfRLQb9IKdVDnESLKuqYocbOmU+oG/tfi1mReKeEAx7xibAlgqYX
         3HtxdyXIvWsFbewHcHcfyG/2kFTNHbe3uOukQGSw4RbgwVvuPn6PZy6zA3kNexuGjANy
         NCkZJqo+PomzExAnh067fGFaKtJFrnmqnp6yu69D284b6HIsBwi6AVyDvT+KUcmSU7XH
         TSI3Gt1cfaqzcp1fGhIm0QBL9zEaeKsHNactoHrkaX+QVoMlzXwayDx/4+leyqpehTjT
         dPzWYjI4juWY7reOhmZuHQoh9d2tzNY8FlvMfky8rDh2QtPVzS6eT8PWrFDFvMbrwXED
         5SEA==
X-Forwarded-Encrypted: i=1; AL+hErFShqqAn3+7F8CjnGmUzNSvC1hAYoR34NT123f/BCkK9B4cGk9EyARrCjfLv+rfJxRWjNSs8gal6L1R3A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9pID3fQBZZ8Mnzte3dSeDKHUUDDXSvRzDp3ahwFcTdu6k3h2tW
	d+yWT4+2EaEoPye74Ee58yXYE3uEN40A6WuF812WrctWTPR/tNT7XDpr5MHojglGonk=
X-Gm-Gg: AZFdTZeZn9dU9XaCp7UPG7IrmxFcDFPRlkPjWVZGLe2ckkvND8TxTKKSzKKQsimIbeW
	GtYWGatN1ju/sEbcftilo40rtM0fx1m4qeWh4osU+tRyrXFnK4fI6CJEAhzp6lIh8HZ7qn1nDIO
	COcdTfp0r/aQs5bHqMp6Pg73yRPi20i8l5u2wG6vPD5Gz81DOftsNR/x9pMQCn2HflV6PSaTHVM
	62cMrvnAKQE6ae0Gf4wCX1k8ba5JbKQdr/L8pICeiuphiyZ+1P0CtwSN7dn+eqSNmHelCLBoUGG
	WwJUZ2ZgAxOTQqbdsIRY66MgKi8F8Yxakqfn43ZccIzGw7n4xHPpdW+OUwd+x/mPYZVGxK8io25
	wQrYi2t7y+EWQvvil2LQV0aHGOslwuV8LGyfYdoI+S6vbdZQ/Jr4QuAyIv+dnHj8kxRJPw2Y9aO
	rge0lWcRqMMMMVLF8rGZgUSfmSLQsOWJt9tvkr8W8y0Rcy7fC2Gssd83oCJDJmMr4cDm8Yh0unL
	Co8+GqI0+/lhDU7fL8zizwVVXJ/hlSqV/yW7tAgUO6eBSrKCb0IVOkYtZEN/6ror8wlhbMRP4C4
	D4jjqGIM1fuvy9uWnnD5f8VZHnc5AGBQbfQAV/RvuCbcDA+wfqd7feDfqwX0MzXj5Q==
X-Received: by 2002:a05:600c:3103:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bbeb8a2ef1mr23673915e9.14.1796373480213;
        Fri, 04 Dec 2026 00:38:00 -0800 (PST)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com. [209.85.208.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6b5fdesm20056355e9.2.2026.12.04.00.37.54
        for <driver-core@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso797509a12.1
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 00:37:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGglE4/B8S1OG3UKIIjH1lXtOUgchSpuZ9k8fG6XrN+jNAMMXcIo+2pHmNynRE/0/J2VTzPyjLJv3OCtQ==@lists.linux.dev
X-Received: by 2002:a05:6402:5d0:b0:6b7:b12e:1638 with SMTP id
 4fb4d7f45d1cf-6bcc1141f15mr721560a12.37.1796373473756; Fri, 04 Dec 2026
 00:37:53 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Fri, 4 Dec 2026 09:37:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
X-Gm-Features: Aa3M54pMPzzqhLh_FSsEcRHh0M4NjR5zzN-GrgS7tapIVB9BDYwlR4AGFe88JJA
Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
Subject: Re: [PATCH] driver core: fw_devlink: Print supplier's OF node for a
 pending sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:06, Ulf Hansson <ulf.hansson@oss.qualcomm.com> wrote:
> The current message that is printed when a supplier is waiting for a
> pending consumer may in some cases be misleading. More precisely, when a
> supplier represents multiple providers that share the same OF node, one
> expects that it's the provider's device name that is printed, rather than
> the supplier's device name.
>
> Unfortunately fixing this accordingly isn't straightforward, as we don't
> have access to the provider's device at this point. Instead, let's improve
> the situation by printing the name and the unit address for the supplier's
> OF node, as it's a better indication for where the consumer belongs to.
>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

E.g. on Salvator-XS with R-Car H3 ES2.0:

-genpd_provider ca57-cpu0: sync_state() pending due to ee000000.usb
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee000000.usb
-genpd_provider ca57-cpu0: sync_state() pending due to fe000000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe000000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to ee800000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee800000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to fe860000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe860000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe870000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe870000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe880000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe880000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe890000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe890000.imr-lx4
+system-controller@e6180000: sync_state() pending due to ee000000.usb
+clock-controller@e6150000: sync_state() pending due to ee000000.usb
+system-controller@e6180000: sync_state() pending due to fe000000.pcie
+clock-controller@e6150000: sync_state() pending due to fe000000.pcie
+system-controller@e6180000: sync_state() pending due to ee800000.pcie
+clock-controller@e6150000: sync_state() pending due to ee800000.pcie
+system-controller@e6180000: sync_state() pending due to fe860000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe860000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe870000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe870000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe880000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe880000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe890000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe890000.imr-lx4

which looks much better, as the Cortex-A57 CPU nodes don't have anything
to do with this, thus confusing the user.

Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
