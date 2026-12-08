Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745449;
	b=UwE38C8O6fm/obiiXHQ08SC0whMR1pn23kbh9Ru0df6Fzn7LnBLsYjvoK9EGH1T4C8kH
	 jKLjG9KiWTLQ2BKnXBqtX6N9rnTOYc8wdG4BpvzxMRLumtmCeu7mDczn/vOQgZZRHxl0z
	 lVY75pRYZoi0Xogb3jAFYMBL2Hc9ceuh8epYxk3Do8aDir4aVJVqpzoiVViM3PVo1fO2X
	 lU5JEYQzB2Za3LXBqkjkr2kqyJa3A5sU5kREuTQAOkAN3qe+yVfcWrme22TNiFdL6JnP+
	 9jt2ZyPVLxmdxnf0T2cuRUERnYde/MHduygmrPCKdH4kV+1vPvBm9jUqqob8ehN3PXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745449;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=b+H/+P7IgeJn4xuxNWjvuml7K/2u20vbmVmo5kAdmh0=;
	b=XLzQBIf+HAqNvoTuh25sPAkfVUs8ruUHWhmI77ngNx26t2uyhLmRp09a9DqrZKGDoyDf
	 /c5531j5LervxpGAM//5y5RBmc8NKMKgMkq5fsF/FLtsyYupONsYuT9Vss4Ne4lxVI+k1
	 mOEMzajTo7MThuzVtNc7gypUV0hsZeNGHBQSkZVgPfu9pKmKsjTR5fE7v3eK5QS2x6ymP
	 40X4F8KFAafDY4Z3+cQwPCRIfkHQWHuTwpIuyWyGp155m9ml1aPWmxzoFf635rajO89xN
	 Taf9SCF9Ng8TwU6DdHExLBthforD1AlLDPpk2NJ+YMXg2TavJ2viIAsMoKpHPpkR7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ikCf7YsC;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA9B606A32F
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 15:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA9B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ikCf7YsC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796745449; x=1828281449;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=b+H/+P7IgeJn4xuxNWjvuml7K/2u20vbmVmo5kAdmh0=;
  b=ikCf7YsC8LdkK6SfqmEI6DCE381Cc7bl8ADrUKGhLf09+e9zkIAhj+xp
   iKTcqk5yhTw7Sl49XWzPiU9MY3rHKg8guE0lFRUdXoMTj4TWMVgoaW+tL
   jufmux9nZc8gFhMPjqmrPlFe5PFhVJws77dYmULX94IF//pFDpmjuRRUq
   fDPBo57ux/HaeYNF6gV2iXE+nO8WJrUuIc6InGF+2XYPOU0smBK3ByYk0
   H0fHWtPFX/N8UXBB10R4fbdICOfO6V/617a0rDz+4qx/27jWlPi4cJnLO
   GAJRqoHg7habSIQcIxHKlTnfJIjL6GDe+9splv91CjQ7zEouaaEUQnv/v
   A==;
X-CSE-ConnectionGUID: tUbUEbblQgaIH2Z8zSqH6Q==
X-CSE-MsgGUID: vcpIa2M0SOiPKT+D64HL9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5632075"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5632075"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:57:29 -0800
X-CSE-ConnectionGUID: 8T6VGHIDRbiPKh8/VIEzTg==
X-CSE-MsgGUID: ROCw8xxIRk6i2O+1cwflAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14782968"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:57:26 -0800
Date: Tue, 8 Dec 2026 17:57:23 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Johan Hovold <johan@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place
 devm_krealloc()
Message-ID: <axgo4z6mcDnAG1G8@ashevche-desk.local>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
 <axFVq1Fy8RH4T9wt@ashevche-desk.local>
 <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
 <axKEOJQmHug5dS3I@ashevche-desk.local>
 <axKHziVVY2-pWpoH@hovoldconsulting.com>
 <axKfToclbs9z5hb7@ashevche-desk.local>
 <axKhbvNS0lyuM6oN@ashevche-desk.local>
 <axK3MOd2_xpJeyMt@hovoldconsulting.com>
 <4fsileyl3ifnkqyqjnuiegreqsrnizuz6ysbocv3jpved73jnp@twp2fdbkj3g4>
 <axgl530fcnfts3la@hovoldconsulting.com>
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
In-Reply-To: <axgl530fcnfts3la@hovoldconsulting.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 04:44:39PM +0100, Johan Hovold wrote:
> On Tue, Dec 08, 2026 at 04:09:38PM +0100, Bartosz Golaszewski wrote:
> > On Fri, Dec 04, 2026 at 01:50:56PM +0100, Johan Hovold wrote:

...

> > You mean growing? IIUC it should zero memory *beyond* the old requested
> > size when growing?
> 
> I assume devm_krealloc() handles that when growing already?

Yes. It calls alloc_dr() which calls kmalloc_node_track_caller() and moreover
alloc_dr() implies __GFP_ZERO for the data part of allocation (even without
that flag it will zero the memory chunk).

> And I meant shrinking, it looks like krealloc() clears out the rest of
> the bucket when shrinking with __GFP_ZERO.

I believe you refer to the code in mm/slub.c

        /* Zero out spare memory. */
        if (want_init_on_alloc(flags)) {
                kasan_disable_current();
                if (orig_size && orig_size < new_size)
                        memset(kasan_reset_tag(p) + orig_size, 0, new_size - orig_size);
                else
                        memset(kasan_reset_tag(p) + new_size, 0, ks - new_size);
                kasan_enable_current();
        }

-- 
With Best Regards,
Andy Shevchenko


