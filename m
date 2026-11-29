Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795935067;
	b=OIHPiVLU0L62awmBmBm0ENMuOTcDA6umfCVOGxHmwyjbfXsCaUtqqDvVO0TOvuir17Za
	 QvKLVHDpfiOnW7+W8XxeUtbM5YmNfvwIo+7s/va0F7PL8YxTbLbmK2gfghMJgAqN0ezIL
	 Vso0HbG01TRpoppKa7uhtKclR6Cw+k1nkYvpo7r+bBYV+brtsccoZP69AVvXz2LzSDzpP
	 PTG9Pyrm2Zqu2e2qgV+VRa8ma+KI+bxyyofHzjAP9KeJZuNGvOrkaAwkfYCakVC7tcIK3
	 9qi26OSkhIYdrfvqd3wlKxBHvBgay62123bNgNWNA2XV7s/PIR/DPMS4+dJAOONpUng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795935067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
	b=AeKmxncJy8etjsjC5ge/ZmttuYrghQgzk7Z0UJuOIgX31RQFaNaXlNCOx6z0V2j1e8ko
	 G7bfsooFK0/dlI3S9nC5bEXDXUZPl7pEl8uuTKlVG5xh7okoC9Y2LQ4iOdX5uAllzTdih
	 Zg2CDsJsxAetW86G/UH9RuD0i5j7IyK9dAqB7XTQ3NvJzGHhXtQec0vsuJlQWC3w5OoZh
	 4YlvTghTop0j4aO3ukHyi9j5A6c7xet6WxKLW+eCEKPRq5LUgR2hAQWy+gnfa0NMV8PZE
	 VS2qxJkqHufceEe3v9BZeWa0Ht1PK1k0E1cb1H7L52rUX1IGtxDyTSLeSq1zwFQZZhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSFHxr2+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D861606A324
	for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 06:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D861606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSFHxr2+
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so13656736eec.1
        for <driver-core@lists.linux.dev>; Sat, 28 Nov 2026 22:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795935066; cv=none;
        d=google.com; s=arc-20260327;
        b=grxCC2CXVCAhj721hq94Ce4h0GD5kTLVKY2R0FyYSY+c4Gl7mtjGEA0AqhHYmOJVfz
         InyC0NDnhuiMNiOHfZ4p8LlO99bIDNFAuUJF8V9CKUKLxvTkyRdje8qPRW3irMqWoDWL
         p+/qc05I0sxV6yR6X6SZIQH4U6OMZ9Fzpbro5NK745MZFotBZ81UcYdtdEj9t3J6C0z1
         8aBsG+6JJ15Zkm0FUo4dSVPUjPOLlGN1lrEO/FwZLCzw2lrvUKEgW3RPPH7e5DHAVS+G
         cm/hF2sfm4SJxQU2QHmvpNi1xyeM7O2Jcf4vcRRnD1btm0XetDucxTbIJi66lFUIj2f/
         VIdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        fh=vCzTiJ2gcrbbn/Yr9aObWD4YKXktUpnGJuBMgNCPC8E=;
        b=eHTuKB3zPQrMz+ipEQV0x3fcobL0wNueazxTDny4aQNlbB//RD6Mnhm5X20Lb3j6qe
         ve90ZbAs0Z88XjV7h4X1FggpXGJVeplmRrTplzvgLkc0TE1o6P58Wm8ZvnUvwyOuapNw
         cBE2zIrPn9uhGYUSyHzXVacfm7WlEPxZu+Qh01GwDZMfPv5P1YyhcqZUjyTbPfqXJIs9
         2q4CKKbP5c9C9gcPpDdRT8n8Pl0FyVN3942Az9YS84AnmXjEdL+oj6FrmTFOt9MDryO6
         hB6lNT9DGSO9e/owg9J+iE4feheIlccOPuwyDv0d6B3m00DxMeD2HLtG9uhAININV/f6
         9A9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795935066; x=1796539866; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=iSFHxr2+sO3/D58szIf5C+c8qDUeH0VPAOx9ssxvGlvyytQ7d/2ecZwQvY1T9yPhu2
         XNZdfPTbZWEPojkC+WA0bBuu7oZcTeuilxl8QgnZegloiZGqeWCOpdwJL/JGqml+4wZJ
         O0kyOI3+X1dqzPTiJ9NuqP9CDKz6d7YxqhJB1jF1263AO9FbQThWCJxKMQg7W05wL4yG
         PeJ6hDEot98tqa7a4T1VWxPXYlF18nppeSFGJHb94eEagyWilcp8PDkamX1X71RDtyah
         VDeOZeA2ff1BKgpHB5W/dO5EUe6cfylLmKxTdhKpryXZFMRoMCj1syN8OoTrHNChqP5H
         GGUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795935066; x=1796539866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=g9gSfG7irtkoKHs4g0JlbFeaJ6YTzxUrWB+2e4EIi8c0+DoNgkE4x2B4ZgBtlkw7kr
         xcGiYlxk+6pxNE2UQE2rl2d/N5IoXtewupH8SvYflQAnDseXJmCWaKusU/34l9px4cfc
         3rWCrpKblAkfJefh1HKLOKA2Hr6YY3VRIOnz4UyXpVwpg7yvaZKRpOAFbaIwHCoH799W
         iM3vvx7HgiJGHnpjc1Ye3caxSDQTZmf5lTXq8xfg2K4zI6nO2GZhR3GECO/PAugDe6NV
         IL22J5QaC1DkZShyhjxEZzmMSeGAZFYrGUaLBypxk937sTerbnsri5d/bYABRHN3ffuU
         MQCQ==
