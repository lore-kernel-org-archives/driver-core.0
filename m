Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642376;
	b=0/FGeyundTV8eEXW3OiGOmDNfG9Al/TfsiioEeJGxoNJKcxhMWEax/A5oXS/xBZGH0Ui
	 DwvqW/TJIyXsuo84sFQwQgJKX59rTVh3dCwpP9QYQFA89AaMp11J+yuLNjey20a8NdiSE
	 K1ospq1xrdSmcL7hzz49aHUFS7YB/QjwDz/SCXsmsYT//iTqERpMNtd0xzdetnVCqHSKa
	 HQKyyrJ8drg9Lcya53S/rHW4pwAsWkr0niz8MbcmV8HAYMeY6Xk9ehSl3mVdmUveGBUVf
	 F5w0DFAN0W6xcyz/WG5RsjUYvUQdFey+U5eUfWfXGnjBJdl1XYs1HqRtX4In71X54Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=NMnSQ24Z52H4vpYghIAA21L/5eA/DIqerzCC8pjcHhk=;
	b=Hjcnl0EKBo/jSc9ceolD6+r1Y4oD5h/LmQOaTp2dfiDlujfvenEMsGDpB3ldtfYpb+aP
	 kTzl3hAFLIy4QwbcACJzC0n6YY6jBAHXcyNFXLXR4yxV9XM6M8F7TCmDBlyHPadvBx6qK
	 lXHcC7qrcLNDkNZcbYd12vg4M4p/btMvKenvvLI91I0HmeJUKhqc88LsMP4OCscpjxmjT
	 GOWVA9DgRTI3VNJepXhdjXUSld+UrIWKr+kzvkKcaM5qCrVOmg9p1C161Kf1y85YzeEvl
	 TSjInYJVpcU+nW0mUf7Q+fwX3HLn6CVywORza0aXLUpOa/0bIrNC9qir4AxGLcAEKow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f8ssQbRh;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2762606A31D
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 11:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2762606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f8ssQbRh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796642376; x=1828178376;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NMnSQ24Z52H4vpYghIAA21L/5eA/DIqerzCC8pjcHhk=;
  b=f8ssQbRhzrOARKwwcsB8IvBD7EFmwBgCbZ39tu89gtqHwc0GmlCsTh+I
   PgqyVI3H449F5voiqO13WtF043mgeUkQMNOgAarHTvVviNKsTXmMjRl7z
   oc6Ffmb72xdClYR3l1rbL+pxNX+m+M006GQIBqSA5CU8uTCzVeP/mx7PH
   Txm8SrpYJ3+7ntGfoLqA09rnNlj3GqAo2cG82ri1Ytv+Usk2ABUZOoqOI
   wSa2N8lcPWma/nHoa5R4GI0novMFAKWb4bB8rIepTgVWuJYbdGVW2XNVE
   i5oV1QRMI4OuT8hBKB4qrqZatJbL+ogGHesqS/IrtQeqUWMPmr2fOV/3H
   w==;
X-CSE-ConnectionGUID: S0LbL5M5Qqm0DeBQ0IarVw==
X-CSE-MsgGUID: ix2AAMEPSui2/oWhurY+3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5559889"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5559889"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:19:35 -0800
X-CSE-ConnectionGUID: dKKsOaKiTO6XcchVWTxyxw==
X-CSE-MsgGUID: 2FHl+95tSJCAWHYnLqihyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14938089"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:19:32 -0800
Date: Mon, 7 Dec 2026 13:19:29 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: raffaele.tranfaglia@gmail.com
Cc: Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>
Subject: Re: [PATCH v4 2/3] regmap: mask values to val_bits on write
Message-ID: <axaWQUQqMdule_Pf@ashevche-desk.local>
References: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
 <20261206-regmap-kunit-val-bits-v4-2-b8b9bac69d9a@gmail.com>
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
In-Reply-To: <20261206-regmap-kunit-val-bits-v4-2-b8b9bac69d9a@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 12:28:08PM +0000, Raffaele Tranfaglia via B4 Relay wrote:
> 
> regmap_write() takes an unsigned int, also for regmaps with val_bits
> smaller than 32. What happens to the bits above val_bits depends on the
> bus and on the cache type:
> 
> - buses with a raw write() go through the value formatters, which drop
>   the bits that do not fit in the formatted value;
> - buses and users with only reg_write() get the value unmodified. Some
>   of them, like the SMBus backends of regmap-i2c, then return -EINVAL;
> - the cache may store a value that differs from the one written to the
>   device.
> 
> For example the adux1020 driver writes ~u16, which is promoted to int,
> to a 16-bit register. This works on I2C adapters and fails with -EINVAL
> on SMBus-only ones.
> 
> Mask the value to val_bits in _regmap_write(), before updating the
> cache, so that all buses and cache types behave the same. Do the same
> for the values cached by _regmap_multi_reg_write(), which does not use
> _regmap_write() on devices supporting multi register writes.
> 
> val_bits is documented as mandatory, but some users providing their own
> reg_read() and reg_write() leave it at 0, for example because their
> registers have different sizes. Do not mask values for these.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


