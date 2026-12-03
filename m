Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299290;
	b=TjQHYZvyCEFD133Us46tbPK1IeS8HUCvU2jykhajfhtfUBj64kbjC/Lnt00hSCmIZkIz
	 O0B5BHW8JlIfyx+RsDm4rAQBKqoxjJr/l2IoMg8twh3BX/qAUFMlhApGHio0/WXi6uvFE
	 mz8qKtAD0KUJrgx7RZ0OMBbhTY11/TJhpHJKB9oyYpIrd2WhlR5zBnSf01duYKj2WVOMt
	 fhnfkUK86XEDJb42RXOw1MHK37kapxGGFZ9Mx77AyERPIIaMWa8DE6bT1xg1SrsgHpyXS
	 cufgMtT2BUdEBysr5fWSqNsbDikaXpFRhYx2/Me/YwkcItT8ywXXjoUmALjygsaLCNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
	b=kp8ZsAPP69ihDNYzjyykMPUHCSkEkjOY0eFfdEY4isO5UlILXVKmWwWdOfwTd2RPk9W0
	 s/HzibI2BncGTgDnB+3idp+OpGQQaJAA0YsPVqZmpuev4HYLY3Dr67t9QMeO9yatwm+c5
	 qntRIuEDpvAUe3cIRCc+gyHzMf8cJGwTLXKcGWi97LxF5dbUOKlgfj3nJy4zKV8gNba4c
	 y0KlswXkz8fbiLRChZSVOpAtWH0sS4TmMcfbltNCVTxgTUeMmAvY2Nmu5gGFDs203h4ta
	 YEdrEpcbI8S9zjsCw/TLNysse6DQTCXlGf2OFo4mbBzvWPMI5wQwjWJNQtXcu/aWh6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyI9bP+M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD76C606A330
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 12:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD76C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyI9bP+M
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be4716d76fso1426319e87.2
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 04:01:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299288; cv=none;
        d=google.com; s=arc-20260327;
        b=hSfyebKmrQw/jNLFphWK/DFRqlaGQ9lvPpSEoNr/zQ7zXRXnWg6p6SJPvAPXPTTIxZ
         gukWb/KHmAzu8JUar70Rp9Hmmk0Eu3FPRh9O4MuLh4rIm9DTlN3xv8DYRuTrkr63ghFF
         y6Ib7Yp0eakol8H0jGO9rRz+yn+QGncqeqOUDvF2WtBr00e1BPniaGuq2fXU0PM8OHFy
         /87rUr0kTjdnHja9ZJYeenj3G53h/Kv/jKBYgGn2khgpt+0siA2K5xz/SExVTpmVGsCA
         +2ayYwQQcZ4SDjhTPlKpWBNcTqVopUfEmSfRHjWTdhLl52rSTXnA8USlyMtda2Trzgaf
         2z8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        fh=GambwAXF/f6Fwg+MUhkGWsSD4LolJsRJEwRAKnupEGA=;
        b=rQxYqaFDJXUnsGth2lwOBUt7BGf3SxgSBCOHu82/reYCvbcXr1QDfLJhD0yWiNYxRt
         3CByeJVESS5fdA4952luTELZHhzdtJqYAamstMEJwHmP5xBX+jKOdt48vt4AMfjmhIBE
         big/E3DibLBlN1bNx/yb7mRZnArcikOSsMJ2ji4Pa95Ku9CgfUXTkAWLLIiF7zYzaqGt
         VC5Iyugtgd3H9dPFxWbvX0ZJWJj1jTF7AEPrJVTLsgbvv5kCFJqAKgijqlXz3gDEkjUP
         zDGiFhl5gHcY87zqTEL05rr/iHKIgxMHjfN4OOhW3kQ7hw2m/Wpc1cuupPrfqIFQssRb
         dguQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299288; x=1796904088; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=RyI9bP+MpzxLxP2fHy0kMKvrRjoGoRCUVleqY6Ok40mOCYRzBISu2tS9ixr5G8rzpY
         aHuMBMv8Eynf+CSV8qrHGcimtJev9W3/t029F7V8oR8nbogyMadVqjcJBByQ4bUjrWyb
         wdXLpX3jTknHvBZefJ+Y1PlPkSenSsnFFDYksb9qsaMmZKPh/8qsH6s4lcwOkEReCpky
         YU0wBSf7LI3DE8z3132DfxZYsmFl37r7yZKNAsoX80C6SuFdtACRvgVnWy90MxDhMPZt
         XzGYuA5flzC4l0AD3J01FrHWyVy46E41p9K3oP6fHT3lfcqUouTXZupoVnlWQKEHwEyE
         ZJ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299288; x=1796904088;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=bF8Q/0fXyEFiiY0gbojuSeIFL9Y4YExFCHBwW21Ktxr/IuDZlzGD1rHL0QJZS4QVUQ
         3aeuXfxgU/+fipLVsl+JWyNBJvdqUb5VTJzUI0TT3D/qCsp0FPsQLXOehNRf9I6uhcMa
         oAD22n7Zuk1zXtRU4AzG1yutcN1wYAHP6P2+wJW6TQnibrIR88AP4uvslrbvrlOwNZ0B
         DcWtWQ/u/ChsEJ/svt6wpYyvPut9fBatehgiW0TbACezYD3zJvPtblWBRzD2sRKe2l60
         rPKymBgHXbipwTRpULZXGcxzyCZyDBDJFnPWI0pYlKV7IfmCwfhxePgVH3RghjK9bzzF
         K0GQ==
