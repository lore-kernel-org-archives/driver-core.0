Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244813;
	b=cIdDLg22udtQMNSsQYLbFhMnJPEp3sUgjg+PM2uZT7IsLEfrku1a2h9YN5vUhbHLcZsw
	 5FmHr0ohNrGupyCcSWsGnf5hISRw8EFvW8LTrrU/NUNLCDIyu8Kk7Vq/PTGEz4BzMCS0D
	 iKQlbjvggBoyEEYf9sIAvGZLNiLgNF75c5XQqdjitT20dPjA93nz+a1yeZl9rMwWidfXj
	 3SjeX4dv7FOajbGUv+kK67lHTDly3mgqEMqj/N7/KcXWRhFu6T2sn4NF0+zSRmsy+IKA8
	 NtxjJRHSZIEKJjZL1AHtMQuVaPxUPqFVa4dnKuvRxxZJMBaM9NfwVd7ETlZamyvULSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244813;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UekcWuLjIo0+sfjl2Heke6iDs8Z6Xmf2RWJjsgx/5q8=;
	b=cPGpG4WBVE6U/rgFuObBsOPO6c4BqAs+qpgd+rprtPzXU828EyXGpIPGoGLex3y/xv/7
	 FaTq07egzqBzAFOhP21wDmSN9YzwAHoXFlfSoCFEUcgjVEtEtdnEZpvs0oUJtTyeNxSXP
	 mwDXxNN8NjuhL5UH5NyFYFtvey+uHbdCypI6URSeR9LHWkEjwTvrsseEUxhwN01sO8+fs
	 BjcetMqHSqRpBgw7cYG1EUWEJ3CFaWf52ffldghdnfT/HDOWcHk6bxqC6nTLA/qqZEwS1
	 hMi7Ow65/ZkKT1fhG0foiGfD4L3pczlgnWmVJdrXGqvt9ULj8T0vuAyudB/v8B7h/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbvg3gcG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B256606A33F;
	Mon, 14 Dec 2026 10:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbvg3gcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E451F00936;
	Mon, 14 Dec 2026 10:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244813;
	bh=UekcWuLjIo0+sfjl2Heke6iDs8Z6Xmf2RWJjsgx/5q8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kbvg3gcGXszho+Pe+SOinIgn6/tkSH+0yJPFB0OqbDnvyOLNlWRf2Vx78/rfYzOlk
	 UgypVJy/AeLkGB7AcFtJMeUNsDle4UeWGO37ub9El9EqPNx+a7GmqWiUcJkF+Rkdti
	 DXhvnTE5WWwd4gY9GJTr3j+7YQ0BkZ6G8lF3O0xnrW9jiQZakwYmDgrFQopJbeguFM
	 nIIHtgKAy/6mVud6bQpLFMCVmbF8Q27n28GQvz853ts6Ct2x1SXWe7+NrmWgNMJ5Q2
	 41nB/cp8+UBtBrnKXD+v6ao1x133W1+1LEE6IVFvPtnB1iyQM1y/vAAaK3gYKJHzt9
	 FGC8GydF/1JSg==
Date: Mon, 14 Dec 2026 10:40:08 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Wake Liu <wakel@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Hanjun Guo <guohanjun@huawei.com>,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arch_topology: Always call cpu_smt_set_num_threads() at
 init
Message-ID: <20261214-invaluable-vicugna-of-perfection-83fd4e@sudeepholla>
References: <20261205133717.1004788-1-wakel@google.com>
 <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
 <CAOcRiAFpLF9Y=OQTPJeDWJTnv6vMjccu8y_LAMvZojiNs3-cSA@mail.gmail.com>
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
In-Reply-To: <CAOcRiAFpLF9Y=OQTPJeDWJTnv6vMjccu8y_LAMvZojiNs3-cSA@mail.gmail.com>

On Mon, Dec 14, 2026 at 01:20:25AM -0600, Wake Liu wrote:
> Hi Sudeep,
>
> On Mon, Dec 07, 2026 at 09:31:45AM +0000, Sudeep Holla wrote:
> > I have a series of fixes that addressed a set of issues reported by
> > sashiko [1]. Let me know they address the issue you are trying to here.
> >
> > [1] https://lore.kernel.org/all/20261111100331.2945297-1-sudeep.holla@kernel.org
>
> Thanks for the pointer! Yes, your v4 series (specifically patch 3/4,
> "arch_topology: Reset SMT state when topology is unavailable") addresses
> the exact issue we hit on arm64 VMs without a DT cpu-map node, and your
> series also cleans up the ACPI XArray leak and raw_capacity error path.
> Please drop my patch in favor of yours.
>

Thanks for having a look at it.

> One note on urgency: I saw your follow-up asking Greg to queue this for
> v7.5. Since this is hitting a real userspace sysfs ABI regression
> (/sys/devices/system/cpu/smt/control returning "-1" instead of
> "notsupported" and failing LTP sys_cpu_smt01), would it make sense to
> queue the series for v7.4 fixes (and stable, given the Fixes tags)
> instead of waiting for v7.5?
>

IMO it's fine as most of the fixes get backported if applicable, so merging
it for v7.4 is not a hard requirement. We need to have it in -next for few
days to see if it causes any regression.

> One minor edge case I noticed while comparing: in init_cpu_topology(),
> if both acpi_disabled is true and !of_have_populated_dt(),
> parse_acpi_topology() returns 0 and parse_dt_topology() is skipped, so
> cpu_smt_set_num_threads() would still not be called. That is unlikely on
> real platforms and definitely shouldn't hold up v4, just mentioning it
> in case you think it's worth a follow-up.
>

Indeed, sashiko complained about that [1] but I don't want to add code to
handle non-existent platform condition unnecessarily.

--
Regards,
Sudeep

[1] https://sashiko.dev/#/bug/linux-753a4b43-692a-40e7-bad9-a1dab49763f2
