Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394287;
	b=lDb8lpL6cL3A52BzDxjt5eE8jGb3Uu3vzbcWS9bi9nd26X2HAFCgdem/Y16sK8hGHqE1
	 g1zvmw71UJW81Q87hOvvsV8gT1N2aARwDhGsrxUEMjf8LlnxNAl3LWRqm+Bs9CXDwi6fz
	 2qkIVAxq4ubDPG370w8L7rn379qj3t8e5WUCsrQnXQ1sl9MSdggxODMKQch3ZvIq/00SN
	 p6gTJ5VHczt5nEb6xy5CVzy8i6idz2v1y1DzaFtCxBk/riwQ3rA/KVZxDsRGBpuFpSK7q
	 SPMqpyalsPvu37sFMXD7VRAsVfmFff9USLOMP8bsJjC0zeTvxSiejxuTNyLbcYSpCGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3xHVGlssRFbqIfxPzdW80lv8vUthbLPrQP4ewR+CA0k=;
	b=KjUc37PvdPHRkR9gGwE54xkE0GGQ5lL+3WttupbTjJtKvhXgsG7h6kofk+DxdTERhrCQ
	 b+Hxg8biEdrHTusvkRebTbQC/1BC7Xmpv7ejZvhtocrfdwbdmtEi0yc+/VYu32jqLENa1
	 u1XbL+FirXsc94gfakb+YpJHlbz6DMP1fS6amaN1ZkPN8gnSl+8uA2O2cbUA+KQmp/OW8
	 ntpjPasyuw4y6e5en4vzpNVytw5ZSahGale+IMydLnsOcXPRYc88dDTyGiSjWxYRShWru
	 Wnxw8VfDVZPRuHSHpihu1qMNdRCVDVKwf/Nla1lDHy6Z9K/EVseSUtKyx+qsPx+gfBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UBsxACv5;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76747606A322
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76747606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UBsxACv5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796394287; x=1827930287;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+64EeNmW63Q5YatPNatsB0J9S0WI/5NfbD3Fzk7mrA8=;
  b=UBsxACv5XpvV/5ot3n58+uq6WpVY7zzUnn0ma2ODb1EQ26guDreVe6aI
   woOXc9pcH2CQqD/sb7bi3epRYUKcmlGjt0EgiTcFNKKtZICbfDHJKhqte
   Dmnh3IAaxs4WE3hiD1g96MWArhpUZ7vUi7Iifo7/OEKGJOxMkl/2fLQWQ
   uJ/PAqrfF2uLqz2VNVzNw2T+ey6FLD7Zs2enHbjVI0J70bSxNtA9cus1k
   Q/8Z3Vlh79Z0Wv/aycy+Ydj29PRr7jG7XtDNtN9ZzwWLrfft4hnif5Y7b
   YtTNiGrx7GT2rSlcoEjwjnkn2EBfo32McWo+d02LSi+Oxs+mHYjnUwDkH
   w==;
X-CSE-ConnectionGUID: tKAf/ChTRL6VEFgBQIJZiw==
X-CSE-MsgGUID: kM/TUAQrToe2Mmb+lm63yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="131047"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="131047"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:24:45 -0800
X-CSE-ConnectionGUID: BYuwJ4b5SO+fA0iEVW6cLQ==
X-CSE-MsgGUID: mAGARILnSoGtWGH2v8yUQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14255311"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:24:43 -0800
Date: Fri, 4 Dec 2026 16:24:41 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Johan Hovold <johan@kernel.org>
Cc: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place
 devm_krealloc()
Message-ID: <axLNKbIEJ5Hj8q1Y@ashevche-desk.local>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
 <axFVq1Fy8RH4T9wt@ashevche-desk.local>
 <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
 <axKEOJQmHug5dS3I@ashevche-desk.local>
 <axKHziVVY2-pWpoH@hovoldconsulting.com>
 <axKfToclbs9z5hb7@ashevche-desk.local>
 <axKhbvNS0lyuM6oN@ashevche-desk.local>
 <axK3MOd2_xpJeyMt@hovoldconsulting.com>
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
In-Reply-To: <axK3MOd2_xpJeyMt@hovoldconsulting.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 01:50:56PM +0100, Johan Hovold wrote:
> On Fri, Dec 04, 2026 at 01:18:06PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 04, 2026 at 01:09:07PM +0200, Andy Shevchenko wrote:
> > > On Fri, Dec 04, 2026 at 10:28:46AM +0100, Johan Hovold wrote:
> > > > On Fri, Dec 04, 2026 at 11:13:28AM +0200, Andy Shevchenko wrote:

...

> > > > > Doesn't matter. We should not lie to the users of the traces. If size was not
> > > > > shrunk, it is not changed based on what the caller of krealloc() asked for.
> > > > > If you want to add that to the trace, it should be an additional field or
> > > > > so, not the lie. OTOH you can introduce memory shrinking support to krealloc()
> > > > > but I have no idea what will be a perception of any of these approaches.

> > > > I believe krealloc() can shrink, unlike devm_krealloc().
> > > 
> > > Do we have a test case for that? Because as I read the __do_krealloc()
> > > I see that *sometimes* (if some conditions happen)it might allocate a new
> > > buffer with a smaller size.  kasan_krealloc() in all three cases returns
> > > the same address back without any reallocation done.
> > > 
> > > Where am I wrong?
> > 
> > So, for krealloc() required alignment is hard coded to 1, so the only way to
> > shrink is to use __GFP_THISNODE, but node is also hardcoded to NUMA_NO_NODE,
> > so no, there is no way to shrink memory with krealloc().
> > 
> > Please, correct me, if I'm wrong.
> 
> You're right about reallocation, but it seems devm_krealloc() do fail to
> honour __GFP_ZERO when shrinking.

It might be true. Bart, who is the author of devm variant, if I'm not mistaken,
is already in the Cc list to comment.

-- 
With Best Regards,
Andy Shevchenko


