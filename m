Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294960;
	b=uOqvQ+GpoKmO9Rc3WE+T3yccHEju67h4ktw5b1IwEZjd5mVw+LjTYw9NWAIkYtFVsid0
	 Ey5QftOKtVZshPD6kTlxN2qsHLj5MKj+28HuqSM1ZXz1hkRpnjqndgd6WfZLIOMS1wtsv
	 By4jWUDibXMa8yYMB0kfI40W/vX+sNujC2UZMj0mIjRWxvTKi+KZfKVMEM8PdDc9MNrjM
	 BqG4yERR220+OF7RBqjrBsvlNFbgzHFSVVEDk7X/aq7bWZUgsBUy2OfSstnpokAHLxCgl
	 fMyDP6M4uB6yD4WdL6ZFYZV3dVGgMaOt8+iRhFjfOkIuKC6oQfT8oEuVPnI6SgBnRHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=oO/c/BpECqBPu3tiwwf0LlylHiDALTQ35JO8tpWdO1c=;
	b=mzonBp3yUJ1iKtpPl6ZKmGMzUEYkJuaYbv1M/MR5w+z/D+ZoX/BZWYvmJ4JQ0uwc7kzu
	 SFEhB5I24KB5+hLfyrWQtNKpBfEhNEAFTW7odT9+qLibOCBOjeyK6+JLbP3fqnCU+d+uH
	 /07mTcFxzngOS92Q/5O/lvx9GjTvLZ0zdIV3kPyehlDqOWGxi+3/64U+oi8LTO1EV5Xe+
	 HKaKpeY9w0WggRflrR5bXfRjtPN5BKtZ3zpvdAo55/4SlqmLDKK1i8A5Yh8cbFvNmdkBN
	 5ixEwD8IhnQ1eqCZBNBmE9+aY1Nw/RrDEb7+jYTygSUKs+saPXoq8CXLc9+nAhjP+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyhomgTz;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7C5606A32F
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 10:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyhomgTz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796294961; x=1827830961;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=oO/c/BpECqBPu3tiwwf0LlylHiDALTQ35JO8tpWdO1c=;
  b=LyhomgTzfxT7nITRFM5hxEhpD3UnPlnc05EkicZTO7u/1HFnhVMP+LcI
   81YSs948EdkaFtJ+hKf8nUKIbZ93eo9EyYmFbmaCkLlUYK6Lm+xFdCVFp
   kId5jLspSyJ3oCI2WGMnSRdl/eXoBSZL/YoW5nlVcmuO4N8w05wqLjibo
   UuIbqWtrxGzwwr4cuj7BSxCga6RS7c44qnSRF/gMLqt0mOzkL0lvfPl3C
   O7+eVwI7vXElgXmDE4dGQbwJc5qicyZ99FoCiN3PDuy8m706YZqhK9HTf
   MnRw0+jFmWx/p4I+Ui5R15a0DJSysczTI2HhbbHsIuYXHdXS4Iw7FOEc2
   g==;
X-CSE-ConnectionGUID: iZ+/YJuATO+0Nnd+oC7I9A==
X-CSE-MsgGUID: o3WhkgVTRQihqkLdzgbpCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5222539"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5222539"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:49:20 -0800
X-CSE-ConnectionGUID: DEiYZf8+QXWExDxoZKLA1Q==
X-CSE-MsgGUID: JMr+WOOBSnyZcxkPJaL2EQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14100478"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:49:15 -0800
Date: Thu, 3 Dec 2026 12:49:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
Message-ID: <axFJKXaMzzkLcdXv@ashevche-desk.local>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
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
In-Reply-To: <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 11:55:05PM +0700, Muchamad Coirul Anwar wrote:
> Add a fallible I/O capability for backends whose accesses may fail
> independently of address validation.
> 
> Route try_read, try_write, try_write_reg, and try_update through the
> fallible capability. Provide a blanket implementation for infallible
> IoCapable backends so existing users retain their current behavior.
> 
> This allows transport-backed implementations such as I2C to expose only
> fallible access while keeping infallible operations unavailable.

> Link: https://lore.kernel.org/all/DJVQ852J7SOH.26YBIJTQ9B66G@kernel.org/

Drop unreferred Link tag(s), if it's for Suggested-by, no need, it's implied
that it was Suggested. Moreover, since the mentioned person is in Cc list
they have to give a tag to confirm that.

> Suggested-by: Danilo Krummrich <dakr@kernel.org>

-- 
With Best Regards,
Andy Shevchenko


