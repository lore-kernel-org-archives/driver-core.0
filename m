Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614834;
	b=k51+pV6iwbqrKSnr0390thxMNHTpCeRjhbs51Hl6bpfx3ylTrrR3zxw3RMrWIM0BfBYM
	 C/qU6ze0ddZpomZ9A2MiP3Z1QQKjy/1gEoXTK2Yqxl2oBiz5MF303GCn6HbQ52iriMa2+
	 T5Lh8yBvcSQpiT9X8uTAoFq01iwNqM3Zq7u032HBS+I1D7YdT3JGAZWS01Hxx1ipnV1k0
	 uEf1Bg76ftOvK5vm92omlVdAup/FVmjZeeAzg3XFZTbq7khvtzRAKk0+iGJ4aJwNAx2EM
	 XbJMP/U9b6nSoIK89Oz38RAtW0wVeax5N1FBxH+j1Lpu0WkNA7tfybDQv7IhIBajyVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3cgVTYwyb1TA8kLjjjSEKYAkDdFhV9ztUiZA6ijLd8Q=;
	b=vp87Fqa12mQ65No866MTiworg4clqDRATI0/0sPVVDzz3RKuIvPI7yfE8oMtRkJa/p3e
	 KCzXmfXmJoV0kSBHeC36d/a+yveBnkoNT5XeKy0rYanQNi+orEyhP+lN8seKMZ+MZ/zxB
	 KN/GDc4s5ZvuTxjW7wBvKtXiBlrnpv4odX/whvXtjervmwsvxwWEa4vnX6Q1I/LgBpXZN
	 UvbaGZ4S6YtmQ1kdEgBeTPYhRTUgIrNB5zhtH6wrlfaIdd27Pz9oNZ8S2xtDL9nBHCAI5
	 fzVkrY8ZBz1Z00btcehS0Dub/W09I3sKGdCwEFjOFpoq0IeyYrQbKn02cKdUJXnt2JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aSx0Lsn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A64D606A31D;
	Mon,  7 Dec 2026 03:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSx0Lsn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467291F0093B;
	Mon,  7 Dec 2026 03:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614833;
	bh=3cgVTYwyb1TA8kLjjjSEKYAkDdFhV9ztUiZA6ijLd8Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aSx0Lsn/fNyUkVHHiI6eEJe3QKUW7He3UPK07yGdYvY89FLibX3FiTzdzzuCNw5y4
	 an/BQvfxSHvXCf/l0M9QnYoFbjmQEByppPQFuNEi9RAFhTNsAhwfJv3jAC5k1uqCg0
	 CoqFqv0Oy2QSMge9u5A2sQAkoWc6bl4B/Ts2cMTi1uLRa2iZcHAaz9Gzro3aqI7vYd
	 f4C5/3dJmt9k0hwiuS10wyFBBcE9ymedp7/IhsFqm5WWbvwT1lt49sPFr5GYKLCgIF
	 ufWPxfiTPAQCbDXLNQu+f/2yrHyS0WUlTJOPpsE4Ten+4Pm0F4KPK8NpoQQbUs5TN/
	 3AOX2H41wr5eA==
Date: Mon, 7 Dec 2026 11:40:29 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: sashiko-reviews@lists.linux.dev,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v16 1/4] revocable: Revocable resource management
Message-ID: <axYqreV_jygIaO9p@tzungbi-laptop>
References: <20261201130303.14530-1-tzungbi@kernel.org>
 <20261201130303.14530-2-tzungbi@kernel.org>
 <sashiko-outbox-243373@kernel.org>
 <axWCiOyPC5RcH8Gq@tzungbi-laptop>
 <2026120733-fancied-flop-4bbb@gregkh>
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
In-Reply-To: <2026120733-fancied-flop-4bbb@gregkh>

On Mon, Dec 07, 2026 at 08:13:37AM +0900, Greg Kroah-Hartman wrote:
> On Sun, Dec 06, 2026 at 11:43:04PM +0800, Tzung-Bi Shih wrote:
> > On Tue, Dec 01, 2026 at 01:17:41PM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issues to consider:
> > > - [Low] revocable: exclusive context lock annotations used for shared
> > >   srcu_struct
> > > - [Low] revocable: missing Return section in revocable_init() kernel-doc
> > >   comment
> > 
> > Verified that these are valid issues.  I don't plan to resend the series
> > just for these minor fixes, as I'm still waiting for a go/no-go signal
> > from the driver core maintainers.
> 
> Sorry for the delay, been busy with all of the fixes instead of looking
> at new stuff like this.
> 
> Yes, I still really want these patches, the idea is sound, and the fixes
> are good.  It should be used in many more places other than just these
> two examples, which is a good thing.  So if you could fix up these minor
> issues and respin this, maybe we can finally get it merged...

Thanks for the feedback.

Addressed the Sashiko review findings and sent out v17[1].

[1] https://lore.kernel.org/all/20261207033612.161242-1-tzungbi@kernel.org
