Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302894;
	b=a1DRNVKOMr/71LT09zjd1Lpbi19oACp7U+vhA0XSgOfmZ7IIaAWzszEHJPE2Kt9vbUOo
	 RRAO2F4dXc1pRf5efOoqfl7rATIUSGFzzcLPmrA3t89Mz0jYIJAZRfVOC+PLmAX4WPiPE
	 696KBiirA4rdqy1r6u+GvHg3CPjfOi55E3mcytT/z6GRTSMlKS36XVXR7SXcc+4zxc4bl
	 R1VP61KK2WGZgROhnJi5ByoEeUDXGBw65BMn5K/RRdnpw2QeOVuuzxr1/Ht94SVXV6Y3n
	 BGhiId0vHYRHmfJHPOiD8OIB25ihA5ywnQSifmuchiJMtAY3TpSbBhYwvoEZAyaksXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
	b=Z1AYdd/jVzTbf/IL8l2RPZ8QscQ1n2ei8fzFG6X7QRbB58Lv8PFoX8G51V53hZw+8c1l
	 5SKoXMS3l0Y7VivB/yam6tVsm172k0TBgfa+gLZ+ujS/7TwVoR/8j3fWWrfQhc+As1zwW
	 O3IDwEQkrdLynPKDwSezRyA4Y4BkiFC8MaM5veERbKPqERW1FPZK8llDcy+DKdJC6Upte
	 NbZUzD4ErL8/i+NE9NRMP4jYKLax1NNY1NhcTPi7Zsh0PT44QxqLT4aXg+elgsikC4EIK
	 +y+ywd1lx4MQL6CDs/ZiX+O793IHG64/1vDzHABwN9+W+EAMbyFxSDSr9n2ekCCvx9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZWwkbuu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A1D606A32F
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 13:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A1D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZWwkbuu
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so966527e87.3
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 05:01:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302892; cv=none;
        d=google.com; s=arc-20260327;
        b=csAd2I0FG7hfjih7E8d9rhi2CJYlCiuwkygq1N7+PCIRbZePh63+1q2KVQRP7IMeWN
         oaq7lGQrqnbY/riIyozZqSEea+KRXljnOYRd5lMcNdqgr7IgIiUI6VOdt9fP11rwWWjk
         I1jKyKCVs3xS1T7eHyBb9UE0lV322UvNx+zbRbxopHjnqVdUtgkm5CM0GIryan8mRQDQ
         OnjvsLbX8wQMWED6m8+Uvn0hZQfJJFBr00Q1FxShoR1Ad+JrCnMRP3bDfvylEhyb1UNI
         oXykdPqq5Z93ODNYzhEe2YJVjwR8Pa9JYfC0V0OvPz7AGPXUSd1cARIMyxZs7X6qpCn9
         1hLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        fh=r8SJHWY2QFNyE35VsQo5xbANoeqeO9D3IePB4V6WDzE=;
        b=fgTwsyy5p/Qsx+Nkm5sEghIFmscg2oLviNSzTvdUtnhNIeMWmpFRyx4pCGW7ZTXy7b
         PzuiaTOV8f313KTJG9EdJRREAf1YC5o7jRylPusmYsnCI8Lq3WAZY/jJhgiG1tO4tTmZ
         /YAVJOXJTak89GOEadfhyYMyrOdZi4Xhyb3OTOgNXuiM9X1tJHZGRjU9G3ruXkCUTLvB
         tMZjjL291PZi4ghbgQRMukYF+bl023GNyLkhMJv9RjBsKU8J80clpqOc5cWkrUbjD80j
         0jwm8TNLTK+SXNUhwEi1TAPG/Hs49JI5qUjr7apSZegoML1kRjnmY8i1wtL0Gb0u2ge3
         62GQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302892; x=1796907692; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=xZWwkbuuJalmRNTv/x0Kv0b2IsZUVdowYBZ8Nn5J7eUaLF32/EvhbZJJbAP6TGOUA3
         pFX+HfUYizrU+4C0KTfREVm7kVuajMM6hd+AVqwf2H1Ty/jzVn1+Q3Y6GHdCZssJJ/pY
         QixjsHBz4+q5paELUGW0mxmOK7Gyfw1wtbzkUBd9CCovJwdvYCUtVF8vCC8LC9Ro6z3E
         TR9o74O2WYu3aaTovRmzE0mBYwncRrQ8YVkNnOZdut7WmWWE8EFpjPlc6TaPtWrefO4m
         yBhJklJa804R6wQqiEtIVXuBSWNKSZCQvZTsl1KOZ6CB4f6SJm5y56eNQbpCRkDXqIMu
         64Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302892; x=1796907692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=AJPVVP1QjITBvfD8Iy0VCHFnpYYQbCvhApB3oIlnU9OvzJdCPOi81JdmNZWCydll5d
         1YZMCmGYDTbuPEDza6kmzLT4QKFiR0y+HvStNo4aJOs1mGiYPpJEA32ZN64NSBpFCjT2
         w3rVdW5oU+uccI9fr2kZ5lMDv8EsiJuv/YSrhZBNNgWtSt49K7qaxcDq2EPyCgu+53lL
         NNO7JdHGLtY+axto43Qb3HP3fgfKXdpznH8ZMXzWoAdXdxTnw87Js+H8sBGQgOS1o1U4
         QrAidmXHnSOo99UnPBLyGwB44ZylvnAbB4JNP6tk/PpdUTRUnQ7yefPMBEcAgSUJzXkc
         SqWw==
