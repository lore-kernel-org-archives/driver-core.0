Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495876;
	b=msUrsAsjgAVuAkXg6UiUQC4PORGE49B2VZz+E+fvCJKiWD4vsfkZ0dTBLGjg99MQPM7N
	 WPLCLEVv+bN0tyxuKd8W1OEEWQecBe+Ik+CMsSbkE1ynj/TNvG4eHUjVEWt5qybJ3KAsF
	 3vjachhfF3tfElTxYW4IFX8CLPKUi8kYjlEjqCD907spmigwm159OgKobOJ4SCi/RKf6R
	 ADlXSrQYrTuEntzIbcx0JGvUn126BoouPODqz1p6DveVJa60CbtkimfgUQ+3TgEK8dVGT
	 JIHSg9F0NYhQwYLx3bRN7NKFTGmftxCZjCf8FRSBxBW0ODD5UYMtCCqdPFoQeCM2XCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
	b=XjdpAgRzPNo42np39/pfayrhQOlgA6yQildXIsdl6vNzEYZAcwIdg+6m0ALPBgLaLDh0
	 QkOJEwSLA0MlBouvPsqxd9ADpKkVi+7jdiNT67sBi8alxMLeAwMvO/FjCZlIE7FAyo0WB
	 IjBMhalKrkWeLTXqKZRqMfvb/hM4V6R/UHnQFNknxpe5DLIF03BFISgUKIjy7VMlaDJXa
	 J+bHrkPArmo5HLaNXE7kqyjM3z05hDlRWSu3DMbfd0RfqW9XPcUCPSRTQOvoihJbEky12
	 i9hR+6oPjvcItOfI2PYLO0Ii/zNIOMJfLPYgtgCJ2VmOJJTGquw48ZsVpKRofwubZSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZphnLPI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FF2606A682
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 08:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61FF2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZphnLPI
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b028238edfso647501fa.1
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 00:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797495874; cv=none;
        d=google.com; s=arc-20260327;
        b=Hz26VakFx0cF+jnTMOCTHhNMHRs2m0NGByLsp1Dq3ePcWM2bogqLNyF07a45oXM7i5
         3vw63WJ0GM9lBLgLT+RxDUxmh+2S4DDPSpLOdhx7RXXwUbObKZKTOoG2QNcPKXHdW7Nf
         9cO0DJiZV0iGpBXXM8rUv3+sSDBojZdjMGEg9RBCZsptmMGvBh/8rWaHMcyouKvx6SPA
         6zw0hQHpl0kegm58jFYYO8v2YHW2L/uNyCGh23yHQxgCgGC/PAPObmaDYiJW2fJLLcUL
         DCC4ZGkwmdirKYbeTOTE1NnX7Twwx5jnMtXE/Of85glFPEyCvjVgoQeydDiA9VjW8NAi
         c3Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        fh=SzL3ActcgeC1EdOqDOCyfNBCZPK7YO5VTq8ihPPDyEA=;
        b=OkuinCy4LtrVpEYgxzB1TfTPYdId1zAdiWc/H8RRajmYgeh+/qLxf6lNyn+YAdd+cG
         OxVL0e0sM+MRksR42W5/JB60QvumqhA0qAhsavXvydwdnCCQJ/9GOsssAvbZ4/jkOwbZ
         y17rfs57JHXW+RNd2Khl/MNSkUbjvoQcSbkttOkBbIFnRaUb/0AKQdgI6OpiPHw42PaN
         kYwZA2jIQwhsVIY1QzkrV4QpiQiL0Plc+s6hY1CUwf2ash51FxN2hD42vKmne6tfOopR
         4C8uI2ESL3ClboR/Cf1O7YrnNZ6XSaBFQG5opEXRB8uV3mjrJiIgKb+hOzapujyhtsU9
         gldA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495874; x=1798100674; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=hZphnLPIUG1NGTs7FjQjowEQtfdIWkos6zrWFWNK77PtDB4bCYF8v5CT8hZK83rRlM
         GUyc48VpM4kud68cLuuCmZMaMu1XvHE3STRybbOKcKCaRS2NMxNU3U+4HeMybqjB3Wkn
         5a0aNXXsJiXmkQHiMqYZ80axQTo+miQ8wjLQZd5DFry/HMjbzWqoehi44X+u8N66hcMm
         PrQdDqcMiIceYTgPyYGGt+y84JAZPoxlexjU5qKHXE/BQgSp1YIgrFWUvuqSJZtN9Ntj
         /T8dUT4gfaScNjWM5dK2TRTZzJRddhtT6l3Qr2rRJJ5OY2xxAid2jR/hpNwhU/5eXGKX
         F6GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495874; x=1798100674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byvyccWtSroyGgseY4Jjb63LsInuo1pyHIFy9O9qDxc=;
        b=Ur1hgDV16dSgQi9WESFiJisAquVnyGtaII7Ar9ZCbyD/5ejriRS+5UDrWVB8g1607+
         Q309/6N08fSsPRKl5Clvkwcz0lLIz8d4WcN4RK0BCyNBiQ+Bsav6JKJlfrE8vNITK7kF
         0Eid/8rmo8gerjjyktUtV0cs9CBjEZ/ls7W/qGWWQIbQks/cZLHNREh0CXt860qlDgnN
         fPGsOeDNwoNBlWAvzcxi28AZh9OWnDKvcaQlhrDK8GWQwKvjvGq2rCnKEcUy0oPfRW0Z
         jFVTKi8wKHezrtNnzj121lEgASy7mE4JjCAfTyStcM+crVq0nNeQsuZ7J4NIwl4If+TN
         rcLA==
