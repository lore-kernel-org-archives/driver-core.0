Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826694;
	b=UtC3AgkoQvUJ8rrThzmA2OXOvS08iKRujDgOsH7H6+leo/qSlUmcM7NQ60LmVflcBFf1
	 dOiiwCVCc3QHrjxE+WjHNdiv/UuaH5KLgvT8cboxWkU7rORDwiNFlwfdZ5G0jzPCSNnNE
	 r4Krs6k6YgQ9fiLwa+WoJpfIeyazoxcXGMriuECwTNGiDGlKXJjKfISLiTTEGctAy8B8N
	 nko/tmwfOVOh2QUe9qrf2bEoVjhI/BWE2oId6CbNlszDGHZy0ZfuO3nHsSQ2IPzhfS/s4
	 16rqNSto8YZOeL8ujt1vshwrmjR9Ub6K6kV0NsLc6AW9+VI/V5OZEVc0LbC8qcMWfew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826694;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QLI1yRJeeSj+nbz/Q8VRJs2wrsXMm/bhDu96VNu+/Cg=;
	b=GpU0IPz7KfvayrHxjEo3gsGomReTylOoaG+ZH0y3bUW9xI3yzZcTpVVpM8sBrpniGinR
	 NaNChY+neejJYgpM5eZm1mpPm44IRh1auUHQp6v89y6wPDgDEVfLSJrhdpU7EwRnyJv2h
	 S8na3/zqYiPxB6sPcRjguncShMVTCGfSvNJVgg7jLJS5ExUvCTkZbHw6j8uvZAyrmtW9L
	 dmhUbz/nPisNmWLEuZxJfDFhK8Q7I2IBWXY3myJGVNkaUmMFboiT3NalOJyYn1nzDN/o/
	 KjK+BktBWUObYoQ4bJOAAxJxh0GcKKAqZzzCeIYhkFtC5pL3pzwdjbPohf9WYKr3VeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Iq0/mHav";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4833606A32D;
	Wed,  9 Dec 2026 14:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4833606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Iq0/mHav
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796826694; x=1828362694;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QLI1yRJeeSj+nbz/Q8VRJs2wrsXMm/bhDu96VNu+/Cg=;
  b=Iq0/mHavtVT/yOTbz9Ct/zMqBZNryELQK2QPFRzpVAfxR4tCktccPGnA
   u2fIjHA/hU6bd0FdmZE3/LIvGTZlnC4+yHlLarwXkISNzHcaMjI1ATp41
   JJXRC4N/jfYGYEW9gkLNgxR7/68IKsKqqdEbhmEsi9MWCHhTC2b9qU78j
   hx8arLEZy5Q7UDYXJ1bS6zgBVFB3JlehGvqOToyMaCVjN79ckQW04oJ3q
   B1zI+pf9Gia7LPGAfSPQYSuut1orZpAI2kfaoAw6rkRdg2fhTeKYYSWFX
   aJiawUS1yZnGBWgYIvwH8rm/uVsMRLrBZeBdqGlX0H2vmbMXQ9oiIiuA9
   Q==;
X-CSE-ConnectionGUID: fTb3OjZuQj6RNhwJ0dG0tg==
X-CSE-MsgGUID: 5ZC5XD/eQsuDs0PnRY527w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5803836"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5803836"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:31:33 -0800
X-CSE-ConnectionGUID: 92bS7GL8QByZH+7AbSPaEw==
X-CSE-MsgGUID: XMP/LGp5Q+WGzmUvxlzrQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15687998"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 06:31:30 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbIhb-0000000033Z-2k2z;
	Wed, 09 Dec 2026 14:31:27 +0000
Date: Wed, 9 Dec 2026 22:30:53 +0800
From: kernel test robot <lkp@intel.com>
To: Joshua Crofts <crofts@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Samuel Wu <wusamuel@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v5 1/2] PM: runtime: add additional suspend/resume metrics
Message-ID: <20261209222119.68VR2BeZ-lkp@intel.com>
References: <20261207-pm-runtime-summary-v5-1-c95472bcb19f@kernel.org>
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
In-Reply-To: <20261207-pm-runtime-summary-v5-1-c95472bcb19f@kernel.org>

Hi Joshua,

kernel test robot noticed the following build warnings:

[auto build test WARNING on d40cb8a12ed25789f39404c5f7968a65e98d89c3]

