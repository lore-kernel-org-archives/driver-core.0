Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310699;
	b=f01dSO6bOzq0w/fYfdRfwAA1vPfvBJea3Hl3ZWCE824XqE6t+6D/2vgEEaw+6jVp8BvH
	 Nx+7gk8KOXzf9hZNepxkOHB9GuihHpy/w6E4c19j2gma5NPLsKd0TtToPpjhxcD3xIJ0O
	 lUJjrqE0RqzzC+3rUp+Qp2SzblzeoiSrpzC2kiypSiS6KwIeiEweyBJqdYTauU5HbUEbz
	 DtYEtxxZXcMy59cHvs/FnjW0YD6VL6WWGQ7+xAEljAjqNt2ah+Q9aOJbPSdtY8yQaJdbM
	 9yqRD4ReG1ZwP1bjFLcKGE+YYUsjHnvlKg7VhvzDl2HqZcEj10wpulUN3K9R5s/f6/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
	b=FFbtThbgAXTaOPYfoWpZGb2/udex4bNLjL1xMvMEpaIMvfq2lgbSQ6PQvaLIovpJpSnU
	 FCI3CWekKuW9bzE52GAibT27iG9SQZTE1hs0USfvipRmRs1y1IgMXrXUP5vdSf1epAkhl
	 Q08Sv0nAYxgurOcICOU2LPCdIg4Lt9JqelS8lfd0xKsJgQtGgoIKMYpme+2vl6CTNMOSB
	 IHYHCTqXyKI3HlsVSbTd48Ez4+XQa36/eW2HnNPfnGyraymeOW4DSYiQblL+60506IzAd
	 3s4kWY7nH00BgiRBqIQNQNPN6nJthRjiGt7+o8nEj65CNKh/Obbwmp1bj+V132koTFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLhlpQ6a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DA0606A334
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 15:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DA0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLhlpQ6a
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c37d5e3b40so69395e87.3
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 07:11:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310697; cv=none;
        d=google.com; s=arc-20260327;
        b=OLoyWwwGxxviX2M7Z+9JrnHCR7EOts+3JZffKKEjw9Ya8NpeJRWb4IUtVkJixdYK14
         /3dm24DUKgg7dW1o594pyhjGOfN3WvimIVCowHhl1uhtTNEhoeRw6pZGa39amsE27hun
         jxA2Wp4pNxi3rzIqAZhlbhgdSxUhA7V306p7FInHj9x7FP7jiyInMjaoenykFdlF2hf8
         NGwk3I5sxP2rakuEl8fhnSiH+M30ZnUK18JZ4569H5wd5W2fK1grbk5wm1rY8JpnW/x5
         EvJ8GyI9uWF/F/fnIShTAHl7W3Q1CHJyn4SJ/1/V0Ex6NYrB/qDeImRfbrgWsx+8SOxT
         ZjtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        fh=mCUgKtVEDCyU3Hu1Jo58te/YBCdX7w1MGb0iWdR1g84=;
        b=dFd2ZsLrAlA8C9Ze5DN6vdZdWXnonvvHzl4S/EHv6eRM5f+FePb8g2dtnJ0/Nws/hC
         h/+HvWAX/oU7SfJ5Op/dQblGNu90xHTD/vm4ZjqzXXGv7xcjeQCuJPp2yip20jcw4+KF
         l578+ngfwujiQS02pnOfrXz/ar+CNGl7wPgOZfsgwJ03CNWmKCv1uwBlC09K0ACXEBQz
         k//Doc6saY8AljRrQhhHyDk0/XMM53u2qsDZLS5BLssGCYmjqicIa1imE0Fbi8sBzM8X
         ZWyYFqRXUiwoctLKG7WwROHCVI3IsuaOzDHUzISkUFR4p95xae8o8dZ21HJpliieAcqm
         y/nQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310697; x=1796915497; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=eLhlpQ6ae/bW8J5Nu9eic4LVgsZ9nvNfDG8b3Xn50MyMuwW7u9CmawzfWtyoABy5aP
         ac7rm29pFXB5Ve5/5g9vPtV1FIgrvqiR0GGG/MT+ReT83PDivYxjybyvFG+E2RXb6SeG
         pa5LmxKgaxo3xRoZNC2whuIEnlZVL9bOpCYQQJ1DN2eUTq/3q7EoUrrkzqK3tWIK/44k
         MeIVlVf6uCdqNA97KIIN4WlZraDkvkZ+GtpssZss6Ne99zxrQShw+ECwI8CemG/ahcBh
         fb5E3WNHKRK7Tyr+u64JSPZiWoNyeAWL0ge7vTUo9WcOiSZ4NkVMqT6NWjWBrcS4dN3j
         OgkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310697; x=1796915497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=U1+SRQqSKyzv9FWqnf4d3Y8/W8SC4M/1c7kr/sasXT4zluJ4zGfpZVEp4FYHjMUYjh
         UFfWaOpcduW8o4xX9ohs1SNtK2rq8kqa+4JG7Mw4HZ/h10kFd8SURL4lZLOXMNtAm/Jp
         GItjwrYmYEh0lW7mIIBPOwvjeL2JBCTbpHpzmDBolwELqGJGM7oryskD4aCwTHETcoFD
         SxpWerJAMP+F74lh1z9x2hq5LrreXeMLLcsCCSEGLOi2P/Pfv9yiGKTFNpz1VtYE7aZa
         LVWQnKph5MW/+G6IiLJ2gh4gjwIqxzHT7G5Yod2bEIppmsaYlzHDuZ4y+mmBo6e4Y0Av
         Bp7w==
