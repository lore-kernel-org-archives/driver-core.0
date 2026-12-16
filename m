Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385262;
	b=DjhTSOc8Li8G0Ds2AotumgRNOKq0l5tRJ2rXEKVLoRfZkIvJK596PFTjkfeZ1BJmNmTI
	 BYZMQ/HiRekNVohvOJJ6PfW/55mxxXmGDRgPrZHhthMInxL2TOqqZdalDmfLIHpY8Fehz
	 2iKdXWOVnPlUIcphtnaebbNnaNjr3aX1pIAMB33mN+XdXpeHwtr+TnASDO6tSaHRmABE3
	 VX6LGRuV/xamgoRxUeA4u51s4lo+6ESudcmDB7KZyHW4jXPBPiO7iJ6njxG0VDcQeZQsX
	 SKzqUnkJC28moE7I0sI1AWQYVBog8hoiQSvGWi4lUTDQHpuRGO1J+5ogo+m11lb5DqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385262;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=L7E6ja9e+PwOcMxm7H1wuMSQeVJrGoPD0BXa5CHb4VI=;
	b=sZgTdGyzVi8+yEtoghDGgCyIhiMkGRA1QA8jbxPONBYlrq6Ntzre+Sm3ZNxCLQRH6LO6
	 uTnZu+BYwcDr/FrWQeWkSIelVHoTfWVMKEs5xN1heEiNf+c6RocYv4hV9VOzcqmnxKU25
	 fz62FUQdGavJn0beC77rvx8rOCsKUWNwFPEKIQwxthY9WGKpknINyRQ29Hd+SdYtEOuDA
	 tLgVS0hlnPCi5EZyXr29yO3m/Pz1b+xiVIm4A5a9iLsghOp3m24sHNjIPqHBhBMR77C8v
	 QSEWPYKWYGLPH0IOaAP6wPk5aSfvoL3K8oOMqariyza/xCQwQHafl/+9bfmcc2pcbgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5GBb8k2;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C566606A31D
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 01:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C566606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5GBb8k2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797385262; x=1828921262;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=L7E6ja9e+PwOcMxm7H1wuMSQeVJrGoPD0BXa5CHb4VI=;
  b=P5GBb8k25yzv+HffW9qnIqKjjnwf+0MD9McW7ECrsEcYRDl+QIEsiuUM
   NtgC+Gni3mUYEmXLG8D9WtH+AYO5+jg9ZCDG4Vvy/cOtu1IyGVfYvsCHT
   4K1Qvfxtm+ltSCFUXfxm2hePHUzDotPl/r2/hEX5LMaBMa4ugOxCX2/fv
   BpfXOlgaMx0i1ng6q+eqHOUjKLmFlmzasx9pEcfjVOhNqbQ2qSECinPXN
   1kFO3IgFK0VBhFl2v8bK8MhWC8KMPuabXZYEO7LzfBh0wPl87dd03YUwz
   g/73M280JKv5VK1ZgIefh55/S567gYgPEbH21/0uiflA32Utr6jkHarK0
   g==;
X-CSE-ConnectionGUID: fKM2wxJMQtaIJ1zKhG4fMQ==
X-CSE-MsgGUID: 64uqiUfSRjKwkQkR9pZ2RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6483759"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6483759"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:40:49 -0800
X-CSE-ConnectionGUID: rBRSUS3PTU+pvJYmE/nRdw==
X-CSE-MsgGUID: Ao+18YhYROeOJP61Qh3tTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17024387"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:40:47 -0800
Date: Wed, 16 Dec 2026 03:40:44 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev
Subject: Re: [PATCH] devres: honor __GFP_ZERO in devm_krealloc()
Message-ID: <ayHsHKWuMF9Uq136@ashevche-desk.local>
References: <20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com>
 <DNGN8E08CQGE.1CA6MRPRCFDCI@kernel.org>
 <axqrzU2Tx673dN1Q@ashevche-desk.local>
 <DNH4OG3IJSCS.3A2ER55A8ROGG@kernel.org>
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
In-Reply-To: <DNH4OG3IJSCS.3A2ER55A8ROGG@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 03:38:33PM +0100, Danilo Krummrich wrote:
> On Thu Dec 10, 2026 at 2:40 PM CET, Andy Shevchenko wrote:
> > On Thu, Dec 10, 2026 at 01:58:16AM +0100, Danilo Krummrich wrote:
> >> On Wed Dec 9, 2026 at 4:51 PM CET, Bartosz Golaszewski wrote:

...

> >> There have been quite some follow-up fixes since then messing with kasan tags,
> >> etc. (see __do_krealloc()), none of that is really straightforward.
> >> 
> >> It's quite unfortunate that implementing devm_krealloc() on top of krealloc()
> >> isn't straightforward either, due to the node update that is required.
> >> 
> >> There are a few options to make this work that came to my mind, but they all
> >> seem rather undesirable:
> >> 
> >>   1. Bring back __krealloc(), which was removed in commit 1c948715a159 ("mm:
> >>      remove __krealloc"), which leaves freeing the old allocation (if any) to
> >>      the user.
> >> 
> >>      It was removed because the last user went away, but I personally find it
> >>      rather abusable.
> >
> > But __do_krealloc() doesn't free memory. The user(s) of it does.
> 
> Yes, this is exactly what we want: devm_krealloc() would use __krealloc(), and,
> if necessary, replace the node and then free the old allocation.
> 
> >>   3. Always reallocate, even when shrinking, with the obvious downside.
> >
> > This makes sense only if we pass the page size boundary (or rather switching
> > slabs) either direction. Otherwise there is nothing to do except optional zeroing.
> 
> There is also the KASAN bookkeeping. Even when the allocation stays in the same
> bucket, accessing memory beyond the new requested size is an out-of-bounds bug.
> 
> krealloc() updates the KASAN bounds in that case, whereas devm_krealloc() does
> not.

True.

> Being able to use krealloc() (or __krealloc()) to implement devm_krealloc() is
> therefore desirable.

So, the bottom line is the best fix for this and other potential issues is just
to move devm_krealloc() to use one of the existing *krealloc() implementations.


-- 
With Best Regards,
Andy Shevchenko


