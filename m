Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244676;
	b=vCxV6zf9bPx5r30jAKfNu+gx/pG/CxurHk7b068D+56sMDKCtvcTAGydsnwey3MbGYf1
	 wXucEUEqZ+9Rck6AOu3jswHQHFz49JMLfFD3xpulmEq4lOqtwmexETrZ9x5A1f4KOCmq2
	 c5u95I5r5yjYer6/iFXWutTGWGrRo/4InC19Oke8cUEuO10aPgILq56lSj1RZN5g068bd
	 boU59muHJh3efbgMfE0r2xNrqS8Kospy5bCb4RSHOxFI3k+6evevmIda/1TTxei6PrvZV
	 B9HMXvE94WLGOXsuxX4RyVrS2whQJBVsS9FquL8hJRxOIEbVFvUR8hVY3kgn8SnZkUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244676;
	h=Received:DKIM-Signature:Date:From:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UekcWuLjIo0+sfjl2Heke6iDs8Z6Xmf2RWJjsgx/5q8=;
	b=RjO4bSeGiSY5AvDKfR3YEzeUdwsHPBE0IemLsEd2BrY9txsAv+LE7P9pdwb3cMtCgOF8
	 jyaZzG2bRoevGkGaAvcnmrXYGpriz/kdbxTm1BjHEKmyXzHshK2JN6JAyeuVFiD+8hJ0A
	 hJDsFpzv9EuQBW8IavimGucD7Q3hWgIpWxcJFPgAUh9ZFAKjcZhbdC+dgbZ4goJrFdSps
	 Qxxm9Wa97bgubxvoLgX8kzJPu8NZV1xEGv3H7nqS/CC/sgKtVqX+IWselSACQaU/PEf+K
	 QQdWopNKfgoWFgAuWEdfeXX/KeF2BqyHwFBrCu/8WLu5nrOvMZ0MR3xuCZntyZJvRPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkTywTk9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79EA606A31D;
	Mon, 14 Dec 2026 10:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkTywTk9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3F51F01563;
	Mon, 14 Dec 2026 10:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244676;
	bh=UekcWuLjIo0+sfjl2Heke6iDs8Z6Xmf2RWJjsgx/5q8=;
	h=Date:From:Cc:Subject:References:In-Reply-To;
	b=OkTywTk9Y9cei6JyuHNmZjSGCZrnhlASkWFDbZ27o/OWZOhxbYrhdDXGETncoIkCw
	 kMlPVZZUVs6CqfaDJTTUzXbUdgL0aj9WxpLqVPRb177yIxrxF1MnjqY9HmPFdzdCZ+
	 g3OCAOny21Ky4yr2CYtggysaOUCli2t5RpMBdVtkiVuMlLxiyfwKgRixItlfLMdvTF
	 lJ/G4IFTfEgKlLgW5lbUt0TE3Lw+l2nJbRgfcLWn+KHdk6e2MU+zUQ+3G9toMeKJjD
	 UirEDYOp8yYzuHRs7z3K03AExcsogcqygqlry5CBuS9OoT7xIELh5cMbI89gAHHDH4
	 +8czUhM6qDrNQ==
Date: Mon, 14 Dec 2026 10:37:51 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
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
Message-ID: <20261214-naughty-bustard-of-elegance-cd59e1@sudeepholla>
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