X-Forwarded-Encrypted: i=1; AL+hErGTjJhpjgoYoP010zpAjXu2fgEqCZ+IAnJGxXGzNjyBPW4IwspdpNFHD5LbU7vrJrkMnOIIbedESwTIBg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+2dZj4NfdRv8o5HyQ30nC+/UaSf0K3/W3KXGYcpfesEogFjGqL
	zelrf6GdmcutR+eHuyqU8BshSmpg3ru6NbPRt0N3Usb8cgJ+o8Gv9scxdT6EyZrae4CmrlXUO3e
	RFgbiqvWKZKouys60L2Mm4IQVpDkD0F8=
X-Gm-Gg: AZFdTZe8FVymdJ+PpqdLNt5w6mwjFT4jyF540HDkmcuCFQqW+VO36FyzRC0l4jEZBxI
	DbR256r8DFAdZfhaTBIfnsUp1eGVTBOJx8t1Rvg+8/mOa363sxZ2qG1EPDP7/cZSn1wZ0yjUJyL
	JdbUEJFh89iaOb8Hycvgr0yLI9wK2n9DRs4o+Z0nFs8UZ4vPGmRcRHc6oAbi5uC2nFpXWzWfHUA
	xRX5JHvrglMmrJ5V14UKzkOMZp75hcvdYS6nzsjxBjTiZMWT81jwWUI8hi+Lr3en2MtZNl48SWM
	pO+qBPQAJJ9rr/cEowmDF9A7MHEbn6PZvMTjmOIF2pApjD5gEC0mF+6lTN4cWE16ZpWjeyeU+Ld
	VBlYKfYyz8AASF7sE8ilJABOHs+8cv2fJlJkx1TrQYZGMxDuYzNld9dWlrsOZvJi2Fl9e8BqqXw
	gh2BPb0zMynLuDqv7/vuI0mOmCBminDmJZvGzh1TNcXameQdwCuL+QiRLnXh2vl0x8stjb7J1lb
	66aPiEk27IrnIAsLQNubG/xC+iDq395I7iXxajw3ixHVzd9A1euY6v5hlD5D0b+px/8tmbqH3P/
	lydHqzHPnl8EXL9QJR0=
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c37afa9cd9mr631991e87.2.1796299287666; Thu, 03 Dec 2026
 04:01:27 -0800 (PST)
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
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com> <axFUz_LkQH-VHc8N@ashevche-desk.local>
In-Reply-To: <axFUz_LkQH-VHc8N@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 13:01:13 +0100
X-Gm-Features: Aa3M54p1o2XI7CtpM4yrIGw5XrbZ9R1HK51Oaht-zslwxQ2Q7ZsZAwMRpqD8E3M
Message-ID: <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 12:39=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> IIRC Linus T. is grumpy about unreferred links (links that are need to be
> clicked and time potentially wasted to understand why the commit message
> contains them).

I didn't understand Linus' emails back then to say we shouldn't have
unreferred links at all anymore and thus to have to put extra
sentences in the commit. From what I recall, it was about having Links
that do not add information (in particular about the msgid ones
because they could be located in other ways), and the one here in the
patch does add context.

In any case, it is not really unreferred here -- if I see Link after
Suggested-by, then I usually understand it is the Link to the
suggestion, just like a Link after Reported-by is about the report.
But, yeah, the order should be swapped.

And, of course, links should be referred when possible, i.e. I am not
saying we shouldn't add references like [1] -- I try to do that all
the time, but I don't see why we would want to add sentences to many
commits just to re-state what the tags already say...

> Yes, it can, but there is an assumption that any Suggested-by has to be
> accompanied with Acked-by (or Reviewed-by) the person who suggested somet=
hing.

Not that I am aware of, i.e. someone can suggest something, and then
someone else implement it, and then a maintainer applies it.

Cheers,
Miguel
