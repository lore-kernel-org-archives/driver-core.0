Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196987;
	b=GXiPjZ1shfp/yqGlxfBWeSGnGqn878SKIBdQ539ziZShks+r4vEYHoHD2tNALppcVvNY
	 TUKx3zuakY0yehwADdFmLoHALoPB51PAw62x/gAWReo+HpsjQtQVjUdrBpkBJdpqepSxr
	 OSzN5i3Nq+OAZ/qis+lCvobFd2Lep8QZ82Gx1KFmVm5qLRQgVxDsIBb+QkpZpMykL1kL2
	 Whft/X+IggVvYfkxZr37kVI3dpTqRkZMz65F5fN+rxHLVEqUBVKYVe5REduo3ejmJgZDe
	 st+Q5EwHDzJFZTmAL8gocwt0dfpvET1HCfScObh4kBP4NalK1mWwsF6xGtJQPJKg/og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196987;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:Subject:Cc:To:References:
	 In-Reply-To;
	bh=vgm8rbnE2h6VIc0FOkTZtRVetX3DeCZI2wDO/S9v6QE=;
	b=PiNk896YM5TJRgYKMaxLGkdlT/LKfsqSil2aVtnJds8Hms5CqhXyDWfiCPI5j1uloewZ
	 fwrZu2FhJS+zRR62S4zq13L5nmOlHd2l+EFW23BMeiCw0vPMy4GxLI7FhELdVtOmwD8gT
	 AW6QWpr9i1JKXR7irlkNLprNNSwJVI4tXYZyuq4dOnloy0CBxbP8qt5D6Rc9f6o4RvVCG
	 6fVRut0uktHYPi/T2Iyv7Zu/e++0ukNkIzonNjPZGYsZZy+lps5uvREhF18w9ukx0h/19
	 gDDtm/F2gL3TGgiIY0oOvHuqvOKU9ZOU2CblxowGxcLZx7Pnpgp0ouXaRa8gsu0gACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5f4BpMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCEB606A31D;
	Sun, 13 Dec 2026 21:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5f4BpMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA671F01562;
	Sun, 13 Dec 2026 21:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797196986;
	bh=vgm8rbnE2h6VIc0FOkTZtRVetX3DeCZI2wDO/S9v6QE=;
	h=Date:From:Subject:Cc:To:References:In-Reply-To;
	b=m5f4BpMOstRdXjeQkryJs5SqdaDreW1+kVI6ibXG7SP+oRNnCSlUCNeO5iTRF64mJ
	 /EXKXUCIwjYT8aol4DQlj5WfpNijm2F3r/v3r0JS7Uyoa8T/fvMMCt4/69YwLbZnFE
	 T3KpG/GTaLZjOu6x5NiJTexivbdnaDz61e0iI/P7iHWhyksP12MguUK2sLjnyvdRgq
	 f9xFt4m4w+Jc6vDxAqMce7RAVx2wbZNccCeljU/AuHFAkgTTNkJ+fh+/r7GB+DLoC2
	 jq7Gib2figBY6v/aiz8ceG19KSs11eKonQF4QAZDioU51yoODDrNndVwO1CvPKiUGD
	 wbKTwZAeyIcjQ==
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
Date: Sun, 13 Dec 2026 22:23:02 +0100
Message-Id: <DNJX5S13KZMP.14QF81CT8YGMG@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 <driver-core@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
References: <20261207033612.161242-1-tzungbi@kernel.org>
In-Reply-To: <20261207033612.161242-1-tzungbi@kernel.org>

On Mon Dec 7, 2026 at 4:36 AM CET, Tzung-Bi Shih wrote:
> Tzung-Bi Shih (4):
>   revocable: Revocable resource management
>   revocable: Add KUnit test cases
>   gpio: Leverage revocable for accessing struct gpio_chip
>   reset: Leverage revocable for accessing struct reset_controller_dev

I'd like to pick this for this cycle, Bartosz, Philipp I assume gpio and re=
set
can go next cycle?

Thanks,
Danilo
