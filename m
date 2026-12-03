Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297943;
	b=nIVVr+Nkxade3UfipGVGz37MCUQ9d7IuoDwWHygZ8oSkBlkNCZ6CLARpQEAx5RJF5LK0
	 LwzE4p9Ny/Jlh3chK553bD43ey195cwgVur9yG28X9P9YrL3qOElXov5Z5F62RJNOfN3D
	 3PoiibrbFjOdaTTUd0QMPjUo7dx7PlfA1yLjhkf6tclAEoBVYb1Zj9U+pUZLC+Brvu1g6
	 7IpygMqSVMOB5bL+NbgD2seohC6ddvfJii+x3Hq8QwY3ByXsF7MWH9D/c+VlC45qy1Vn2
	 gG9KaEaZs2+zw9eV6q21J3nbkVXEIVIYqF9xxlRRWnr0UnCr+LE62ncHad3OuiAvabA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297943;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=XGrI5r75Lk3m3C/6EVfzg1UUBYQPq0Tso42PKyM0gCE=;
	b=tS/iJLKYgD+TGrylGX29R66kHEN+mE1zU/useM3D61mWG3MMWCIxlXE5KytaeQyryisx
	 2X0lOISRDn+GJdT1qM/y4DiwdTWPKYaVR7NzXIjTnqizzKNZaSmzhycCLIpV4H455A+uW
	 YKuPHBpdaPPTVvSR7rjWTNsnvrcfUaCkbQjH4IePYfAslVFnMsnP5o8n63j3Q7d+7QCyy
	 Sz04k52l6TTyaSZHyfPNCwOz+x8acBxBTzqddVrUFAxe0WwzRwFxV7aFMSddCNrQobr5w
	 iyo/ddh4wjGwgpojMkrLXtgu0WDMBQGUVwJIAT+VInrv3S+43zJGKFVgJ/9/AWroKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ksFDkltS;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359B0606A32C
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 11:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ksFDkltS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796297943; x=1827833943;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=XGrI5r75Lk3m3C/6EVfzg1UUBYQPq0Tso42PKyM0gCE=;
  b=ksFDkltSSX6PzU15FAKImYlrhnulD9HlruQhDyRRcz5c4LD0+jOQEHsN
   KHapwTYAjGEe5w0DDHYzDMZQcjV/oEnwan0dv0974cLmcogpLGckwTN68
   dd8r2QzzOcPtDTSBGiXXo8qATcyY+AsuuvILOs3UugCWWZ/bkr239XZ26
   O3ARXJhGuFrQzB3fTRxbQNqAgw4phEeBVhk+Qie6Vk174mYSJuqODsgnE
   J7jMz8pnvE/NL6kxJ9AXyuo7m1J/0oDjrPszkZz6HhJ+N7bYOIqctNhGh
   jp1xVnWIkrSewsYVCd8o3cJqm8tboM8MxAZdvdqPunZHn537PEjF5d+RQ
   g==;
X-CSE-ConnectionGUID: uIgdrQxvTMKBNdHM8g34zQ==
X-CSE-MsgGUID: eCNsmcsGTruqOnjyS+yABw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5226958"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5226958"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:39:03 -0800
X-CSE-ConnectionGUID: a9AzkrdlQ3qzp+4mVuawEA==
X-CSE-MsgGUID: 0BTMHHO/Tv6frRYWUm5uKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14342504"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:38:58 -0800
Date: Thu, 3 Dec 2026 13:38:55 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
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
Message-ID: <axFUz_LkQH-VHc8N@ashevche-desk.local>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
 <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 12:23:55PM +0100, Miguel Ojeda wrote:
> On Thu, Dec 3, 2026 at 11:49 AM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> >
> > Drop unreferred Link tag(s), if it's for Suggested-by, no need, it's implied
> > that it was Suggested. Moreover, since the mentioned person is in Cc list
> > they have to give a tag to confirm that.
> 
> I guess it is for the Suggested-by, which means the tags should be
> swapped, but having the Link for the Suggested-by is fine and we
> routinely do that. It is good to know where the suggestion came from
> and to understand if it matches what was actually suggested. And, in
> this one in particular, Danilo wrote some nice context and code there.

Nice, but if this is the case, we need a reference in the commit message text
like Link: $URL [1] and in the text "Danilo provided a context [1] bla-bla-bla".

IIRC Linus T. is grumpy about unreferred links (links that are need to be
clicked and time potentially wasted to understand why the commit message
contains them).

> Also, Suggested-by is allowed to be added without the person giving it
> explicitly (but, of course, one needs to be careful to get it right).

Yes, it can, but there is an assumption that any Suggested-by has to be
accompanied with Acked-by (or Reviewed-by) the person who suggested something.

-- 
With Best Regards,
Andy Shevchenko


