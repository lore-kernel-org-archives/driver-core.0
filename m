Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967109;
	b=uAfqeUUjxQ/gTJSJf+WmC2ioN09XPMBJU6Me4ijBscoYfhTh0q2iZCajTHYEhd4KiXQL
	 oUZjrXiS5GTr4uwpoQDvshv4Uu9WHIWRMx0c5YO29/++A8MuhMgOcH11ouK/lPKJxMb9t
	 cbHwwu/62d9wnyWODDn9RDPqj2IsxkXu/NvDYuQ2HLlpGFV8O0KwWHrPinOWohnq74i3n
	 Q2EUb1f+9gbc/OyLOdemGtmXff/oSlvj3fpL1yCGbridxAu90Cu6OWXf2eHp7MPb0nVsH
	 bIhsPVsO6NvFKXYh4n0/uMJRpiHhBKYBtbgD4t1kmhESxQKHm0GxfHWdy8lzP066W0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
	b=YDio6qTXBOsllO86ZSC20A3b69b45bfRnvs0hLWGV/7JJPd0SlbdEKQoCpt4VNw7TMwy
	 A76AIdkRAHBSP0Y+RKe9yuiBSKw/zgPukhbE5wgAKRbgrOyjK+qabBk6k8sb8Q7BvjCwB
	 upJnBKJ9NuWhYuEcua/v41HbyPlVLYeE7nN1JHwRPRySCrz11TWvVUwp+IikZojnbPIxZ
	 PhJ7JqNWhxGd2gO9gEWyjET9vcUrSVSwfI8HzNNibE1Xp0wCWgcVkehqrcWupNKsj2KuE
	 LNx47ieCg9xnpAXQJtWBf3rRU550LxE/tyaA8Hsp9OPo0TokH2aZBYwFcq/12vOLB7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KIQYIXMA;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E21606A31A
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 19:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KIQYIXMA
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c598f0c533fso171772166b.0
        for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 11:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797967107; x=1798571907; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
        b=KIQYIXMALkf78VwZjXHqa8Yc2A6l423p4iOkLl1NOsPIFMEHHeAy4giJZvyKKVbUSj
         wWuGtQJ3VsKRDZk7qvUW41ocksItl/H+9yNO9ikhMVKbAMsbM0UAYlN3Gl6dQwuJHmue
         9UCiVz0moxtk9+ACEc3Gow9gtHu4uAlHX5M+Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967107; x=1798571907;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5IX8fbOejBxQ8M5BbWY/WKCuEdcwAaJf8m1nRYW5NBI=;
        b=Zp9mvqo2w5PtAwXSUsz7KFTOKrtIkv3IjUFkiQFtWyVHzaF8RLXVG1RJjOSKywG40a
         uP6dUnTRccOQNg6KA/JDGpltsfwAc53vcoaUckSHNYON6iXpFDN/9CPARrI4NdtqR5fo
         qwMbWAk5zIKTFidL4WOdWm7tl65KGdCKwn8K3jjca228Wj4BuI2UffU/qWb8TVtWgPEr
         jQD7BpWEldC0PPmFrW+DJGIyY2owMXc02p343s9sb0dUGvkTXyGwDshRHRb0GT+A9cmN
         AgYM2yIjMEaEXb2bY7MgKQu7VhOV1oZWoW2FkBir0aoV3CSsHPWvlrPaKXGqgSHGgSq9
         zosA==
X-Forwarded-Encrypted: i=1; AL+hErELrhifMK3nvHhgmv73wpC4kKVCif53RGPSG7w4JNHwAgDsKq3pG0KijBRzQKjyZ7boZ/MXDym9Wx03Ug==@lists.linux.dev
X-Gm-Message-State: AB4q+uFhmLeR7eLA6SrHirxKPADt2U2lY+HAIsyFRPgRWRW0GuNwR1lu
	DFGFU7p7VRD1disdrACHLeUIb/6NsT7ZFdoJe/MJnuCrI74KJYuo14AEJfS/NjjMwIaaK3z69UA
	ExIE9puE=
