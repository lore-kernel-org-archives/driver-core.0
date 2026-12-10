Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910034;
	b=V8OzBlC7QlP4IlAMznsHo+qP0UPp7fvwnP5JmUeUbbSP7Qipu2ppUs6kG6WDoWEeUTz0
	 MsG7lsjVU1gG9fiy5LcwMAWEbpX4Sm3LfVa5uCQp4rCqVVaVA3o2mrJbdE8qQnf/V729Y
	 Vbb45prqoTxdagVlpQ7X4vSEo116c1dAYvItL7nf+c3NDHAdGs3JqDwjnLo3Ueh5deVHb
	 GVMfFa4hA4MTnPI/ZGpmFGaiqBfwOyUYSMZh5Cb2eCM0xkHQLiVye46totYGfWt53h7HE
	 lKCZqtLXdOEKwgUw9VzbUYtraLIjq1CrUwRpZVpjyA5eUkvX0yj4RdRfOTFCZSMWeGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910034;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Q7BdDHd58lzXKkRGRerO3FgQsFQGbT/Y+pDI7VigwXQ=;
	b=zzZva6uaCPxYexfKVVxpwcLwM/FHrqWqLXz7n5tIUKat5Oz6B4ukpApC3nUzRndn3nBj
	 n6yExfaoHBSaUp4cOELhvgwQgZBW7GxwhuPB6Kpc/jPt8F4AuoY5MvyZtFI/qq3wv3rwu
	 r1YzMbPiEbBUrvAafSdfjiCHOrxjkLA1NWtUyfI7c3R7XxpgbjZef0Sk6Qw+dDNcEi0Ht
	 2IBtcbB95/0X7gtayY3+HgZtCfNf62M5gpUko1O33muUNqd7Rdb/csnqCxmzQl9+lAC1N
	 qWXplFlaUve2nuA8C24LgWO+LkdCmfC3yWLCcM6AfTQF1FI5sFHB5XaPvDWH/3PKjVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ai7DDKyl;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D232E606A31A
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 13:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D232E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ai7DDKyl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796910033; x=1828446033;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Q7BdDHd58lzXKkRGRerO3FgQsFQGbT/Y+pDI7VigwXQ=;
  b=Ai7DDKyls5KVzFYyEJv7E/leMGxDK0eTNeh63KS7CtHGx06g8S3w9J5U
   YMEWcYJ9qJxpltetdZvBfL1mA+mWM0ESXgy3eKoseTgjclthEa+SvTz5L
   K6ueW+MblHPsmxM662SnLfUKpeTq9NLm59rEaBhjVlmMX3G3bjAu7DQic
   OLgKMVR3Y5bDJ5XSCFHLAbl6witfNYezNRwpsvj8tHEenbsdrFr4AY/7p
   jEby+oDo4mwuL+/O3n+lVCMRTMP/1LU1af1C/Lxt4+R7r5vyM5KiSF/iW
   m364TZ8n8+OdxBtISLChj01Y7j7Px/lKdgFBmiPY07v2pAAYa8EHwhdR4
   A==;
X-CSE-ConnectionGUID: hTnmDSbSSym7tWHMZByvjQ==
X-CSE-MsgGUID: CGZpWe1zQ46Lk+87KKPL8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5780662"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5780662"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:40:33 -0800
X-CSE-ConnectionGUID: qyd9C19FTna24NwYxbhgsw==
X-CSE-MsgGUID: +dDyR+Y4RgqnDMr5e7iD5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15611358"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:40:31 -0800
Date: Thu, 10 Dec 2026 15:40:29 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev
Subject: Re: [PATCH] devres: honor __GFP_ZERO in devm_krealloc()
Message-ID: <axqrzU2Tx673dN1Q@ashevche-desk.local>
References: <20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com>
 <DNGN8E08CQGE.1CA6MRPRCFDCI@kernel.org>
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
In-Reply-To: <DNGN8E08CQGE.1CA6MRPRCFDCI@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 01:58:16AM +0100, Danilo Krummrich wrote:
> On Wed Dec 9, 2026 at 4:51 PM CET, Bartosz Golaszewski wrote:

...

> There have been quite some follow-up fixes since then messing with kasan tags,
> etc. (see __do_krealloc()), none of that is really straightforward.
> 
> It's quite unfortunate that implementing devm_krealloc() on top of krealloc()
> isn't straightforward either, due to the node update that is required.
> 
> There are a few options to make this work that came to my mind, but they all
> seem rather undesirable:
> 
>   1. Bring back __krealloc(), which was removed in commit 1c948715a159 ("mm:
>      remove __krealloc"), which leaves freeing the old allocation (if any) to
>      the user.
> 
>      It was removed because the last user went away, but I personally find it
>      rather abusable.

But __do_krealloc() doesn't free memory. The user(s) of it does.

>   2. Separate the "payload" allocation from the allocation for the devres node,
>      this way we wouldn't need to bother reimplementing krealloc().
> 
>      However, this is inacceptable, as it would require the same indirection for
>      devm_kmalloc() to remain compatible.

...if somebody really wants to rebuild the whole architecture of the devm*alloc...

>   3. Always reallocate, even when shrinking, with the obvious downside.

This makes sense only if we pass the page size boundary (or rather switching
slabs) either direction. Otherwise there is nothing to do except optional zeroing.

-- 
With Best Regards,
Andy Shevchenko


