Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106861;
	b=JkL21oel90xe+eKFDmhS4E/NTIAtYFostfSsFaLjr7oITXbdBdpghz/GkMeEtHSMo5fB
	 mm9Kd5MKFxBlYjAXYm/R4SkshRKTeHYPU8TuYLMn3BXVga/4b/AqjbTmoMQJNWzjCSHfs
	 sKI97akhJcWMPjH3s2U46t0veQf3fY7WWiOEI20QtQwDIFqiwve205I1QOEu4onQsZMUE
	 tDdaPnPilS4lEjPrrJDwIzA8XNskbSKO48iEfBeAjhIHmR4y2pQtNhHwhGIA1I74BlkjB
	 9LnY3A9hFsPHt3oQg1xDBoFL3/2S5XV+etfIMzd2Islc30nyvxj63l8/bwuTTNwe4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106861;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4gcI2TQZPOgJ5N9wFSa48h5+9ggxGJDqvT8XXZ2fo88=;
	b=Ek7D1ViF2vp6vl1qQdM+VOJC+gTdp3tWPbJGIhHbkvkqXXJY+uMvReBvvfZdQRyfW7E+
	 J6wRqAwrlYrWekUHHDJQImyBojJRgxcN1knovYw0OcYBJk3i5SFv19schiD07qqh36GGS
	 phtNSCXPNXs/SNeS50+DaVUIuEZB3Aev6u7j3V6tNEDeLhj3wp2GsNCML7Y3OT4TBuxsN
	 qpWR2inybJqnKSQnCf8PtRZQrIBro6JRi5mYxLE2ClO/Wk5Tg2wU3zDSivbOmNk0Q3cDh
	 h5IbLl6xAUzTo3n1dcvAQ1eBGo7EuxqhW7i9pmU2CshdEsM6hTPSEJMlBCSGr7FcnCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q8olPgoE;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FED606A31A;
	Sat, 12 Dec 2026 20:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0FED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q8olPgoE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797106860; x=1828642860;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4gcI2TQZPOgJ5N9wFSa48h5+9ggxGJDqvT8XXZ2fo88=;
  b=Q8olPgoEZr75CqxfdVNXhUQSMGtlp6Z+xxIZ7zvQMeQqG2mwV0Oqjd5N
   dm1GP786YFdaBCMC2Jw3LATGCZU2ZNrCj1nY98vPy46pkasj1RyWeW3GS
   i8RBHq+jr4k5XUdLnRsmpINS5ZFA9CMn7IzetGiaVOweLWZvPInQCpRo4
   zK7QWUMAB2NtVWaG9nofnA1EWHMiC6AxVjQphoButLvWp1DW+zRyQhRV1
   CiL+c5ooy4ODKlJZoZqFzqHFEG38oSZAdxBZJpbHyofNpKQgfqjE7Kr62
   jWGJKlJiNA+orrLzX9CUuKmBYLFhpW5SjWh5D8cgzWK32DWm+g+fxd8De
   g==;
X-CSE-ConnectionGUID: khDU7eCpS2SCpw5+tBgTqw==
X-CSE-MsgGUID: LZrlKhRHSeif9Y78kV8zCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6008533"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6008533"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 12:20:59 -0800
X-CSE-ConnectionGUID: iej2Mf6IQoyGWZGw5TEcFg==
X-CSE-MsgGUID: JshYE17IRYeszyQHiLgOkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16086318"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 12 Dec 2026 12:20:54 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcTaN-00000000DbF-0aBi;
	Sat, 12 Dec 2026 20:20:51 +0000
Date: Sun, 13 Dec 2026 04:20:25 +0800
From: kernel test robot <lkp@intel.com>
To: Alice Ryhl <aliceryhl@google.com>, Tejun Heo <tj@kernel.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	John Hubbard <jhubbard@nvidia.com>,
	Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>
Subject: Re: [PATCH v5 4/5] rust: workqueue: add creation of workqueues
Message-ID: <20261213041004.P0uwNVqi-lkp@intel.com>
References: <20261211-rust-workqueue-v5-4-c9f03cb01d5b@google.com>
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
In-Reply-To: <20261211-rust-workqueue-v5-4-c9f03cb01d5b@google.com>

Hi Alice,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 292ac9b693fa0ccb541abb54c60a8507507ce364]

url:    https://github.com/intel-lab-lkp/linux/commits/Alice-Ryhl/rust-workqueue-support-stack-allocated-work-items/20261211-132719
base:   292ac9b693fa0ccb541abb54c60a8507507ce364
patch link:    https://lore.kernel.org/r/20261211-rust-workqueue-v5-4-c9f03cb01d5b%40google.com
patch subject: [PATCH v5 4/5] rust: workqueue: add creation of workqueues
config: um-allmodconfig (https://download.01.org/0day-ci/archive/20261213/20261213041004.P0uwNVqi-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project ec3951d8ee954f289d2f4505c1b6ea55cdd41120)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213041004.P0uwNVqi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213041004.P0uwNVqi-lkp@intel.com/

All warnings (new ones prefixed by >>):

   clang diag: include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
>> clang diag: include/linux/workqueue.h:519:76: warning: diagnostic behavior may be improved by adding the 'format(printf, 1, 4)' attribute to the declaration of 'rust_helper_alloc_workqueue' [-Wmissing-format-attribute]
--
   In file included from kernel/sched/rq-offsets.c:5:
   In file included from kernel/sched/sched.h:28:
   In file included from include/linux/cgroup_api.h:1:
   In file included from include/linux/cgroup.h:27:
   In file included from include/linux/kernel_stat.h:8:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/um/include/asm/hardirq.h:24:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/um/include/asm/io.h:24:
   include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
    1209 |         return (port > MMIO_UPPER_LIMIT) ? NULL : PCI_IOBASE + port;
         |                                                   ~~~~~~~~~~ ^
   1 warning generated.
   llvm-nm: error: rust/helpers/helpers.o: No such file or directory
   clang diag: include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
   clang diag: include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
>> clang diag: include/linux/workqueue.h:519:76: warning: diagnostic behavior may be improved by adding the 'format(printf, 1, 4)' attribute to the declaration of 'rust_helper_alloc_workqueue' [-Wmissing-format-attribute]
   clang diag: include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
