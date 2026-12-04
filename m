Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409484;
	b=ai+S6seoMi4+2tvuzLhULU6h+TxQXLoUG2nShxPWXAM7SzhBYrpqbLAqA03R0h+EpoAx
	 QlXofgNmx0scvEfDHb8QlxapqLWWJn6YABy7ZyfrIc8NA3LAhHg7o6uTJlSS3XaZTuy0J
	 t2SpFONdnzogGsi4oZKItIVg+MmqVtVPRgr6GEDCfNh04YeXEjTX5Y8Kor7Ia3oMkGMEa
	 ThwTWtohs0X2PffVN6szFZonLmo++vmp+reqEberE3XK0N9giTAGCMWO4MDqJzM99e4iy
	 pEWHrjrh6wOM2ZgSSLYbxBZgOCYYaxaqwF3Uq51LXP47adgoJ+7s73+mwShz5hocp6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409484;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=3f3DWu+kBjRhBUeL3DmNVIkXDTU6J9nubbFkrSNugQQ=;
	b=mPlaqCS0aeTZvRnWQNcS8ULuWGgviFOkVBg1eKNtElW9vQ63UerFsU871QkOYvB01pTW
	 R+b7hC0OqLm1iPmZSJd8Wr8rKNUmIDEmczyl+HiYdexEs0G7kIlzjWuzA2gdP7sbVH2US
	 FyLQYuCNW9nBpmMoK5vgn9reGg/Y3d10XTvKEuy+n8hdmV/3coeSie05Tby40fS4wtB1w
	 93+Ur6FwhDbF06pr/tzVUKOuYIfWiraN3kg5BqU1H62NPgY+/MhXbW8xqxmbenM9EIGDj
	 Zb0d1HbWne+ItcwLiCFZKd33QrkzvauML6uPSnpQzvXWsU4q1UZLDZpvOo56dG4N8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QIQH+j/9";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC757606A32C
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC757606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QIQH+j/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409483; x=1827945483;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=3f3DWu+kBjRhBUeL3DmNVIkXDTU6J9nubbFkrSNugQQ=;
  b=QIQH+j/9fGLK83XP2FDTUmfft6luvnL3ssfNhGRPmlKRcFEgclaWdVyI
   mjNBc5DfJV06xOiUzzM/rKtr4QJSGPY0+zeYILcUB+ouuuw9rAQLYRXSX
   fbemIpE5e7DVpZdJCm1TEzjkeP6R6QkxAzoHYOeKiAmVqoAa+DAnFi/KM
   D3cxhmLM3JzPO/SmkIJoXwTIj+1sRoDnYKquRUxZssQWh06s+vdBiC3EZ
   UWi95cm+z2OReNH8b+KoRC8+G01HVgBMcvRvsQAdNgcLT6QJcBLIHXdIb
   TP7bzPzVc4tgk+ma+UD3BygnjznK4kOCwwY7a619IlpveviMt7IiC2ToK
   A==;
X-CSE-ConnectionGUID: +tvFO9BHTlOBMV/ZTfnxPQ==
X-CSE-MsgGUID: Az48+yusTCys2tjsZj+V6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5304951"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5304951"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:38:03 -0800
X-CSE-ConnectionGUID: 2a6z4CCyQrStTqMfO9HClQ==
X-CSE-MsgGUID: mpMUwJHiR8COd3xrrdryqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14713385"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:37:59 -0800
Date: Fri, 4 Dec 2026 20:37:56 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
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
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
Message-ID: <axMIhPa77FGt1eA-@ashevche-desk.local>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
 <axMB-AftnQYL0-e6@ashevche-desk.local>
 <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0gF8kUmdECNfvQNqr0sy3i=+rvEXr14LQz4eC=n-PLZYg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 07:21:05PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Fri, Dec 4, 2026 at 7:10 PM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> > On Mon, Nov 30, 2026 at 09:54:34AM +0100, Lorenzo Pieralisi wrote:

...

> > > +struct acpi_static_irq {
> > > +     u32 gsi;
> > > +     u8 trigger;
> > > +     u8 polarity;
> > > +     const char *name;
> > > +};
> >
> > I see a big potential of reusing this data type elsewhere in the kernel. Can we
> > have it somewhere in acpi.h or close enough and name like struct acpi_gsi?
> 
> It is defined in acpi.h AFAICS.

Oh, Friday — time for relaxation :-) Too much of the patches lately to look at.

> I like your suggestion for the name change though.

-- 
With Best Regards,
Andy Shevchenko


