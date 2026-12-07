Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648913;
	b=AC/yEEQvILMMZF6q8RD83TfRg9lp6ZStsZBYB3FTmk2RAKnP/Z8gNqfe74G60Nx9WF17
	 600QYCxaqGYlSYSfuH+VzSomQTnzCDyMY8iIe2PnCkKH8c2EvnL1vE1CJC34QMEUfdQce
	 PsXBVrpKIpNcG/8/aEUB4F6KkTgdQp1FUY1KjinMB+E2XSFzVM2z64KqQHyuiv1udaNIm
	 RJhaYXgqowzjKOTMd8o/lFUF8TQKpckAXNvQ6rcqs4yzOvC1Jn5HveQLnpOSFH+lMtax7
	 g6HCBz9eCyMvSJm2fcM1LADAMp/2ZSYfgU/8OvYTAOUVa4SmFtn0fl4j2H8ifL7q2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648913;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=b0IuIk3IKXGeOfJvs/J86BBDs+bAqJwXS+NTNsLAXao=;
	b=1ak6YhHVvOo/lI6ddlsIG72Iu4vM2v4gXtfeyb/cbAWzjle6RYjkNssLNpMIHYFFLRGM
	 9frSDxlSyMfGQG9tJa9q3pJIOxAcZl+SM6AfERUe7a+xAy6llPrylofg34MpLoqkKjQo1
	 Qk5leWhm8ZMcBEA/pig+9jDPNyTFma2X5KuC5Iuf1qEiHb7IyNLb7ExodNnG97FHIbkcB
	 jBYzEdsmu01+PkYp22jAMqqcBpn8ux1zyf1sY7QzOfzbrST/rdnB6Z9/BvT96d41uD/Vx
	 Fw7g0kWDTLpAp6yZ34AqJbbH41A1useF/tSmDoUcPvBny0D5Hbc4ifMDJGm/UlW8iJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IO1kVqdu;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC36B606A31D;
	Mon,  7 Dec 2026 13:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC36B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IO1kVqdu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796648912; x=1828184912;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=b0IuIk3IKXGeOfJvs/J86BBDs+bAqJwXS+NTNsLAXao=;
  b=IO1kVqdudXGpo43rQcnEZ6jnydVoMv/POdep0o3jmPXI+sGq5uJlyBW3
   1Fw65XZsdfMMs/CQfILFPf//mZm8+ndUTXwRyWfzD6JBKmmI3BT58CVnz
   eiM0+hMpRt3l/rK4kBxlXv7v/AY0RRWa/IWJvbO2uIDCvvrQAYtgdoQP9
   dSI/LlMRY7LV4mah7BtuORnop/rpGrw3xTO3xmeetV6HDl0YO1jF97bmv
   7WL0Ky/tvaOj8ESSTvzx7wZd3QQzWFJHnE9I29kkH+KlVDiG9Zau0cp1c
   YKm9pMVxBGoRGCqrPuG9LWhSU9/LL3Nynpl91MA/+nDvIvec8uu34JH1N
   g==;
X-CSE-ConnectionGUID: 8lHszFK7R96nf52v/PI3gA==
X-CSE-MsgGUID: HdCr5GxlRiOkYyaP59uZRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5540442"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5540442"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:08:32 -0800
X-CSE-ConnectionGUID: YcChCduXSiCfhK/U0VtwSA==
X-CSE-MsgGUID: Kt8pdeLjT668Fly6+hH/5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15165310"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 07 Dec 2026 05:08:26 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaYS6-00000001peb-21XS;
	Mon, 07 Dec 2026 13:08:22 +0000
Date: Mon, 7 Dec 2026 21:08:19 +0800
From: kernel test robot <lkp@intel.com>
To: Brian Masney <bmasney@redhat.com>, Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Artur =?utf-8?B?xZp3aWdvxYQ=?= <a.swigon@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
	driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
Message-ID: <20261207210629.SSNzPyIB-lkp@intel.com>
References: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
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
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>

Hi Brian,

kernel test robot noticed the following build errors:

[auto build test ERROR on 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4]

url:    https://github.com/intel-lab-lkp/linux/commits/Brian-Masney/clk-implement-sync_state-support/20261206-204934
base:   6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
patch link:    https://lore.kernel.org/r/20261206-clk-sync-state-v4-4-5990a685ecc6%40redhat.com
patch subject: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261207/20261207210629.SSNzPyIB-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207210629.SSNzPyIB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207210629.SSNzPyIB-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: vmlinux.o: in function `dev_shared_sync_state':
>> drivers/base/core.c:3279:(.text+0xb157e7): undefined reference to `genpd_sync_state'


vim +3279 drivers/base/core.c

  3256	
  3257	/**
  3258	 * dev_shared_sync_state - shared sync_state callback for multi-resource devices
  3259	 * @dev: device whose consumers have all probed
  3260	 *
  3261	 * A single device node can be a provider for several kinds of resources at
  3262	 * once (clocks, interconnects, power domains, ...), but the driver core only
  3263	 * allows a single sync_state callback per device.  Rather than have each
  3264	 * framework install its own (mutually exclusive) callback, the clk, icc and
  3265	 * genpd subsystems all install this one shared callback via
  3266	 * dev_set_drv_sync_state().  Because they install the same function pointer,
  3267	 * there is no collision, and every relevant framework gets a chance to run its
  3268	 * sync_state handling once all consumers of @dev have probed.
  3269	 */
  3270	void dev_shared_sync_state(struct device *dev)
  3271	{
  3272	#if IS_ENABLED(CONFIG_COMMON_CLK)
  3273		clk_sync_state(dev);
  3274	#endif
  3275	#if IS_ENABLED(CONFIG_INTERCONNECT)
  3276		icc_sync_state(dev);
  3277	#endif
  3278	#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
> 3279		genpd_sync_state(dev);
  3280	#endif
  3281	}
  3282	EXPORT_SYMBOL_GPL(dev_shared_sync_state);
  3283	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
