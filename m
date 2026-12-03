Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307410;
	b=DnanCcVz9X6vTg9EntirNiXDyETws17+lCnSEf4ZMQbmICo6yiturvlekh6IPzs/dR0E
	 gcRP2uPomS1bzAjiiP92qV0GHQlxfT19MLu7rhp5B8+17+Nq9MKkmVr8jAcfHKSM5ghj9
	 FHfTgYo8pFj3kBE8ar1V8PeqLMVASySm8S52XGu8Legso0Xul1+oqUjQF626+Ey9kxWz2
	 Pxi5yZ9jZNYc4kfeSAeSjmweQrj2XyqkH52gWF1Rp9XyZTOL4JDdlMz0LqdlChfFNk7kD
	 CAv/16A4VhLcP49FNIBI2i4JPWN0r4GaYoGqGYcQ2evMULBiL4RViPEyR4ONgKJIbpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307410;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=CUuNXZYbHmGTCPKCqv0N9PysPGFCyNcriqOK03yDmHY=;
	b=oShIntstqWPkjvHIbAhKlvA2JMn3msM1Md8tXRwnVYabxdByNTHv9jmcfiGlNqxlu2Bm
	 9JsqQNlJjqvEWsIMkRnYG5IWGcNKIdd/8aQBVKGQdg+oBmBj72amei9gOKtDAXrHKrbIH
	 th4I4SNDzyJbZLvQOnfiW8VdKWWf4YLAfWOV6FkuNPtKxDN7MwClFXBryutSYu9M9GDQ8
	 AFRLkXZgZrLaI4w6Vv+W63iz+fL1ifQvPDa6xe88iL5tebZ7EFLLu3euNE9aM39ExOIn4
	 JOSItEv9BZycckWvaHj8he5mWE6AfLgnb3oH6+Fuer0prBsai1Kfh0QGbCa4qmiIhWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a1W3ff2f;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF2D606A322
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 14:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF2D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a1W3ff2f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307409; x=1827843409;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=CUuNXZYbHmGTCPKCqv0N9PysPGFCyNcriqOK03yDmHY=;
  b=a1W3ff2ff5/Uyo0beAM6DHmYSRAgRtkJg+ou747OWakjpW29qAdOXja9
   kXp9Xu5Nc0LET7BRHh4sJ4W9Ax20oknzieUbYsS0KwX9cF/tQpsZRMDhC
   HRvwdQWnfZTNpCmHeahVcb4d8OgsZ05BHUYyY8yR0fwy3v3GSO6LSHsZW
   5Fex8mft0xQYtVN/kKfWRHbqSLJe+ncg0aCD4eJlsXwIgrTSWjTcdvWZK
   Ns3itqmA27XkCJ9OjehwESUzH2KgT4TaGksmm1d5EwUrav0sBrKsaInpQ
   gk3nq+JP/efeZ64tkuLlhP5ADOzLYCFSfcBJlJg4Pv/da86dStZ/qOnQj
   A==;
X-CSE-ConnectionGUID: I5lEXZ8sSYSuAYPKsKk5fg==
X-CSE-MsgGUID: MAhOXV/FQNWsauUo/Y6wQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5242052"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5242052"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:16:49 -0800
X-CSE-ConnectionGUID: TkN24xZyTtClSCSUZ8/H4g==
X-CSE-MsgGUID: Zzd4vIwcRDOEaucCx7l+AA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13890381"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:16:44 -0800
Date: Thu, 3 Dec 2026 16:16:42 +0200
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
Message-ID: <axF5yvztR_VnOXmO@ashevche-desk.local>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
 <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local>
 <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
 <axFf0BwAZAcU1mai@ashevche-desk.local>
 <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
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
In-Reply-To: <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 02:01:19PM +0100, Miguel Ojeda wrote:
> On Thu, Dec 3, 2026 at 1:26 PM Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> >
> > I don't. To me odd Link tags give no such a connection you have.
> > As an independent reader I can't see it at all.
> 
> The connection between Reported-by and Closes/Link is documented -- in
> fact, it is a "should", not just a suggestion:
> 
>   The tag should be
>   followed by a Closes: tag pointing to the report, unless the report is not
>   available on the web. The Link: tag can be used instead of Closes:
> if the patch
>   fixes a part of the issue(s) being reported.
> 
> The Suggested-by one isn't documented -- we could add that explicitly
> to clarify; I am happy to send a patch for that one.

Please! We really need to clarify more to avoid such time-consuming
discussions.

> Please note that the "followed" implies the order of tags is
> important, which is why I was saying they should be swapped in the
> case of this patch so that they are not "unreferred" anymore, as you
> say.

Yes, it's fine, but Closes + Reported-by are distinct even if in a wrong order.
(and even if there are 2+ of those pairs, but yes, order helps to connect).

Link is broader tag. And when unreferred it's really hard to see. Even in the
above citation the Link is only allowed when the issue is fixed *partially*
which means to me that the commit message should probably mention that
explicitly and use _referred_ Link tag.

> > Doesn't matter. Link tag is often added by `b4` in order to find the mail in
> > the archives. That kind of Link is unreferred (as it refers to the message
> > itself) and I understand all of those as this one. Which becomes especially
> > confusing when there are more than a single odd Link tag...
> 
> As Mark says, those links that Linus was complaining about should use
> msgid (that was the agreement that was reached), which already
> disambiguates.

Right, but even though the (unreferred) Link is too broad to make connections
with anything.

> > Strange. If you, for example, create a patch based on my mail and add my
> > Suggestion it's kinda common sense that I may or may not Ack this, right?
> > So, unacknowledged Suggested-by:s are meaningless.
> 
> No, the point of the tag is to give credit to the suggester, not to
> make the suggester a gatekeeper of that change or to force them to
> review (if that is what you mean). And nobody should blame a suggester
> if someone implemented it wrongly or if they misunderstood the idea...

No, the point is to have the same (or close enough) idea to be implemented.
If the suggestion was a doctored record, how can we rely on it? It has to
be acknowledged. Or at least it should need an acknowledgement.

> That is why "unacknowledged Suggested-by:s" are useful (and common) --
> it is to give credit so that people will send more ideas:
> 
>   A Suggested-by: tag indicates that the patch idea is suggested by the person
>   named and ensures credit to the person for the idea: if we diligently credit
>   our idea reporters, they will, hopefully, be inspired to help us again in the
>   future. Note, this is one of only three tags you might be able to use without
>   explicit permission of the person named (see 'Tagging people requires
>   permission' below for details).

Yes, if anybody uses *my* name for something, I really wanna check that.
There were several cases when I explicitly mentioned that Suggested-by
with my name was a mistake. And that's why it needs the acknowledgement.

We need to clarify this in the documentation as well.

> For instance, I give plenty of suggestions in the list, and I don't
> expect people (maintainers or authors) to wait on me to use them -- at
> all.
> 
> There are plenty of commits in the log with such tags...
> 
> I hope that clarifies.

Not really, documentation is vague about the protocol (what tags require what
kind of response and so on).

-- 
With Best Regards,
Andy Shevchenko


