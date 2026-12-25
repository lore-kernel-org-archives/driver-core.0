Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207492;
	b=smix9hvElRtMVoqlFe+DebPy+6g/uXZxJwPAoMS2bbywty8ICgPT2ZpSbzfqz3rVtLEs
	 N+BV7IF+6u/LTXncorvblkbk5/77QWXY22suEL+XEonLsHGgpyT+AP9vxwSa+5VC7YliE
	 JICs0qPJ2UjT52kBU+eg1EuNaX0tY1W9wudlOMdO7LxBRG+e96PicUSF5sC+FCmJ9oEeG
	 Cx2PLb3BBcNex3p1mIELWdxsrgluUwfo/LekvCKGrN4UoPJRQ1Q5hQ0uvCfkL5RZDomzc
	 mvodPJXBaBAu9tVWOoqt8+0/6EhuWQJIqDhxUdtrxEGZ2NITLqISzj6oM9IIjmv2LDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207492;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NU2/pmoOjfIr3nrrCSbHCZ+zny3G/pTLYbiX0CEz2ts=;
	b=1qFldZ5nbI/uqZHyLfsB+9BJj/W77bBXKc1rM2YJLe7pXYs7wmTI7KxAMo07hZB5UnHf
	 E8cDVBHwVCOe79chHOOP0oZ3+LM3CwLQHxghKqd5mLXBYeQ2JLGt3MEtQg1mKlHvYrmdl
	 Wr4x8Nm1mr9pUVWjjkEDq+Uic/zvN/C4nVwLiSTVXtJE1UwabPLCzPKPX60NCCiHiuKvb
	 UGx2CsnPsBfBRUT9QVGlJf+W6VntGJZM2bh1/iMAwPsnSIUUYGiGnfUXLDcvm+SA4PfOq
	 mW4APTfFGOdzbDRmGoi6W2lz+akRnzWVate2LuBRs7qZV554HNDleou2aUkHOK/2K1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jkbnp6jH;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBD1606A31F;
	Fri, 25 Dec 2026 14:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jkbnp6jH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798207491; x=1829743491;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KXOAevzdZh140lO0C9ETYX0/5lqUc/0rPpsLaTMtJl4=;
  b=jkbnp6jHKJQBnkww3LAcwjNMGj6DzSoGRdvFe/TIPZtrcjNDuSEmIrOT
   nM9jfHdZrQrGSu7wGypAc0gPgBMXu/1xwx+YqRBog3DaokcUlDjUgyLaE
   TGyg56uJds4tE5o3MFJeh5HU4CQ/kojOPOrPrr4pbhmDMV8YKa91cvhkW
   812jLqhmW/yniU2igb8uo9AqzPk3IMSHMZfpwxpjXV8D6SqznolLslZX/
   zUZB1cdkTVfRQmwKV1VsC7vZUsLzyYW+T3f0hQ2R7Dip2BGHlBxWCWmw/
   aJnZs75ephy4SUqmmSJ3f5SjjhdVU+fF/2WWKe/2qEiSGZ/0fGt9jSTZU
   g==;
X-CSE-ConnectionGUID: jho0VGH1REivYGbv7l4w8w==
X-CSE-MsgGUID: GdCL5vGrRrOc4X26/1wZ1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="2031299"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="2031299"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 06:04:50 -0800
X-CSE-ConnectionGUID: wsVokP3vRY+2OrzDZzcBrg==
X-CSE-MsgGUID: Z+FnVoIeTgK8OlnIuKG/oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="11311218"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 25 Dec 2026 06:04:47 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh5uW-000000002QN-2ML7;
	Fri, 25 Dec 2026 14:04:44 +0000
Date: Fri, 25 Dec 2026 15:04:28 +0100
From: kernel test robot <lkp@intel.com>
To: Georgios Androutsopoulos <georgeandrout13@gmail.com>, dakr@kernel.org,
	aliceryhl@google.com, daniel.almeida@collabora.com,
	ojeda@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, boqun@kernel.org, gary@garyguo.net,
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
	tmgross@umich.edu, tamird@kernel.org, acourbot@nvidia.com,
	work@onurozkan.dev, driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: Re: [PATCH] rust: io: restrict resource request flags
Message-ID: <20261225145806.wfCgRymT-lkp@intel.com>
References: <20261222063310.614883-1-georgeandrout13@gmail.com>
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
In-Reply-To: <20261222063310.614883-1-georgeandrout13@gmail.com>

Hi Georgios,

kernel test robot noticed the following build errors:

[auto build test ERROR on driver-core/driver-core-testing]
[also build test ERROR on driver-core/driver-core-next driver-core/driver-core-linus linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Georgios-Androutsopoulos/rust-io-restrict-resource-request-flags/20261222-013310
base:   driver-core/driver-core-testing
patch link:    https://lore.kernel.org/r/20261222063310.614883-1-georgeandrout13%40gmail.com
patch subject: [PATCH] rust: io: restrict resource request flags
config: x86_64-rhel-9.9-rust (https://download.01.org/0day-ci/archive/20261225/20261225145806.wfCgRymT-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225145806.wfCgRymT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225145806.wfCgRymT-lkp@intel.com/

All errors (new ones prefixed by >>):

   PATH=/opt/cross/clang-23/bin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
   INFO PATH=/opt/cross/rustc-1.96.0-bindgen-0.72.1/cargo/bin:/opt/cross/clang-23/bin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
   /usr/bin/timeout -k 100 12h /usr/bin/make KCFLAGS=\ -fno-crash-diagnostics\ -Wno-error=return-type\ -Wreturn-type\ -funsigned-char\ -Wundef\ -falign-functions=64 W=1 --keep-going LLVM=1 -j32 -C source O=/kbuild/obj/consumer/x86_64-rhel-9.9-rust ARCH=x86_64 SHELL=/bin/bash rustfmtcheck 
   make: Entering directory '/kbuild/src'
   make[1]: Entering directory '/kbuild/obj/consumer/x86_64-rhel-9.9-rust'
>> Diff in rust/kernel/io/resource.rs:108:
            name: CString,
            flags: Flags,
        ) -> Option<Region> {
   -        let flags = flags.0
   -            & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSIVE) as c_ulong;
   +        let flags =
   +            flags.0 & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSIVE) as c_ulong;
    
            // SAFETY:
            // - Safe as per the invariant of `Resource`.
>> Diff in rust/kernel/io/resource.rs:108:
            name: CString,
            flags: Flags,
        ) -> Option<Region> {
   -        let flags = flags.0
   -            & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSIVE) as c_ulong;
   +        let flags =
   +            flags.0 & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSIVE) as c_ulong;
    
            // SAFETY:
            // - Safe as per the invariant of `Resource`.
>> Diff in rust/kernel/io/resource.rs:108:
            name: CString,
            flags: Flags,
        ) -> Option<Region> {
   -        let flags = flags.0
   -            & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSIVE) as c_ulong;
   +        let flags =
   +            flags.0 & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSIVE) as c_ulong;
    
            // SAFETY:
            // - Safe as per the invariant of `Resource`.
   make[2]: *** [Makefile:2053: rustfmt] Error 123
   make[2]: Target 'rustfmtcheck' not remade because of errors.
   make[1]: Leaving directory '/kbuild/obj/consumer/x86_64-rhel-9.9-rust'
   make[1]: *** [Makefile:248: __sub-make] Error 2
   make[1]: Target 'rustfmtcheck' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2
   make: Target 'rustfmtcheck' not remade because of errors.
   make: Leaving directory '/kbuild/src'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