X-Gm-Gg: AZFdTZe7BkcjAe7tC283LmkZ3AAOiVX3MuJLM2yYi1mNmamMkphbkoeF59ERfMSOXOZ
	VxBBwtS8VSOEG5axcTVwQJD1l+2fdtmp5owG8MyplzALq4fw/1Qbn76ZTrA81W/LSOSy0BpfXKt
	j72KXDVn+ZaZtgSP8v0zSQ34KQV96EhqPS8hMiF8iqPPuVSGk5/7wWPtCU+QaP02L/MGRb/vwpW
	KF1dYNxxMOqduCODmWydDWFmiTWwnl71ABo7UmkdOd4U0tOKkoyy9gUxIuJVMTGNdb5rdKCbdI9
	DD3cAq891dfQxfeC9VuRdvmGQR5BCVBz6UV/Q8OBIUXW+eBlx3DPwHpCYZXIjuI6TD9bGirrgWL
	x1J7Q02SP7XUqkDDIb1m0ycBYuzYWKd9DXMNYvvzxBalYyCIuf+kjb2J4RhTaupacmZH7V7L/fp
	wCHdhQMZOZNzO6bgFjryv7eXRnbKr49TaGNGiGSzlqZTm/EMIx7syci2xEey688pTruMLf5GsS4
	odBOUI0ZJrs/0vZS631pF8gH64IZ4grMcD3SJciIkHk7cjWOWgR1nbv7k9VO0Gq7UWrAV6YnBuu
	04rnk0u4ARMUTNySpYCzzV85X8vGSxa30a9AU7X/7BDoUAXLUSJXepn0X/3BZhO3YUPv/xX7DWA
	f2uHF03jwLy7kIwRMcWmedpnuO3fk0L696ye9j/ZwVlTpsQ==
X-Received: by 2002:a17:907:940b:b0:c41:e0c0:e6b7 with SMTP id a640c23a62f3a-c59ea7fe155mr244199466b.12.1797967106825;
        Tue, 22 Dec 2026 11:18:26 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm268108966b.71.2026.12.22.11.18.26
        for <driver-core@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:18:26 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598afac7ebso174989966b.1
        for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 11:18:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCugODocGO4846VX5GxdfiOg9+c+CmUChzfN0NX9/uR5witu0ElzaAcyIeci8pdOmGIj43suLJxyDVYQ==@lists.linux.dev
X-Received: by 2002:a17:907:7b8f:b0:c55:6402:4565 with SMTP id
 a640c23a62f3a-c59ea93a1a2mr211016166b.42.1797967105991; Tue, 22 Dec 2026
 11:18:25 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
In-Reply-To: <DNPQCJPWK31P.3AZO40T4IEDG7@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 11:18:09 -0800
X-Gmail-Original-Message-ID: <CAHk-=whwNAMN6XumJB2iovH7rtK-xSnTb2pOdw3SJ7u1M8cioA@mail.gmail.com>
X-Gm-Features: Aa3M54pxBlAMX3lRYYQTL95qVA1uCXPFkJeH66cEZUHW9GUlItorEm-Qf1Uf4mg
Message-ID: <CAHk-=whwNAMN6XumJB2iovH7rtK-xSnTb2pOdw3SJ7u1M8cioA@mail.gmail.com>
Subject: Re: [GIT PULL] Driver core changes for 7.5-rc1
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, driver-core@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 20 Dec 2026 at 09:18, Danilo Krummrich <dakr@kernel.org> wrote:
>
>   - Preserve untainted overrides for VFIO drivers, four UIO drivers,
>     PCI stub drivers, spidev, rpmsg control and name service, s390 I/O
>     subchannels, i.MX SCU clocks, Qualcomm SLIMbus NGD and Samsung I2S

I asked my trusty automated side-kick, and it said that there are a
few documented use cases that seem to possibly be broken by this:

 - vhost_vdpa and virtio_vdpa:
Documentation/ABI/testing/sysfs-bus-vdpa describes using
driver_override to choose between them

 - gpio-aggregator: Documentation/admin-guide/gpio/gpio-aggregator.rst
gives the exact commands

 - simple-pm-bus: its probe function has a special case for being bound that way

 - SPI new_device: it sets driver_override from the given name, so it
now only works for spidev

Those other cases may all be very intentionally left alone, but since
I checked, I thought I'd mention what my checker said.

Me, I'm just a monkey on crack, and have no idea how people actually
use the driver_override in special cases. I've merged it all because
clearly we do want to not have all those bogus reports, so this is
just me sending out a random note as part of me desperately trying to
merge up things before I shut my office down.

          Linus
