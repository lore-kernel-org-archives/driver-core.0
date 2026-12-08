Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744899;
	b=FRhzqvGciIL2JBGCgnkzjkqpYYM4SMWjUujLbU3ppc3UlP2AagSoJksrtjakF5lPOmyl
	 LOh9RD1bwAu42++zvRS2Aw3ilmckNOTR4EdvtgYekPOot0pOab2UwjmxDqdp45lIQYZ2w
	 tU9l64IcGl5RpaVknxNmUX+hjzEVajIKYW0KSRdEStoF2TxvpWAdB24av7WDeQwM/Br7N
	 ggw5x9o50Tc7sNJ7qM8+1Pf1SuE/IlBXZNezhAHqdxPBYfMpuTEOR/bxcT9tfmwtTnvdQ
	 X0AOzYcOwab1hGa3iEcv+cyhFWDRCysIkd3TXV2H0D/svfJERyByy3o7ZYQFhO6WRcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=WdRhqtm6uEs9DBjjC7IujVamhWrsjvmbyM1f0bw5pz0=;
	b=EAxv6jq9PPqjYYesUFZyNxB8sdk+0bZLHRSQJRtwAKlIZj9Azq5CFWU9jxKAIFaj+6R9
	 zPvjuQhsEc93NwMKVuPbHpZ/BfpyzkFjGxgQ7j1jL5Ob3PmE0zVmwc/5sGEW1WkhJNRx4
	 scR8wdE/AHj+80qigx67DgBkYdeoFf7Kwih2tdH43b8YDFIb9oN9itns7Lx10/ETcPwxl
	 IGMYGZ99D+TgyQCcgjGGbl5CgTmjEPS1HvQlH4M7svdkDNRsU/iXJMjWg6GySeQAYAQZY
	 2fQqAKDCzx4hgOsgSEXeQ3V84Wtw3Isa6jhVuj7y/MilWHVM5VEwVxG2kAHL1a7BIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZ4IF4XT;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CFC606A32F
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 15:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CFC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZ4IF4XT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796744899; x=1828280899;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=D2tJaPCH15UjZRS76iSQ0ujGAygq5d3Ac6dmaBmh+WY=;
  b=kZ4IF4XTNWB4sAeAJR6Ptcvikq8hEYwx2B/C2Cq1nGScGKTFZdBrmWVq
   j1RcXnv1yJ67mgjg6B1S6XuNh4nGP/1ND07RP7z9m5YBX0DiNr4hP2Gs9
   2ts4x1zAbeqc6iKsQJy264h1cX+KHZJpmdWgIH1aqHvfEwm4fC5rFJmhe
   TdP+6d3oh1DyAO+i49HzzLpastiz4mnJQH07XPXd6/T+Xa9mg0hQlEoLp
   /DX+sjU1Ry0nDf8LfZSDVVi0vLn+fJfI7JtdgrEJWfdr5iYZjCDWelC6S
   MRZksZvIxb17H6ozO1LcJpV/tKb3iP8Mfsl9fyXLLDUzuEGIfuJ2Df2zq
   A==;
X-CSE-ConnectionGUID: tok1PHHeTnyCe0XDaHuvOA==
X-CSE-MsgGUID: plUuVQr8TgWvlWpLidQ5HQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="65776"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="65776"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:48:19 -0800
X-CSE-ConnectionGUID: JR0HDJAcRWy3kllyDywmzg==
X-CSE-MsgGUID: yg2Rj0niSNy89J4at3Gqjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15019438"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 07:48:16 -0800
Date: Tue, 8 Dec 2026 17:48:13 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place
 devm_krealloc()
Message-ID: <axgmvbYslb72sFLL@ashevche-desk.local>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
 <axFVq1Fy8RH4T9wt@ashevche-desk.local>
 <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
 <axKEOJQmHug5dS3I@ashevche-desk.local>
 <axKHziVVY2-pWpoH@hovoldconsulting.com>
 <axKfToclbs9z5hb7@ashevche-desk.local>
 <axKhbvNS0lyuM6oN@ashevche-desk.local>
 <axK3MOd2_xpJeyMt@hovoldconsulting.com>
 <4fsileyl3ifnkqyqjnuiegreqsrnizuz6ysbocv3jpved73jnp@twp2fdbkj3g4>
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
In-Reply-To: <4fsileyl3ifnkqyqjnuiegreqsrnizuz6ysbocv3jpved73jnp@twp2fdbkj3g4>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 04:09:38PM +0100, Bartosz Golaszewski wrote:
> On Fri, Dec 04, 2026 at 01:50:56PM +0100, Johan Hovold wrote:
> > On Fri, Dec 04, 2026 at 01:18:06PM +0200, Andy Shevchenko wrote:
> > > On Fri, Dec 04, 2026 at 01:09:07PM +0200, Andy Shevchenko wrote:
> > > > On Fri, Dec 04, 2026 at 10:28:46AM +0100, Johan Hovold wrote:
> > > > > On Fri, Dec 04, 2026 at 11:13:28AM +0200, Andy Shevchenko wrote:

...

> > > > > > Doesn't matter. We should not lie to the users of the traces. If size was not
> > > > > > shrunk, it is not changed based on what the caller of krealloc() asked for.
> > > > > > If you want to add that to the trace, it should be an additional field or
> > > > > > so, not the lie. OTOH you can introduce memory shrinking support to krealloc()
> > > > > > but I have no idea what will be a perception of any of these approaches.
> > > > > 
> > > > > I believe krealloc() can shrink, unlike devm_krealloc().
> > > > 
> > > > Do we have a test case for that? Because as I read the __do_krealloc()
> > > > I see that *sometimes* (if some conditions happen)it might allocate a new
> > > > buffer with a smaller size.  kasan_krealloc() in all three cases returns
> > > > the same address back without any reallocation done.
> > > > 
> > > > Where am I wrong?
> > > 
> > > So, for krealloc() required alignment is hard coded to 1, so the only way to
> > > shrink is to use __GFP_THISNODE, but node is also hardcoded to NUMA_NO_NODE,
> > > so no, there is no way to shrink memory with krealloc().
> > > 
> > > Please, correct me, if I'm wrong.
> > 
> > You're right about reallocation, but it seems devm_krealloc() do fail to
> > honour __GFP_ZERO when shrinking.
> 
> You mean growing? IIUC it should zero memory *beyond* the old requested
> size when growing?
> 

> I can send a fix if that's what you mean.

But that should work. The question is about a corner case AFAIU, id est
when the new_size is smaller than the old size and we just return the same
pointer without zeroing the range between new_size and devres full size.

        if (total_new_size <= total_old_size)
		// here is the problem
                return ptr;

-- 
With Best Regards,
Andy Shevchenko