X-Forwarded-Encrypted: i=1; AL+hErHHlkFHl6vTCMXlrAlnArdROKn4aS1jNPMtFcs2l/sCJ1JPuEeVQ+5bFd4DOjESkLFwle38fWQsAO/KrA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEcicOMX4vAT/nvGJjXC0UHPK5aax04fC/JFKbeTTO58YCBJbs2
	ZyU/5/jCY5vesDJyRUC+2ClmxC7fKqbd0GIbyUSIAmPwqWL+XzSheX9iv3nICRlyC0aoFfgTwQl
	aHfedoZESyIsiUF0uI/1A8Ru0E4plMkQ=
X-Gm-Gg: AZFdTZc7rORO6Hs/cRjZjhnkS6eYDGreNkGIrhMuNBHdu8RfNvjBzaQp1fPLjmQTLiw
	Yfb4itKMzx2vkdlBtD6FiTsB0W4cp/CUZThPewhx/k7hQzKJA/t97deRJISEgz/SL+GpbTPkZZu
	Ti6iwgISgaU069Y9jaNJtCchzaM6BzrYYkdps0qPmWzxi8vnRmq7DZB8a05ehyTEzTBFIa7A/LW
	ciVwYglTyluz3oiq5zbWnh+CDQ/7ETqigr+ZrkiZvD/Jr+Z6k1DwK9MkvyKSPPiNjK961F5Pklz
	+X0+3UxKxSpqTy2cWlVv5pF46JBOZsmsPNuyrREPItetakdzjDyzaTFXU6/jksnbZf/DPj5Nc7/
	Kbzqt97Fqv61W+VmL95Y/sDfIytXEcz72OMO1u9lJaaE/ZLOTuTT/8cdVwIlH7go/kQtaf2Ydy3
	ow04LeRROMfBb6/DbzEsznSyHDM96YEGT/X+0xMu3CiGLF05y3hvn5gPgSHVGND1TuC+PboGMM6
	pp4xp8BKdgmVOU+TOpcvZq+L6taE8BrO05mM6GsnyAnNbZDM5pIugo0zMtLdMH3rblWf9wwh2sO
	D5DPLpOlDXCQFoc5dOI=
X-Received: by 2002:a2e:bf07:0:b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3bb9ec6a0cemr1877281fa.0.1797495874336; Thu, 17 Dec 2026
 00:24:34 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 17 Dec 2026 09:24:22 +0100
X-Gm-Features: Aa3M54q7NKPcFDjLU3dKJywA0HhKMmROkPYQ1YvFltAI9IFi3W-fjCBGIIEenMA
Message-ID: <CANiq72kG8q6oqsS7ddx09OOAS7NRJ82a=8_g_J2jmiPXrQ_8OA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Rustdoc strips shared common indentation from code blocks. These code
> blocks have a "///```" instead of "/// ```", causing the common indentati=
on
> to be zero and thus the leading space of code block is not stripped. As a
> result, the rendered docs have a spurious leading space. Fix it by adding
> the missing space.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

By the way, I requested a Clippy lint for this a while ago, so:

  Link: https://github.com/rust-lang/rust-clippy/issues/15023

Cheers,
Miguel
