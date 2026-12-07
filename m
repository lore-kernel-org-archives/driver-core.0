Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636476;
	b=JSqKlSOgFSlr87jHardXSYvP9Q0AkSkLJKwXDIqMIrl+x6kZFUsqNfznWemYvusT/znr
	 4hUueBapAaADiXy7Uk6CX78MggM5tYnBQDw0IxS9v7LB1P3h3mb83MgFgVe25EHZ9lO/b
	 D7XQDNrriDH5fQYwsMQJP6yaCx2eyZ5Pf0DUCcCYPshx9FEpdM9UQ1VMgkzcVRRBTuvSj
	 lfXXuE0+2R1VA6hITEOOnZdOY9+TnE/DDZXSind4LBun3I9rmpc6qiAnFJFre/gF4CwEF
	 1AD6U2i2B8QPT1STStNwBcuIr3UGQBj+fCqh/LEGPB8/MH4zlwHHZx48eu8OMWd3HQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Bt1cc8g4XE8ryyc+izWCIx1np0o1LZVYSaiXW15Log0=;
	b=L6HkV41ZF/LH0jwc3SYjlViGNCZZ/tFlFqBLE0BZCGDPjRCks+T/2Y1wSCGtBmQT7zbD
	 cOlulYt0nEGGmobySZohvzTJGfv+QCCzSCh1zRz4lMahh+VOF72WONC61FsFDAfSngqHy
	 q/IJrr1CncmgxvfF+GzDbvLqBnaRXPDNRmyX4bEtn5Kur7S/k+DgxGCwGYWFCMOS1pQL9
	 aUNCOAE9uDQGQN7c3d1zI5UTosdimJWiDRGEoiuhMlsfqqEUf/1z1hVivz8+ysoslzglG
	 qQfOPb5zHQHfpw5fp5cHNoiuW4etDQMXBEtS8JXTCz/od9tHxRPAfgt6avdaj0NJ89Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYgywqnl;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8C4606A31D
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 09:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYgywqnl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796636476; x=1828172476;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Bt1cc8g4XE8ryyc+izWCIx1np0o1LZVYSaiXW15Log0=;
  b=YYgywqnlUFGnHAxae4ugBCtSbTZbdfyalsw0PRJLJrUt+KDMx/RaP+VJ
   s27BD5QK+DS596g4ZoLDHveoS50AQOlHvwnlXSu0fgR4ecbzrBVsDF7HL
   zte5YuXA2XqJtCcR3Bt78EOid6dcxJudTXsroi5ELZufqIKWo4W92yO/d
   LhvnDHOgy5LhAiluv/iRvaLAsrBE+IpChBp3CwrAKCkW0RhPSOKVlcL4Q
   gXFkbVivaMe4v2D9/0xDQ2nWUuGYf/0r48epPp5lbcRK7ucwTD6xi9m5g
   xKqmLC/CQOE9ZLs/fFKJcOhPZTZU6VG4MYxb+pUaza415lHeB0YhlrJJx
   g==;
X-CSE-ConnectionGUID: DUI30brtQzOs95uYVXdeqg==
X-CSE-MsgGUID: Axh+da3CTyOU4TQgHCFY6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5444661"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5444661"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:41:16 -0800
X-CSE-ConnectionGUID: EXPfZmHgQnq1wa14zw/niA==
X-CSE-MsgGUID: PyjFa9iGTwiurRwwxZuFMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14520707"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:41:12 -0800
Date: Mon, 7 Dec 2026 11:41:09 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Cc: Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>
Subject: Re: [PATCH v3 1/3] ASoC: codecs: nau8360: set val_bits to the widest
 register size
Message-ID: <axZ_NeJwcdsysuOE@ashevche-desk.local>
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com>
 <axE-k8qzXfr0lCP8@ashevche-desk.local>
 <CAJsKa+5ub9gvgXt+K-kT7-MuvGLCAWhs4OC4dQqYHQMCkSdXLA@mail.gmail.com>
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
In-Reply-To: <CAJsKa+5ub9gvgXt+K-kT7-MuvGLCAWhs4OC4dQqYHQMCkSdXLA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 12:12:21PM +0000, Raffaele Tranfaglia wrote:
> On Thu, 3 Dec 2026 at 10:04, Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> > I was asking last round (and sorry if I don't remember the answer) if we can
> > use val_bits == 0 in this case like other custom cases use?
> 
> val_bits == 0 would work for the writes, but the users I found that
> leave it at 0 (ad4130, ad4170-4, phy-cadence-sierra) have no cache,
> while nau8360 uses a maple cache. With val_bits == 0, cache_word_size
> and val_bytes become 0: the debugfs registers file prints the values
> with a width of 2 * val_bytes, so they would disappear from the dump,
> and regcache_get_val()/regcache_set_val() BUG() on a word size of 0.
> nau8360 does not reach those today since it has no raw bus, but it
> seems fragile, so I would prefer to keep val_bits = 32, the size of the
> widest register.

So, neither solution is good as I read the above. val_bits == 0 seems
the worse, though.

-- 
With Best Regards,
Andy Shevchenko