X-Forwarded-Encrypted: i=1; AL+hErHWNZznqbOIIKeL5hXQ0zy7HEg4AuPvo+pS0Q7Uk3Bhu9Gy4MglZbBlGf5gZaPBlF+YOylLElU6fEFpXQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+cEe+vYCaYl1ivFnH6mZWNOtSIjGpzgJllvUaUl7EBuSZwxb4b
	SzBxthTTYt+eOJEeioJtcpl/sBJXxu1CXVMMs2m7djxsMJAS0bVlOQoKoQZdLauK7JfQ4hMMz8y
	Vv5n5C63+26C7aTc1+Ud55WxVt4P95cSHpd6C5PI=
X-Gm-Gg: AZFdTZfL023w6Z93G/MttC7MU4nozDSrajQu2XD97p17oCLrePoPRZzXfSN9Ai+iqbn
	aSIrhNdDFhZnu8dGDqlpZlrIi3ZkSx5/ioniwyWOzcIs5EhAy9mqB7nucngC5NOYe89qLIkfepU
	RrpOo8ztEF8xIZEhEenHYlQETKwfF7s4kM7pK6D0hAHbZtMpXZk2SoIKFQqscwwiJG5OQnOYmWa
	uz42Z3RVo+EIBDpGxP79xI3n2uwGj5H6CeenR0a33+ujojHxzsAKnAZowT4gU7qLEN+g7t/UNvB
	dk98Wlx82j7sCq0pEnPdXrKvaW/+i8hCQot/3F4mkQd25MWEd81QbnYBaC0/mpQxQ0wSG9zrTjP
	CgRvqVzLClTiWNJl3N7It0QyU+JowLaDfZjiZ
X-Received: by 2002:a05:693c:20c6:10b0:36a:15ee:c20e with SMTP id
 5a478bee46e88-3869a150409mr26456734eec.33.1795935066509; Sat, 28 Nov 2026
 22:51:06 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125072124.2997511-1-prasanth.r@lineo.co.jp> <8497d7101dc7524be91edbaa5a9face5@gmail.com>
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
From: Prasanth Ramesh <ragaprasanth@gmail.com>
Date: Sun, 29 Nov 2026 15:50:34 +0900
X-Gm-Features: Aa3M54q2FQJNN3q_psb_b3Q0MQlfvUpxHd3osF-qzEHeIEqR2QLsibhmNAFeyVY
Message-ID: <CAG7eodFoS8bihNBXPLJZKsbNiDNiho8OjWV2hciwVAB5UTOdZw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Input: clear the wake IRQ on unbind
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Support Opensource <support.opensource@diasemi.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	linux-pm@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Thanks for the suggestion.
Patch https://lore.kernel.org/all/20261128232509.3175087-1-ragaprasanth@gmail.com/

It checks dev->driver when the wake IRQ is attached, as you suggested,
so the PCI WAKE# IRQ is kept. With it, snvs_pwrkey and rtc-snvs rebind
on my Sabre-SD without driver changes.

Thanks,
Prasanth
