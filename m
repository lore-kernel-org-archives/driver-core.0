Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660989;
	b=ivYnxfmckHptZKgNpjTUyfTNm0GWGE7yiM1PaPEuIGoij3YlnCptixaVmwrI2uA8ZfTT
	 LqrBofjEmtHGbFJ9w+gKZ5yWh7UJXjBDQXvJA3eOXMYg6cnT//fo9diLqWA7avBQRlfCB
	 ggG+WQhPlgOHH3/vd+KBT1/d327+FftgKhxzg/DqHbUUhdco8IYbuWyRo1DP6hanAwVIi
	 Nd5tFzYIhMvNI/iPvx2Mv3w0rDK0ntpaywqWUqqvJY4O/RV8hPLa1V6w6lQgO13qMiSBP
	 q6KC7N9ReSjn669a+LBb/ywPRhhZZUNisdZ5eTYx6k0sFkGi2+p+1J64vw3ZBTRj84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660989;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=6l6HdgzdEtQMxVnl9SmhNbe28RmAvg2jfNg9f+llNfM=;
	b=rAOJ/F+rLfcf+X+HsNiVhFwFkROuD3eim+JUBnRUUl3Q0DXfZeTiR41UX/Au2BRifd8J
	 ItRlOigGJC9rPWApfeY32O4FvI8kr2AKzW9lrSX+R61V/YVbObsjY5ZkZ6ujgkAWlAQvL
	 5FECnMAnmLKS9k2SULk4BNJCNe7ctegahNVJHHQKKK226Cy9WcbYuWQV95+WELLAaaEmJ
	 dT9gRfu24ZzFZm0DEAKLVYDN+2bECrQOpO6v+lvgNUyCIlCVIcnQBLSJXcDQE2Agh9OzB
	 4IycmQH/4Fze1s4f6Gh7+3J267FpWz9lYR1iPSNn32ePPMdRHUB8yNSqDcAiTg6Gv1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nlo5nhYJ;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB57606A31F
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 20:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nlo5nhYJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798660988; x=1830196988;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6l6HdgzdEtQMxVnl9SmhNbe28RmAvg2jfNg9f+llNfM=;
  b=Nlo5nhYJ5H6hIotxPjuKNbKCFpWSYnQFWYvd6t7H/Lt/ei2mJb1HONfH
   s+N8m6yCo5oSlQHwZ/LA2lr8UF5neS45dkelrFrsrIZIGygVYjzxnzdua
   9OBoh10EfYYTgEpYCMRoQsT0I/i3ifaT7FWd0eVehE5KST/yRT9T6cSTv
   vJwLOHiTkb3qwX2rF8Jx6zRFMfDtez2a+3cL6k1LWDOFKU6oPsb0/TUBq
   uKYj3A8WvwltPj72I7tt5nb2/uEW4BEzxiJnbd+EZY9IRCjezvb+LXj1V
   Afgt/CXXczixKVOxj2xAQD+twdnr+cpHaIiLFAe5C+5DpempILOozb4/E
   Q==;
X-CSE-ConnectionGUID: JbWXsa9rRiGs8P7z4n9jgw==
X-CSE-MsgGUID: VuCj6jNdTz2JtfeCoWEfrw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7478245"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7478245"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:03:07 -0800
X-CSE-ConnectionGUID: cB+Jm829SaWwPX1bh+EOqw==
X-CSE-MsgGUID: Us+RGVCqRCaEwKtjCRODBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20417992"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 12:03:04 -0800
Date: Wed, 30 Dec 2026 22:03:01 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: james.morse@arm.com, ben.horgan@arm.com, reinette.chatre@intel.com,
	fenghuay@nvidia.com, gregkh@linuxfoundation.org, rafael@kernel.org,
	dakr@kernel.org, johan@kernel.org, corbet@lwn.net,
	ruanjinjie@huawei.com, driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe
 failure and disable
Message-ID: <azVjdRdFjqLpoUVm@ashevche-desk.local>
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 30, 2026 at 08:59:17PM +0800, Guangshuo Li wrote:
> __setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
> the per-CPU allocation both when probe fails after
> mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
> runtime while the platform driver remains bound.
> 
> As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
> patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
> freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().

Can somebody explain why do we need this revert? Wouldn't be better to follow
the used pattern and add respective cleanup calls?

Using devm_*() and cleaning it explicitly should be well justified. Is the
driver already using other devm_*() calls?

-- 
With Best Regards,
Andy Shevchenko