url:    https://github.com/intel-lab-lkp/linux/commits/Joshua-Crofts/PM-runtime-add-additional-suspend-resume-metrics/20261207-093454
base:   d40cb8a12ed25789f39404c5f7968a65e98d89c3
patch link:    https://lore.kernel.org/r/20261207-pm-runtime-summary-v5-1-c95472bcb19f%40kernel.org
patch subject: [PATCH v5 1/2] PM: runtime: add additional suspend/resume metrics
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261209/20261209222119.68VR2BeZ-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209222119.68VR2BeZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209222119.68VR2BeZ-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/rtc/rtc-sunplus.c: In function 'sp_rtc_probe':
>> drivers/rtc/rtc-sunplus.c:304:1: warning: the frame size of 1312 bytes is larger than 1280 bytes [-Wframe-larger-than=]
     304 | }
         | ^


vim +304 drivers/rtc/rtc-sunplus.c

fad6cbe9b2b413 Vincent Shih   2021-12-03  228  
fad6cbe9b2b413 Vincent Shih   2021-12-03  229  static int sp_rtc_probe(struct platform_device *plat_dev)
fad6cbe9b2b413 Vincent Shih   2021-12-03  230  {
fad6cbe9b2b413 Vincent Shih   2021-12-03  231  	struct sunplus_rtc *sp_rtc;
fad6cbe9b2b413 Vincent Shih   2021-12-03  232  	int ret;
fad6cbe9b2b413 Vincent Shih   2021-12-03  233  
4dd10fbbeb9c33 Kees Cook      2026-10-28  234  	sp_rtc = devm_kzalloc_obj(&plat_dev->dev, *sp_rtc);
fad6cbe9b2b413 Vincent Shih   2021-12-03  235  	if (!sp_rtc)
fad6cbe9b2b413 Vincent Shih   2021-12-03  236  		return -ENOMEM;
fad6cbe9b2b413 Vincent Shih   2021-12-03  237  
916890539bc8a5 Ye Xingchen    2023-03-22  238  	sp_rtc->reg_base = devm_platform_ioremap_resource_byname(plat_dev, RTC_REG_NAME);
fad6cbe9b2b413 Vincent Shih   2021-12-03  239  	if (IS_ERR(sp_rtc->reg_base))
5ceee540fdc7f1 Yang Yingliang 2022-01-06  240  		return dev_err_probe(&plat_dev->dev, PTR_ERR(sp_rtc->reg_base),
fad6cbe9b2b413 Vincent Shih   2021-12-03  241  					    "%s devm_ioremap_resource fail\n", RTC_REG_NAME);
08279468a294d8 Arnd Bergmann  2023-01-17  242  	dev_dbg(&plat_dev->dev, "res = %pR, reg_base = %p\n",
08279468a294d8 Arnd Bergmann  2023-01-17  243  		sp_rtc->res, sp_rtc->reg_base);
fad6cbe9b2b413 Vincent Shih   2021-12-03  244  
fad6cbe9b2b413 Vincent Shih   2021-12-03  245  	sp_rtc->irq = platform_get_irq(plat_dev, 0);
fad6cbe9b2b413 Vincent Shih   2021-12-03  246  	if (sp_rtc->irq < 0)
df9c16b5ccc8e4 Chen Jiahao    2023-08-02  247  		return sp_rtc->irq;
fad6cbe9b2b413 Vincent Shih   2021-12-03  248  
fad6cbe9b2b413 Vincent Shih   2021-12-03  249  	ret = devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handler,
fad6cbe9b2b413 Vincent Shih   2021-12-03  250  			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
fad6cbe9b2b413 Vincent Shih   2021-12-03  251  	if (ret)
fad6cbe9b2b413 Vincent Shih   2021-12-03  252  		return dev_err_probe(&plat_dev->dev, ret, "devm_request_irq failed:\n");
fad6cbe9b2b413 Vincent Shih   2021-12-03  253  
fad6cbe9b2b413 Vincent Shih   2021-12-03  254  	sp_rtc->rtcclk = devm_clk_get(&plat_dev->dev, NULL);
fad6cbe9b2b413 Vincent Shih   2021-12-03  255  	if (IS_ERR(sp_rtc->rtcclk))
fad6cbe9b2b413 Vincent Shih   2021-12-03  256  		return dev_err_probe(&plat_dev->dev, PTR_ERR(sp_rtc->rtcclk),
fad6cbe9b2b413 Vincent Shih   2021-12-03  257  					    "devm_clk_get fail\n");
fad6cbe9b2b413 Vincent Shih   2021-12-03  258  
fad6cbe9b2b413 Vincent Shih   2021-12-03  259  	sp_rtc->rstc = devm_reset_control_get_exclusive(&plat_dev->dev, NULL);
fad6cbe9b2b413 Vincent Shih   2021-12-03  260  	if (IS_ERR(sp_rtc->rstc))
fad6cbe9b2b413 Vincent Shih   2021-12-03  261  		return dev_err_probe(&plat_dev->dev, PTR_ERR(sp_rtc->rstc),
fad6cbe9b2b413 Vincent Shih   2021-12-03  262  					    "failed to retrieve reset controller\n");
fad6cbe9b2b413 Vincent Shih   2021-12-03  263  
fad6cbe9b2b413 Vincent Shih   2021-12-03  264  	ret = clk_prepare_enable(sp_rtc->rtcclk);
fad6cbe9b2b413 Vincent Shih   2021-12-03  265  	if (ret)
fad6cbe9b2b413 Vincent Shih   2021-12-03  266  		goto free_clk;
fad6cbe9b2b413 Vincent Shih   2021-12-03  267  
fad6cbe9b2b413 Vincent Shih   2021-12-03  268  	ret = reset_control_deassert(sp_rtc->rstc);
fad6cbe9b2b413 Vincent Shih   2021-12-03  269  	if (ret)
fad6cbe9b2b413 Vincent Shih   2021-12-03  270  		goto free_reset_assert;
fad6cbe9b2b413 Vincent Shih   2021-12-03  271  
8c28c4993f117e Wolfram Sang   2024-12-17  272  	device_init_wakeup(&plat_dev->dev, true);
fad6cbe9b2b413 Vincent Shih   2021-12-03  273  	dev_set_drvdata(&plat_dev->dev, sp_rtc);
fad6cbe9b2b413 Vincent Shih   2021-12-03  274  
fad6cbe9b2b413 Vincent Shih   2021-12-03  275  	sp_rtc->rtc = devm_rtc_allocate_device(&plat_dev->dev);
fad6cbe9b2b413 Vincent Shih   2021-12-03  276  	if (IS_ERR(sp_rtc->rtc)) {
fad6cbe9b2b413 Vincent Shih   2021-12-03  277  		ret = PTR_ERR(sp_rtc->rtc);
fad6cbe9b2b413 Vincent Shih   2021-12-03  278  		goto free_reset_assert;
fad6cbe9b2b413 Vincent Shih   2021-12-03  279  	}
fad6cbe9b2b413 Vincent Shih   2021-12-03  280  
fad6cbe9b2b413 Vincent Shih   2021-12-03  281  	sp_rtc->rtc->range_max = U32_MAX;
fad6cbe9b2b413 Vincent Shih   2021-12-03  282  	sp_rtc->rtc->range_min = 0;
fad6cbe9b2b413 Vincent Shih   2021-12-03  283  	sp_rtc->rtc->ops = &sp_rtc_ops;
fad6cbe9b2b413 Vincent Shih   2021-12-03  284  
fad6cbe9b2b413 Vincent Shih   2021-12-03  285  	ret = devm_rtc_register_device(sp_rtc->rtc);
fad6cbe9b2b413 Vincent Shih   2021-12-03  286  	if (ret)
fad6cbe9b2b413 Vincent Shih   2021-12-03  287  		goto free_reset_assert;
fad6cbe9b2b413 Vincent Shih   2021-12-03  288  
fad6cbe9b2b413 Vincent Shih   2021-12-03  289  	/* Setup trickle charger */
fad6cbe9b2b413 Vincent Shih   2021-12-03  290  	if (plat_dev->dev.of_node)
fad6cbe9b2b413 Vincent Shih   2021-12-03  291  		sp_rtc_set_trickle_charger(plat_dev->dev);
fad6cbe9b2b413 Vincent Shih   2021-12-03  292  
fad6cbe9b2b413 Vincent Shih   2021-12-03  293  	/* Keep RTC from system reset */
fad6cbe9b2b413 Vincent Shih   2021-12-03  294  	writel(DIS_SYS_RST_RTC_MASK_BIT | DIS_SYS_RST_RTC, sp_rtc->reg_base + RTC_CTRL);
fad6cbe9b2b413 Vincent Shih   2021-12-03  295  
fad6cbe9b2b413 Vincent Shih   2021-12-03  296  	return 0;
fad6cbe9b2b413 Vincent Shih   2021-12-03  297  
fad6cbe9b2b413 Vincent Shih   2021-12-03  298  free_reset_assert:
fad6cbe9b2b413 Vincent Shih   2021-12-03  299  	reset_control_assert(sp_rtc->rstc);
fad6cbe9b2b413 Vincent Shih   2021-12-03  300  free_clk:
fad6cbe9b2b413 Vincent Shih   2021-12-03  301  	clk_disable_unprepare(sp_rtc->rtcclk);
fad6cbe9b2b413 Vincent Shih   2021-12-03  302  
fad6cbe9b2b413 Vincent Shih   2021-12-03  303  	return ret;
fad6cbe9b2b413 Vincent Shih   2021-12-03 @304  }
fad6cbe9b2b413 Vincent Shih   2021-12-03  305  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
