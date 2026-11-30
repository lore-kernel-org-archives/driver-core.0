Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038762;
	b=jzP/0/MyHidhJ24xYFDKgye8dYJ5dr5XmRGSAAD6MOhY4mp3PfXVsvP21Peki9ueZu9I
	 CLxX2ieO27Mi31hw2RbnVkQbVC66iYwhgKTEIfw9dOELSuBJxlQzZNYgxhLjYq4y/8p2e
	 /x32j3jkSBvpECz2smR/FQO5A9auSNEe8W0UvRTn5gtnIvR+Lz1f8knU0Ii5CCp3gHby0
	 X2mEGGBxogVd7hH2v7wvPKRLhg1mx6bOvpJD5hB/GYz3tDpScy7CgbvAuCZhGkz4OGbUC
	 WbSUBhDLC8OYBsy0X6XmfGzUEX1mgNectnkydM9BBnywUhtUBQ+oNCWYM0Kt5o31iYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=CABivmu3soFV3TsqjYea9rPMlHF79xU1pfiOb9lnQvQ=;
	b=W6TJ0YMyW4SsR9gnE4o7CWVTbhHwbp2oUwa6wC+Yu4ypgE3WGoW8GkkgehqEK+xTT7jo
	 1JYQBor1C80/ZEfqFLWsYeLZHdQnPAOeiuPuNxfFyLaQoatpfg+uxeCZxRePXGv4WIpXR
	 09a/ds5mtyVLtKHE/ngj95mwbJ93ezksxtV0X/SNv+jo3lvyxRXd3+Lh4NUcYxfmWDCmo
	 R6D55bDp68QjQe5DKFYzN1kfrDwNAPfm5E5nT6WYGkGxIesUXXmuyn3Zz659M8B0FOk42
	 SUbSRXHsmnqOPpHMbIooxGUd1BGdUiS0vAxlFJ/bOl1hW+PfOllvB8rE5t4iYks0gvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OPjxnfjy;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDFA606A320
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 11:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDFA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OPjxnfjy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796038763; x=1827574763;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CABivmu3soFV3TsqjYea9rPMlHF79xU1pfiOb9lnQvQ=;
  b=OPjxnfjy/mlWSjX1/SOewxK/MlQLFfyRKUtGjO3JhumxRWkkJt8pJHBy
   7C/u8lizHazEDiUawsG7vhI41frOd8Tz/OQKHkjJj6keg+zU/e4hoFIz+
   abZALEGmy2dMiyg5TWE+renJkFpRlJAadq9ZHx3tvliCOhFeCPpuS1now
   5qp5Tgsi579iXtmISEiUmOyEpfkPpZr8UYQCyAGML+lyzyikV5jnbOKmK
   CTLlV9dLfcixXnLJ/JeSjJXt8WqtqdIpFYxwPfEwDpw4AVSlMXQvz2dYp
   JZoZYkf2cjrsJpZPYnMh9H7UipjJ+scjHyPx9TP10PqnoDiFbexh73ZDV
   A==;
X-CSE-ConnectionGUID: 7Hs0/02TSiCv8nK5YvnyTw==
X-CSE-MsgGUID: HT+DzZxbRXaW00RKGqfuJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4797140"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4797140"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:39:13 -0800
X-CSE-ConnectionGUID: s9vf+PlhQvKX3hfWbTL3aw==
X-CSE-MsgGUID: J6o2piwRQJe9sw29P/d2LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12907609"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:39:09 -0800
Date: Mon, 30 Nov 2026 13:39:06 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Fabio Forni <development@redaril.me>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Fabio Forni via B4 Relay <devnull+development.redaril.me@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: afe: iio-rescale: Add platform IDs
Message-ID: <aw1gWga7AlYesNXa@ashevche-desk.local>
References: <20261128-iio_rescale_platform_ids-v2-0-4c35f16c4f77@redaril.me>
 <20261128-iio_rescale_platform_ids-v2-2-4c35f16c4f77@redaril.me>
 <20261128003010.6b36fa7b@jic23-hlaptop>
 <bad51b29-1bf5-4603-ab63-bdcacc7ffd06@redaril.me>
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
In-Reply-To: <bad51b29-1bf5-4603-ab63-bdcacc7ffd06@redaril.me>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Nov 28, 2026 at 10:21:25AM +0100, Fabio Forni wrote:
> On 28/11/26 01:30, Jonathan Cameron wrote:
> > On Sat, 28 Nov 2026 00:22:10 +0100
> > Fabio Forni via B4 Relay <devnull+development.redaril.me@kernel.org> wrote:

...

> > I don't mind on that bit, but use a few more lines to make it easier
> > to add additional fields in future and generally make it easier to read.
> 
> Will do, but to be honest I always have a hard time syncing with
> maintainers' own style.

As a maintainer and contributor I fell your pain as  I have the same issue.

> Why isn't clang-format style simply agreed upon and enforced?

Because it doesn't fit all? At least I do not like some of the clang-format
style decisions.

> Automatic formatting would reduce cognitive effort, and chances to argue :)

Much more for bikeshedding.

> I think Go and the Black formatter for Python did the right job on that matter: one
> style, no questions.

Propose the change to the documentation, and see what will happen.
I will be one of the first to against this.

Also note:
Documentation/dev-tools/clang-format.rst
Documentation/process/4.Coding.rst:61:Note that you can also use the ``clang-format`` tool to help you with
Documentation/process/coding-style.rst:721: ...seems like the same Note as above...
Documentation/process/generated-content.rst:30

-- 
With Best Regards,
Andy Shevchenko


