Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001842;
	b=eCRdW9aeJEqvV8sp1IecKDVZS8iKQnLMJ4r94zwS/ZqwgQdRz0UXSIQsven0OjBf/1Am
	 X9qaBZIqoTS+vfHITtPlC9/Y6JQytmZ4/4q24Y0UCDp8E4jE4f+zOXETsgl/5vdptqGbZ
	 zkh9Ey0RRVIEbqFkfhwrMXohQD/oI4xWB1hgEiStrXuRKwxXKYTzZUUFy1Jm3CWD9RUMJ
	 tLzfPius9YBpOTxUcb76tYnIKABZgurU8nLy8WrS/h9GkdRESINAZDzsp6YZGtIM9+OFJ
	 DGrW3vonTVFzAqokdnLRLZ38erFzoXFJpgd6ri8aBWyHdycGb7rUOiTBDLZ5FP1pSOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001842;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+22e8rMOOR0K5b9gsWsF0gADHm81mua8Ga5/UlQ8YN8=;
	b=Gxz3ccUZPfyCIB00pgSBeWZgwErOzAVFpaeutL9aM9zsERkOE0KmyDf4ZDbu3sSZvqyL
	 nRH01Z2dsGws5xiTcJkClt3p9HV623tQwBZj03aw2F4G7VtISDht6aCy3UuZA/Njxig1f
	 GqAS8KnriBs2tQJAs1UdQx7B4kiyBoF56420RHEIQCjHFYsrTLw/DZPwZt0o8kvhSOkkc
	 E2c9aaQzauTBQC0YVQAjT8xTMdwhqThVHhTi2gpxpvROQrBgZbkL67V3FeO9SzTPwLiNr
	 tjxAefXxsSC9tZH+iUPa8MSvgFd6HiUY/JEZVHIt+LoPBwy/UyparnKMxQ4ruZbm3iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SudVSqAY;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448C5606A33F;
	Wed, 23 Dec 2026 04:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448C5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SudVSqAY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798001843; x=1829537843;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+6u2AoAtCiryqBgyUZGOevzWpx4uGaep0dueKUX+nsg=;
  b=SudVSqAYRhHfNFeQqRWSEsVGIdBHhYnumdX/mO4qVbnsdS3N97v50Mui
   KmlwOKjhrFiD45OeG2pGjAqQhPWqFB6yXmAs/xuM5rv7orbsKv6qahIBY
   jQNBZ6kvZ3odszurtebGyIhb5Zxm35clMJNQqOIkktbbE3wnS9toUfjb8
   qJgWZY3emubM4hkQZdwiMI71+k8SAvjk6YW0iSuYTQjvVDnn3vZghAg3G
   OU61/qHOSt8/zVnXRgt0NWtBduIXV8EhyPBqOFWuWddxMy2uDzM4yTgE0
   /AV6ZJSW6LpwaHwwl79x7Cs27BF/Gss1KCJXS1t6iwhIOyEMdH+9ocoGP
   w==;
X-CSE-ConnectionGUID: ItCcDJNLTA2vpeQMnu97Hw==
X-CSE-MsgGUID: +7c+e/OPRTyBdz7gLn+Hqg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1871711"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="1871711"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 20:57:22 -0800
X-CSE-ConnectionGUID: rDl36RitReWJilFKl6z64g==
X-CSE-MsgGUID: RPzMOJRUTkarVdi5QpN5Yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="15860552"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 22 Dec 2026 20:57:17 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgEPZ-000000005Vp-3QZT;
	Wed, 23 Dec 2026 04:57:13 +0000
Date: Wed, 23 Dec 2026 12:56:52 +0800
From: kernel test robot <lkp@intel.com>
To: Georgios Androutsopoulos <georgeandrout13@gmail.com>, dakr@kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev,
	stable@vger.kernel.org, abdiel.janulgue@gmail.com,
	daniel.almeida@collabora.com, robin.murphy@arm.com,
	a.hindborg@kernel.org, ojeda@kernel.org, boqun@kernel.org,
	gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
	aliceryhl@google.com, tmgross@umich.edu, tamird@kernel.org,
	acourbot@nvidia.com, work@onurozkan.dev, lyude.paul@maintainer.cc,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
Message-ID: <20261223124723.rMASdPER-lkp@intel.com>
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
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
In-Reply-To: <20261222160254.2340035-1-georgeandrout13@gmail.com>

Hi Georgios,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Georgios-Androutsopoulos/rust-scatterlist-reject-DataDirection-None/20261219-144137]

url:    https://github.com/intel-lab-lkp/linux/commits/Georgios-Androutsopoulos/rust-dma-remove-DataDirection-None/20261222-110254
base:   https://github.com/intel-lab-lkp/linux Georgios-Androutsopoulos/rust-scatterlist-reject-DataDirection-None/20261219-144137
patch link:    https://lore.kernel.org/r/20261222160254.2340035-1-georgeandrout13%40gmail.com
patch subject: [PATCH v2] rust: dma: remove DataDirection::None
config: x86_64-rhel-9.9-rust (https://download.01.org/0day-ci/archive/20261223/20261223124723.rMASdPER-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223124723.rMASdPER-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223124723.rMASdPER-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error[E0599]: no variant, associated function, or constant named `None` found for enum `DataDirection` in the current scope
   --> rust/kernel/scatterlist.rs:208:39
   |
   208 |         if dir == dma::DataDirection::None {
   |                                       ^^^^ variant, associated function, or constant not found in `DataDirection`
   |
   ::: rust/kernel/dma.rs:307:1
   |
   307 | pub enum DataDirection {
   | ---------------------- variant, associated function, or constant `None` not found for this enum
   |
   help: there is a method `ne` with a similar name
   --> /opt/cross/rustc-1.96.0-bindgen-0.72.1/rustup/toolchains/1.96.0-x86_64-unknown-linux-gnu/lib/rustlib/src/rust/library/core/src/cmp.rs:263:5
   |
   263 |     fn ne(&self, other: &Rhs) -> bool {
   |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
