Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435723;
	b=L0qHYmXLZcdy5Z3HWPwhzdbX/tEPvEdFBi0HAE+zkDMQkL48tSLKi8PfvCp6q444iE/u
	 bifiIW+tJpdz2/mgPux17obRvk/xYdBswfGxqCpjLoxMHOjUrBeRUdPffPZPNJ361ENcv
	 DsH3Psneino7a3MVt48IhZZuFaUPA5jOjakKHZtQVH7DIySWysXDFFyVMEQWmWu27SY0q
	 Ju1SfJTPdPRj8i0inZch6zwIqliVYloR514If4YP6PgkhzX70hfUci4BkGjllY/N1G21w
	 Cky2jjVZaWB2ZeYi46PhAuQMd8OmhEDCxKaoJoDYCGBcl/YzaulmKUAvHF9BFV13vgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435723;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=nagNQVkAA77ws/xWso83vB4b4QoUh0Gw0z/spURajFY=;
	b=q7b6igf39TIB2kpQAnjdEcaUziWGGTOGLQbxT4X2tZPKyXe5+Guw38z+8NmJrKQB/hyW
	 njr7TmR8e3M/xS+oJW+i2aZI6SXZdVfFTwsA90AWTd4GLoNpcqpsqqlwdOhMMW/D2ID8p
	 bGzbUkRRYIGmWV25hEsNXP5no0VuInyPvDUFAyaYKeIAjT4r3zPLGLJ7JmWjIjHxwvrMd
	 IBmehsqfcwssqXSCrsKu94UuSi4F3td8NAy1+DvvMMW8q+YEWmj4beyv+9Zy33U7UXJj6
	 zdmJCiqVrx7NJgogBa9uI9U2+raHj/4WrCz2Zy3MdzrEhVtan0AnjyAbop2gxwDLNlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQYZQHA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B62F606A31D;
	Wed, 16 Dec 2026 15:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQYZQHA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D110D1F00936;
	Wed, 16 Dec 2026 15:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435722;
	bh=nagNQVkAA77ws/xWso83vB4b4QoUh0Gw0z/spURajFY=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=DQYZQHA2WQiwkgTRPhkJHXn0ylHbkcGoYFcF8okpbXK5fXPtpuAFVVOUQ2q1cYHos
	 0TjmPJyIboWh4FjNoDv+5JT6Cw9q6nf5Invo4TKhj+bNrT6GCSwHU6x0HUci5tNpcT
	 5BCesEuxUNAtAysWaJ9KPRVnd1mzlmSYuUdHPHCyFD13YSqmt6Zte3KoZLuLtww4Uu
	 oJvWeQ3QJpAJ44MLCF+B59ll2HKKFF5S1+6mKyvQZkejOT38ZOS7jD7NUvdWNBn5xE
	 Z7k9uJvB7AVx80Y70GiLd1FmQGXk2PoumgKH5Nbl7Rt2D2xxDV3UBGyJqaOohp1FA3
	 9j5hqQ0JyMWEA==
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 16:41:58 +0100
Message-Id: <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Cc: "Johan Hovold" <johan@kernel.org>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Bartosz Golaszewski" <brgl@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, "Laurent Pinchart"
 <laurent.pinchart@ideasonboard.com>, "Jason Gunthorpe" <jgg@nvidia.com>
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261207033612.161242-1-tzungbi@kernel.org>
 <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
 <ax-fTqnkq-EmLz3d@hovoldconsulting.com> <ayKqpChUiPuq5_1e@tzungbi-laptop>
In-Reply-To: <ayKqpChUiPuq5_1e@tzungbi-laptop>

On Wed Dec 16, 2026 at 4:13 PM CET, Tzung-Bi Shih wrote:
> Regarding the macros, they are optional convenience wrappers on top of
> revocable_try_access_with{,_scoped}() and make call sites shorter.
>
> If those macros are a blocker, I'm happy to drop them and keep only
> revocable_try_access_with{,_scoped}().

Personally, I don't mind those macros, as longs as the their names make the
control flow obvious, which I think is the case.

In fact, after using this, I'd even argue that they are a significant part =
of
the simplifications the API can provide.

> Also, Sashiko flagged some issues on v17 that I plan to fix.  Given we
> are approaching the merge window, would you prefer to pick v17's core
> patches as-is (and I'll send the planned changes as follow-ups), or
> should I address these along with any API feedback in v18 for the next
> cycle?

Yes, I did have a look at this before, and I think it should only be a triv=
ial
change for a separate lock class key.

To me that seems simple enough to land it now and avoid having to share a b=
ranch
next cycle (or delay other work).

Thanks,
Danilo