X-Forwarded-Encrypted: i=1; AL+hErHFiEK0jEAKQZatLL/UcqOpXLK8gAb+K85RKIy5O2cLiDcouk+NUTFhrdhC7u6KrIOFnKktHmU30e1ICA==@lists.linux.dev
X-Gm-Message-State: APuU4Z//V/Xdebsk3fvy5cXROz1E/jm67xrGcUDVF7lzbFSnaIAUczRK
	yTWQ3UUKTCMxKJVywfKTfAxMXEAI2Lzl8QPtNhUuKgq/GPtCVmK/awPWfZoRLgoM6WYGT0/34se
	P/cSlyORzEa0DjZsnb+kEUxHjP/6Tuuw=
X-Gm-Gg: AZFdTZeUe3u6FxdYLJ5+c6hw4GJVSfOnKyQ/tMtDWRZhS91KJR0Lh48GLVHKgH0nP3w
	JuL88JBF3M7MvJiWFCbE2X0aM8hhwbXl86y9wNqYC2PNwOvIKaiLc+kOVAQcJCXgweWAg8+6eqe
	kqa0FY+n2l870JUuV5dRXYQEFAz4M6+HQowaIUllvwMuH7QOsbHIwWDFakO5m6pMFV2qAyME5G6
	6rz5/qmNfjPbbgP8RDQoI5kPvhDwLEIQdPZ3L/Usgjk+V+Zi2Sw1TL/Fv62jysIXwPl/PuqS94S
	YQ4eLLExip23Qp5I6uTWiDBmmDq7AHoooPd6A8Km+AbqqNsIGgiXI/sTqjY9muX3uwG5FOhXckA
	tvtNcpRylG3EDH/9q+sjPCRQnc2yws3Mn24ZDzhdOY1RBvwo8LSuyVu/UTT8uwuCF/cyNzgDu4C
	xq7ITIOh1lLfMTj7xxkJ2sIRfv0uX5WTv+89UOy3QbYJQWZYG8trYWZZbTeWvuqAAK6/M4P594m
	j98vFIzuColMcnJq5yd5EkhSULgaOmtf+MyVp/HX/L1qRX/Jw1JAp7EfhEgJb+bIlYaPmo0
X-Received: by 2002:a05:6512:250c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c37b1a7a30mr869928e87.3.1796310697200; Thu, 03 Dec 2026
 07:11:37 -0800 (PST)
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
 <axFf0BwAZAcU1mai@ashevche-desk.local> <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
 <axF5yvztR_VnOXmO@ashevche-desk.local>
In-Reply-To: <axF5yvztR_VnOXmO@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 16:11:25 +0100
X-Gm-Features: Aa3M54qmqaa3L9SLwmsNpgEJCAfJKQHQjVseoyR6vaqWZALnn9F0xYTvJFVHEZA
Message-ID: <CANiq72kGySL7Sc4cSecn=AWmLBK5KjrkfCX9T=z83LbFtkt9pA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 3:16=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Please! We really need to clarify more to avoid such time-consuming
> discussions.

Sounds good, will do.

> Yes, it's fine, but Closes + Reported-by are distinct even if in a wrong =
order.
> (and even if there are 2+ of those pairs, but yes, order helps to connect=
).
>
> Link is broader tag. And when unreferred it's really hard to see. Even in=
 the
> above citation the Link is only allowed when the issue is fixed *partiall=
y*
> which means to me that the commit message should probably mention that
> explicitly and use _referred_ Link tag.

Hmm... I am not sure I follow or if we are disagreeing or not here.

If the issue is closed, then one uses Closes. If it is partially
closed, then one uses Link. Either way, it follows the Reported-by and
thus it is clear it is about the report. It is unrelated to other Link
tags used by the commit message (which yes, would ideally be
"referred" from the text, and ideally not placed right below that kind
of tag).

If it is not obvious why the commit only partially closes it, then
sure, one can add a comment in the commit message. I am not
disagreeing with that (on in general with adding clarifications where
needed).

Similarly, Suggested-by can be followed by a Link (the docs don't say
that, but that is my suggestion, so that we can consider those also
"referred").

And then there are the msgid ones which are also "referred" since they
have a different domain for that purpose.

And then there are other Links, for which, yeah, I agree one should
add a reference when useful (though not mandatory today, from my
reading of the docs).

At the end of the day, this is about trying to confer information
without repeating ourselves too much...

> No, the point is to have the same (or close enough) idea to be implemente=
d.
> If the suggestion was a doctored record, how can we rely on it? It has to
> be acknowledged. Or at least it should need an acknowledgement.

I don't follow what you are trying to say. The tag doesn't require
permission, and thus nobody should hold you accountable for someone
else's mistake.

Nobody "relies" on this tag for anything, or at least I am not
understanding what you meant by "rely on it". What do you think people
rely on it for?

> Yes, if anybody uses *my* name for something, I really wanna check that.
> There were several cases when I explicitly mentioned that Suggested-by
> with my name was a mistake. And that's why it needs the acknowledgement.
>
> We need to clarify this in the documentation as well.

That would be a change to the current policy (from my reading of the
docs, at least, i.e. not just a clarification), which may be fine (and
I understand it can be frustrating if someone makes a mistake with
your name), but there is a cost to require permission in all cases
too, i.e. it is a balance.

In any case, when someone adds such a tag, there is a chance to
correct the mistake, since one should be Cc'd, plus the maintainer
should also check the tags make sense when applying. But mistakes can
still happen, of course.

Recommending a Link to follow the Suggested-by may reduce the number
of mistakes too, which is why I was bringing it up.

Cheers,
Miguel
