Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408249;
	b=czbB7hO+UYVxHr9Y/3fGBBtb9ceG+y2K0Hq4JyVk1H8aA85ZFMHbABzqiT51hCoNSWuw
	 Dvj2BE3lU0uJAW7eC6Emo5qNmUwEg7/gXFLdH22MXwHE60muwltSGhlqXvjfbx2n6a53D
	 tbvDS+SGqoiKUO83hnecFQNRVdZ8+1Kuwq1S7UydMhxgIfzO2udhXYhuZGTvrdjAdH79M
	 bLoV/7J7SvCr9OCQBngYRwxmRbwX3N7bXK4fLqH2MEoRR2/h2N4bRzrznHx/luNqCxGMI
	 El1qy4L3E/JQs1a0KSd9USCuaPw7P3R7ZmpB489XQJixD/gxuJpBfYfHjWq3VuxbYlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408249;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=XoJ4U/PJrh9EOQuBEtMKAabIBMl7k11YSbX1QuwAllA=;
	b=C24QRh0HbjxB+wGxpJHwi7WoRJ6sbSkn1S15lPNvOe8P0JmuSqJbOWvRpMXQRx/w8bOh
	 5BeB5Pu7uBi5weeBM+bIpnjDId7XjVBcdxz0JV/5zepegFgGAnhddiH0UQ7w5AJzmI6Cy
	 TKzuyM3iG3Bej/IipYFQh52sPJw8UZ1RZ6SFf1JA5KTEF6xxSbV18Cc8rKTOyhgnYwdqF
	 l1WcONLUERCKEMMTNWQRYc663NNYgFwAKDPsJCj357ELdB1NN46pSQUCfFeo7rnCnE5gv
	 P8glKitB0J+djCzyqocjCk1Gz0a7jSQYAimCDB/nRSqd6jRIW1bXvLGu8ltpbhbmrjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mjs0Vu2p;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C08606A322
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C08606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mjs0Vu2p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408249; x=1827944249;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=XoJ4U/PJrh9EOQuBEtMKAabIBMl7k11YSbX1QuwAllA=;
  b=Mjs0Vu2ppWSWYKVgivIxZoCYblSDCEy0RdH0yMYp66p6Z8kFYlWb82HB
   EESNwKtri+hfBGkp45+Dd4bhulY4vUG1EgplBeLbmekyJ5KxVATADTRFb
   kSGGAxY8qmh7irtDOXblBC/GJuczjBlMxn2ZGMtbvV8hnAhAa0L1ko/uV
   acsJN67byUr0bT0gYzgP2+IgXzC3GAN3KlrYHUj3k+QNn38iXFzQUT+C0
   hi60AU8ynO6iMlMAWGKZk+VcwOhuaAAV6dmoWSgUrF/VyOZI8XTjEkyYV
   4jCaHoJUdN/rrfPOaWkJv/S/Zq+ysz9xM7/ABDB3XnNBPgvHdXZ3MrNj7
   A==;
X-CSE-ConnectionGUID: hm3lPH7MRoKa1X++wxZm6w==
X-CSE-MsgGUID: m0ugyvNrSjaltMIIhTx1+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5444415"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5444415"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:17:28 -0800
X-CSE-ConnectionGUID: 1e2JQ2LYScq6TxqiLXa+mQ==
X-CSE-MsgGUID: Z1Nu06WPQ2GUEMXotjHPLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14159720"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:17:23 -0800
Date: Fri, 4 Dec 2026 20:17:21 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Leo Yan <leo.yan@arm.com>,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Subject: Re: [PATCH RFC v2 5/9] clocksource/drivers/arm_arch_timer_mmio:
 Implement arch mem timer deferred probe
Message-ID: <axMDsQTXprYMTO7e@ashevche-desk.local>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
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
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 09:54:37AM +0100, Lorenzo Pieralisi wrote:
> Resolving the arch mem timer IRQ on ACPI systems might require
> two-steps if the IRQ is wired to an interrupt controller whose
> driver has not probed yet at the time the IRQ mapping is carried
> out through acpi_register_gsi(), which would result in an
> -EPROBE_DEFER return value that in turn should trigger a
> driver probe deferral.
> 
> Instead of trying to map an IRQ when the arch mem timer device is
> created, stash the GSIs number and flag values in the arch_timer_mem_frame
> data structure and use it at driver probe time to map the GSIs.
> 
> Add -EPROBE_DEFER handling to the arch mem timer driver so
> that it can cope with GSIs that are routed to interrupt controllers
> whose driver has not yet probed at the time acpi_register_gsi() is
> invoked.

...

> +#ifdef CONFIG_ACPI
> +static int arch_timer_mmio_map_gsi(struct platform_device *pdev, u32 gsi,
> +				   u32 flags, int *irq)
> +{
> +	int trigger, polarity, ret;
> +
> +	if (!gsi || *irq)
> +		return 0;
> +
> +	trigger = (flags & ACPI_GTDT_INTERRUPT_MODE) ? ACPI_EDGE_SENSITIVE
> +						     : ACPI_LEVEL_SENSITIVE;
> +	polarity = (flags & ACPI_GTDT_INTERRUPT_POLARITY) ? ACPI_ACTIVE_LOW
> +							  : ACPI_ACTIVE_HIGH;
> +
> +	ret = acpi_register_gsi(&pdev->dev, gsi, trigger, polarity);
> +	if (ret < 0)
> +		return ret;
> +
> +	*irq = ret;
> +
> +	return 0;
> +}

This is almost a dup of map_gt_gsi(). Can you deduplicate?

-- 
With Best Regards,
Andy Shevchenko


