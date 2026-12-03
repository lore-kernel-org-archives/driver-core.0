Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298160;
	b=GIdQzrnUWk4PltnAqAhGvxT+Ii70oFqcmsQsm/94cOA31WKiZDc37pJqUC+jfuVHznZF
	 rRdvybMnqc+NEh0WnT8G/CYObipwxr0g75Oq6QmVkvisBpkAN7G1iTJBjSNzBhyPIIYLd
	 ItMqIzxpXJC578moQj/fodzYx6cDP5n13qWOFPpYxjvC5uGpBe4BoPy49izIvRVSYqF+E
	 BZwM6noRikRz7gKjv3bw5BRNhyjXhaDc63Y2HR4vKpUxUifqSwdR0cbvSSkVJKyXt0CuH
	 Y190wHDZdKwuTbQRV4HkBQjod1zsXMWUIgbmf5c+dkactIWzdAYsXFg52IKiUwrvZOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298160;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TLCftCRWWeliQF750+4bCuxcLxRwIIFyEovmsix+5Kg=;
	b=QaKw+1BsnMRVf6iRq8ewuewmU+K5hm216zvxY3pbgmiNzDJcxNZ7W0ooJQFjlMozKmle
	 1L328LGtRnOZKhefSCYJTF/19dCfGR9diTNYqvQfUSWK1ok3VCdM4tBhyeqeWO4tc148c
	 xj0wbbP1A8Wt2tC6AZJPyLEYedCDizEILMBJ4tnjzk/tn5BGFtPALAaZvGbqVH7p//5xm
	 wecAt43BzT0DhDo/ljl47ft8J9/fVmEoGrH55FbVO+augXCW+JfbnRuc8yslhuAeTafp2
	 /W19jksFpN6d1AVshptC7vdP5S44WUOpmowJKZFePra94RD6Nk5BM5wLjyrVNAu79Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jGQuuDdd;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6AB606A33C
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 11:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6AB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jGQuuDdd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796298160; x=1827834160;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TLCftCRWWeliQF750+4bCuxcLxRwIIFyEovmsix+5Kg=;
  b=jGQuuDddD0qbWBopS7+8q/V6n82VUZChj2siAb6nPeFPmGbsGcJNfnlb
   47Xu7bZBb2LAZUmFD+4XCBchZYxGlfaXkCTB5Ex34bVvNm1YlcR2axrma
   TPmGCRm/v99tVSy974t5qZGaC1GzCFodOb40tf2s8GPwAsmcOgW8h2PY3
   e/RcDC6hXSGTinChqMKF33Xl62Q1x2o+F2VNKGuuRlUTRCojYuBQT3ESE
   av4PDoqZPCBs9HT7yKjD9thTTxC91ahyIHikvohWcmsEj7k7DBoZ+nkcS
   6fA6SXZJqU0CmLZVHwTmLdDeTZbMRVMb8NBIFXudH8OtaM6j9Q+A7ksvf
   Q==;
X-CSE-ConnectionGUID: /E/pdfW1RZSSUBXMwEXOyQ==
X-CSE-MsgGUID: WWQSV9+OTemYR2fLTAGQ8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5270685"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5270685"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:42:39 -0800
X-CSE-ConnectionGUID: IXxXyWmDTg+aq5K6PTKjGw==
X-CSE-MsgGUID: 6aCAlpbhQRS4xdjE01ALyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13994941"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:42:38 -0800
Date: Thu, 3 Dec 2026 13:42:35 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place
 devm_krealloc()
Message-ID: <axFVq1Fy8RH4T9wt@ashevche-desk.local>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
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
In-Reply-To: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 08:57:04AM +0800, Eric Yun Lin Chiang wrote:
> When the new size still fits in the existing allocation,
> devm_krealloc() returns the old pointer without touching the node's
> debug info, so the node keeps the size of the original request.
> devres_log() and the devres_log tracepoint then report a stale size
> for the resource: a buffer grown in place from 1000 to 1500 bytes, or
> shrunk to 600 bytes, is still reported as 1000 bytes.

Do we really support shrinking for realloc() in kernel?
I am under the impression that we don't, so in such a case info should
not be updated. Please, check this and confirm.

> Commit f813ec9e84b4 ("devres: fix missing node debug info in
> devm_krealloc()") added the debug info for nodes newly allocated by
> devm_krealloc(); do the same on the in-place path, so the recorded
> size always matches the size the caller asked for.

...

>  	/*
>  	 * If new size is smaller or equal to the actual number of bytes
> -	 * allocated previously - just return the same pointer.
> +	 * allocated previously - just update the node's debug info and
> +	 * return the same pointer.
>  	 */
> -	if (total_new_size <= total_old_size)
> +	if (total_new_size <= total_old_size) {
> +		devres_set_node_dbginfo(&container_of(ptr, struct devres, data)->node,
> +					"devm_krealloc_release", new_size);
>  		return ptr;
> +	}

If I'm right, this patch is bogus.

-- 
With Best Regards,
Andy Shevchenko