X-Forwarded-Encrypted: i=1; AL+hErE8Df4fjMMSnUznqL3/S6DCB1nKCnZYO7mpBo29BBgiGtcxjGSUBEYxxy0nDISi40YZi9ZmbRnPPHuOgw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+co2i6a2waSFULDtRGEIxKKWfrxCNRmZ4ZF1L/oFUcxpS96inQ
	uHyKOmp52NOVT1h78LYeMULnDkAH4FkaekLZ+O23sdoAV/j1tzPv3I4Cm2ucgshOXxbIARmo4+L
	pA64pNKqQVAr6iCfjfsrXFHJr+ACiwmA=
X-Gm-Gg: AZFdTZc39S3qFq5+vRG46xiM9EonzAJ2CBEQ0brEFDWhHt/mE9A3xgDWA77Cr4zNvM8
	Od1ybMrW9OrZMoGj/3FhOXLSEsBExWaDqgU0H5GyarjLxol8b96wLXzKZiJ22C6VpnZyxFj2v2d
	VxOH1rTYpgxiiMvDPAUkSeEhrfbNOkeskipb/zvzAr5YL1c3pvqPR6D8hKlE4ECt/EkaaqJfz/Z
	Aw64vRMw6aOJT4gNjep9G2GhIjqy7PTlhhabPux5gMDOWXnUU8nSexPB3Z/PJV7oCwSmr+6e+nS
	52S0YiNlKMa+9q/K2QHTw0Qgyodh5+cM9EOoGOC8WfNF93HFNG7yZtnUD191zwJPEST6AogCmLg
	LiAfBkdK3+sUP6/ypKmap7++SAQ7AVv1bqjsO5WJf1AvNfIFBdqgWf8EWCtXo9QmP6o34f10oL9
	FdF0OEHDADPwWPmA55sM6x1XDJV6uQJGoRZKULQVQTyD81YjVjkg2hEJkotraQkKsLyH0NvE435
	e63Du6gMXUFJ4r4jj4Icb5vpQiGOyxM2E0fw0b7DVcIImgaunDrs7eYfytH24kGhVHzSZEIS9a8
	Cmvp6CZIY5qRSKsEyw==
X-Received: by 2002:a05:6512:3d1e:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c37b6a6b4dmr839807e87.6.1796302891605; Thu, 03 Dec 2026
 05:01:31 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local> <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
 <axFf0BwAZAcU1mai@ashevche-desk.local>
In-Reply-To: <axFf0BwAZAcU1mai@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 14:01:19 +0100
X-Gm-Features: Aa3M54q_sj6JO2-9m45sWlfKrhTRMXHvr23DR3B99N1Kn_q1Bcl_Qjf2KouNbvE
Message-ID: <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:26=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> I don't. To me odd Link tags give no such a connection you have.
> As an independent reader I can't see it at all.

The connection between Reported-by and Closes/Link is documented -- in
fact, it is a "should", not just a suggestion:

  The tag should be
  followed by a Closes: tag pointing to the report, unless the report is no=
t
  available on the web. The Link: tag can be used instead of Closes:
if the patch
  fixes a part of the issue(s) being reported.

The Suggested-by one isn't documented -- we could add that explicitly
to clarify; I am happy to send a patch for that one.

Please note that the "followed" implies the order of tags is
important, which is why I was saying they should be swapped in the
case of this patch so that they are not "unreferred" anymore, as you
say.

> Doesn't matter. Link tag is often added by `b4` in order to find the mail=
 in
> the archives. That kind of Link is unreferred (as it refers to the messag=
e
> itself) and I understand all of those as this one. Which becomes especial=
ly
> confusing when there are more than a single odd Link tag...

As Mark says, those links that Linus was complaining about should use
msgid (that was the agreement that was reached), which already
disambiguates.

> Strange. If you, for example, create a patch based on my mail and add my
> Suggestion it's kinda common sense that I may or may not Ack this, right?
> So, unacknowledged Suggested-by:s are meaningless.

No, the point of the tag is to give credit to the suggester, not to
make the suggester a gatekeeper of that change or to force them to
review (if that is what you mean). And nobody should blame a suggester
if someone implemented it wrongly or if they misunderstood the idea...

That is why "unacknowledged Suggested-by:s" are useful (and common) --
it is to give credit so that people will send more ideas:

  A Suggested-by: tag indicates that the patch idea is suggested by the per=
son
  named and ensures credit to the person for the idea: if we diligently cre=
dit
  our idea reporters, they will, hopefully, be inspired to help us again in=
 the
  future. Note, this is one of only three tags you might be able to use wit=
hout
  explicit permission of the person named (see 'Tagging people requires
  permission' below for details).

For instance, I give plenty of suggestions in the list, and I don't
expect people (maintainers or authors) to wait on me to use them -- at
all.

There are plenty of commits in the log with such tags...

I hope that clarifies.

Cheers,
Miguel
