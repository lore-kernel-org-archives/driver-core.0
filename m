Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971327;
	b=PKoMov3SbiUyBZ3dfh0TUfp8C1kRaDtzc+U0S9133oGtL/22s1voZ8MkHja7HZMKD8at
	 a7kwAjQ+fJH2MbEewMHI4hRGOAtiL0TxXpndknhWaOz6aQxejBBKm+KUoFHP9QJCGWVOv
	 MyCH/HYA85BwAXWjxpLowmux6zD9ewbNTwIKgnJAFpdzBin7yPQOaOD9eVUMI6Ie8Z+9H
	 H4RCWFnHWADxdQpiFls4z5UDnKuRSSVoH9MP6XaBrUzEM/VjXf7El3HjxR5ySqlyPaixO
	 PX2f5jpsd50pfjJgSqtl5yc3QIFgmISv+MDHMsDi/oM9AQ4aNa9hkKu17Nsl1oQKMUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971327;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=fEGVf4dn0nk//bfjO1I6qUftSqh89MDfzVieTy910xU=;
	b=X1i7YjjDv31mqRs25qpdndCEmOsf8HwOz1Wcc0T5XNk4muM6xzAZpkHu7sxKYZfmq07t
	 gSSwyfM79Q9DsuBUSiHlasIdtq+8ovC/VKBKYQaOf014zclV1Vf3xCo+RqnhhiEooTO/W
	 +T88Dh/5ickx2f2+oLT5zJ9vKXmyK2vMKe0YAniHelLbF7QfjhwwiH1hjbW/Mxgq+vUsX
	 c6khZATOke7fsxQP9Ar7xhIoENuJFgEZH9JGYaENXhElbG62zu3PbSxHcBARiaNxbo3hz
	 cIpONjnuVwunwWJb9dT6UhyAKTaWz0r3X4mo9BU0DQVFhtmsVp2MDXyg/W+jEYdvKBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="oEQXf/cg";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE4A606A336
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 20:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE4A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oEQXf/cg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797971326; x=1829507326;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fEGVf4dn0nk//bfjO1I6qUftSqh89MDfzVieTy910xU=;
  b=oEQXf/cgGNZPEjGaNRA3ERY0e4Ky/4pseocpYiufWwrMG228+3te9kRv
   av2oOBppDKgHbDHzPaxtusAzqCTtFTfrOViJmbxpF1qYu5bi8+w1cyaFw
   oN8roox84/lRxk9dXWWJydkFmZgqycoj4B1x6x3MyhcpoSjAs68LInkf8
   Y6ZcBeR7f412oOXOQ/J3VpKyXc19Auoqvr8HD6E6LpqRlyro56wVZbwAh
   Max6mQEbue74xs8UyXieC9MtBmCEz9pVA8R7XXtniixtH43xqdoEZ+pN/
   MAje1I5exv08j5dPfoAcpQitNfg06fvyC+QJZzWvD3lAyTvyvp0OY0igj
   g==;
X-CSE-ConnectionGUID: YEZnBCgASiiAflrXbLfL9A==
X-CSE-MsgGUID: hWhjdnFURlSqCaANMKs1Ag==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7049481"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7049481"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 12:28:45 -0800
X-CSE-ConnectionGUID: f6Wyyf8oTyym7BDyyMLSkg==
X-CSE-MsgGUID: tD3EXO0iRu6RBBS9YtlEMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19214351"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.118])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 12:28:42 -0800
Date: Tue, 22 Dec 2026 22:28:40 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: development@redaril.me
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 1/2] drivers: core: platform: Add
 platform_get_match_data() helper
Message-ID: <ayrdeIHpYq38XTc2@ashevche-desk.local>
References: <20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me>
 <20261221-iio_rescale_platform_ids-v3-1-e4e6dc9f15b3@redaril.me>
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
In-Reply-To: <20261221-iio_rescale_platform_ids-v3-1-e4e6dc9f15b3@redaril.me>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 10:30:53PM +0100, Fabio Forni via B4 Relay wrote:
> 
> device_get_match_data() retrieves driver data through the device's
> fwnode. However, software nodes don't implement
> fwnode->device_get_match_data(), so for a platform device that is
> dynamically instantiated, device_get_match_data() is of no use.
> platform_get_device_id() can be used instead, but this doesn't make the
> driver code abstract enough.
> 
> Add the platform_get_match_data() helper, so that driver data can be
> retrieved from platform_device's fwnode *or* device_id as a fallback.
> Similar helpers exist for other subsystems, like
> spi_get_device_match_data() and i2c_get_match_data().

FWIW, this also makes sense for existing code that may be simplified
when this lands mainline.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Please, update documentation (see below).

...

> +/**
> + * platform_get_match_data - get match data from fwnode or device ID
> + * @pdev: platform device to get data of
> + *
> + * Get match data from fwnode if available, otherwise get match data
> + * from pdev's platform_device_id->driver_data. driver_data is
> + * cast into a void* pointer.

void* pointer --> constant void * pointer

> + * Return: match data, or NULL if no match data is available.

You also need to explain that if driver_data is 0, the call will return NULL
and hence this kind of driver_data values can't be distinguished from data not
found cases.

> + */

-- 
With Best Regards,
Andy Shevchenko


