Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814855;
	b=0qyEjuRWehUsb8zUTLuNmeLPP3pvpAfcsdozBDe6hHqe4G448QW4Hsr8O6sKZJai8uY7
	 WWU+ae13CAwY+JaUojo8xIoA8M/GSNJXm70haJ5QyEZ4Vr2lgiRyf5r/daNF2WW5BoNe6
	 Ts+7mgAWBrE9r/GHr5GFzEiRUpcy7ifGXyUhUUvtqQ86gT41P4os3c3sCVC0Gt3urPW71
	 4d9CQ8sahWbWQr1aWRh9NL8Z5SVAtKGLtEwH3Xdr8+7ffTuDuhe8MLilK0Nv9V5gY+h5n
	 H3+1sM++PnnSbkyy52d98khsf4Bpr0rtfLxbVK/oQQJg2b/IwyT6OfpPojfhj6s4NPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9NGPKXxUvhfKlPVBZi7wyRvoPR9nhTSKJi1xu9i7M1w=;
	b=j8wMuZgOYsa9Q7pvaIg/e34VZBcnWL12xxt26ucqPXJMlI2HOnlOa0YcUG15tFFYaiiv
	 TMjVR3LBsuuiQXxZvgYNgTXzn/cSSymvzv1StUDneAxZGmHsp8jIoUcOKVcoJkZaXCude
	 huZ9oAfErpRbBLLtOP8oXzriVW/JvxwJ/lBPAoofkPTUUoD+MgutLNGrI6V8z6jDRQdJ5
	 h+H+87UlrRV+tgEDRIc6uZitGOlB4Uk5evIk50weH7va+Va86tcLkuitdrB4YkVF2r9Hn
	 PcPsQQnbpj/OG46ga2CNv3ilO74tOf+2t36YtWPvdv8lEDfZelCpCLRdyhAcWecuMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qsk+HdlC;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4932606A31D
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 11:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4932606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qsk+HdlC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796814854; x=1828350854;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9NGPKXxUvhfKlPVBZi7wyRvoPR9nhTSKJi1xu9i7M1w=;
  b=Qsk+HdlC8fsL0X3T/jVg3KEl5A/GxFAE7TV6syjD6WzbmzZNIPKoYYrZ
   Z/5ur+vaXokfBXjhn9ByXqP8WK0tYl2+QAmAa1zDkc2hjO2/kSoAANpOu
   ttqTSsOJ8RRejQzgAJUgIgktgwgHW3K8NYRf2g9hEpqjb7COpRsPs8/Yr
   Xj3FOvyw4vIxIj87KBy1hURbEixnEl6xk4z0WSGqhF1ZqfCF01I/MubYO
   Gt5YqHmfwJcGU6fo4E4OhQLxszK9RWI8JGtiRp3niIKuIxQzcJ1zSGbv/
   vdweATbVdvXWr3SQu/pVuuSHdJVZq6Ip3ObVfr/XKXoAOzhRC9Q1p//s7
   A==;
X-CSE-ConnectionGUID: kCP+XPh3Sy2OXLFpc93cuA==
X-CSE-MsgGUID: irZkd0PqTTK5OXYXnf9Mew==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5764191"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5764191"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:14:14 -0800
X-CSE-ConnectionGUID: ZkcTvK4wRI2HP0754PpM8w==
X-CSE-MsgGUID: B40GhPLJRNeES6DKDlBy9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15843647"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:14:10 -0800
Date: Wed, 9 Dec 2026 13:14:07 +0200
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
Message-ID: <axk3_9xffzGkqBn_@ashevche-desk.local>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
 <axMDsQTXprYMTO7e@ashevche-desk.local>
 <axkeKlWUmWW3LOeC@red-moon>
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
In-Reply-To: <axkeKlWUmWW3LOeC@red-moon>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 10:23:54AM +0100, Lorenzo Pieralisi wrote:
> On Fri, Dec 04, 2026 at 08:17:21PM +0200, Andy Shevchenko wrote:
> > On Mon, Nov 30, 2026 at 09:54:37AM +0100, Lorenzo Pieralisi wrote:

...

> > > +#ifdef CONFIG_ACPI
> > > +static int arch_timer_mmio_map_gsi(struct platform_device *pdev, u32 gsi,
> > > +				   u32 flags, int *irq)
> > > +{
> > > +	int trigger, polarity, ret;
> > > +
> > > +	if (!gsi || *irq)
> > > +		return 0;
> > > +
> > > +	trigger = (flags & ACPI_GTDT_INTERRUPT_MODE) ? ACPI_EDGE_SENSITIVE
> > > +						     : ACPI_LEVEL_SENSITIVE;
> > > +	polarity = (flags & ACPI_GTDT_INTERRUPT_POLARITY) ? ACPI_ACTIVE_LOW
> > > +							  : ACPI_ACTIVE_HIGH;
> > > +
> > > +	ret = acpi_register_gsi(&pdev->dev, gsi, trigger, polarity);
> > > +	if (ret < 0)
> > > +		return ret;
> > > +
> > > +	*irq = ret;
> > > +
> > > +	return 0;
> > > +}
> > 
> > This is almost a dup of map_gt_gsi(). Can you deduplicate?
> 
> Do you mean make it global ? I can do that though it will require a
> !CONFIG_ACPI stub as well - not sure it will clean things up much.

Yes, make it available for your code and the existing users.

> First I'd like to know whether I should move the MMIO timer to the
> fwnode approach, which would remove the need for this GSI mapping
> completely in this compilation unit.

Okay, but if you still need it, make sure it's only a single implementation.

-- 
With Best Regards,
Andy Shevchenko


