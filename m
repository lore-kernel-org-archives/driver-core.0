Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559505;
	b=NsU1oX8a7MqCFCzl0rNu7TZynbHXeD4TutfO20aoYETUZq+oSgIOsUM6cMoseuy+dMkS
	 j5JxTgOoicmR47T4EHy/0krYLGaAjvl5xrncWFlEiUHovoiOjN7O3mdKlKpTW45JagNrb
	 e94MyYJUNXvWMOV3GS4xiYDlTNj+UUsjMht2QCjQL4BljayztswyxDAvarcLDHKZCinVS
	 ldrBywEM8cZ5ecGtzzGDp3k5KxLsWys9tEnFe79O5z1j0Bvo08iaFlS0sy706YuNdUejT
	 /wNzuz39s7pRTWEFUPpTC4rqDfLIJIUHQoJwu9Ku6RkH/gtk8Zl3FHmGXscJF2GbNxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
	b=lNlf4v0PYBh1AtJFOmEMvwAKakWZ5EZ/91bRypB1mm6uXFcJFXG/G/81eZgGmiwe+wkS
	 IWX5BBw9ha5MG2l8lMYAR2TChm6sONtFG4mdYzkpgN2z42nWvzrp9EAfUSdjmU7GFlWom
	 PnqROXKdvK+109vvSvSptYTrB7/o70NjPGAELzxd74wZL4qiqITtrCJ9CiIVSHQ9Iy+Jv
	 KaDNO9ZhmUa6WVoNXKT2UGSevZvNVuKjEN21zhWM+vLuIRCXNvN2VxArr+lCEk1Nhahrs
	 t5P/8cQMXVv3o7otJ4ZB+SXqz/To6VTZI3RVA+RKfV+aKbB/y1rJloQ0NSlifa7HZHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyHUjwNJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974B9606A32F
	for <driver-core@lists.linux.dev>; Sun,  6 Dec 2026 12:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyHUjwNJ
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso1839974e87.1
        for <driver-core@lists.linux.dev>; Sun, 06 Dec 2026 04:18:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559503; cv=none;
        d=google.com; s=arc-20260327;
        b=FuZQ7LCle0hF3gb23e6bk6/+0yHpTdMPYCQH/A5RBWq0pvxcuvHqQiqc7ab7bwy6eh
         OguFFj5npoW8OwWFP8LCKqP4uDE7Xn2+4iovhxH+6mDv2yPomLpw/m/nBFTuNJrnyVn7
         n+JvghGw9xzJf78VbjuuB0vYeq8UZ4UDq2+V/7nfc6nzbWnEMn6u33lbVjWaKfPQG+mz
         FUi2cuQfBZRi3/eMvS/SYXJgJFqhrhOswz1pIgOgERptGQAAkaZT5UGM3KlsaaVlKESE
         qxGK3gJ/0WmsmaUyxXRHyJLke4HTsLTwp0n+iThWxEzWRiMrozEkgG4rIWZf5T7RMRIF
         dpFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        fh=QumCabS/2VBiLCxvX7A6KTgVMHQEHBptqaEdsQ9o5tY=;
        b=Rz3uHKxBQsZ24uk997IdoaADYBFYIrnbc1khxFnCNmMjjaB9rTHRQMBOf2mH9uj2/d
         1rbj8eecKEFshmJq0m7Ka9U5ceeFmBYyCVe2zI6q5XrR+ulAdP6am21uDxCA5oANyeqy
         DsFj3H329WImnBYCEn0VssQoMoApM3/HQ12962eyKxsuh6se/VsvQgyqvOKRPKQSxi5H
         joM4FDhwIlU+P9WV0VssqB5dJYz3/8DIs4Mb9vtos9WPwhFd6wJV6Tveyg6HGfh6f9jO
         HiSs+oX2xp11chGzKHQrpEhzEA9mIfNkO2copCLNyc29Jhz2e6y6AwDYo/aUBoNqGMVP
         FhAA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559503; x=1797164303; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        b=RyHUjwNJGj6+CXJzjH73cFg5RJWGCgSY5uoz0/eLP9vjuNVWKTdAyPh0C+opKzgJu6
         IcxsKf/c2p44b9wlHpueKQTu6Chvu054SZK1NBU+orqVsjY9j+gFkwmHHFYQyU50VHlF
         vs12PHziZekLZgYhWkqJBMt5HlVaXC1F+LGAmYG3gEJ9YLVfwDGUrPgJE4DBorc+RtkF
         sQyDX2rKnKR2O5LNE2p/rh1B4yOfd/7zg6Yh1ZtUe+ltuajonH7Ll+8sPI057bxEP7rK
         M8igJI8Zm6pVQcIDFwnIZUUOQPiCsoMbVB+a9wOtTnGlIwINifL/e22el9OuI2zCdHlS
         RLDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559503; x=1797164303;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        b=mdR+HDscdfQ/8aZwerrmG2k2jci+BQJlZJrHYKYo/nQ9LaG/KiGaRVypqPk4cPSiyP
         hiWkJg/SHZ9hXGJl/ooJCKVtnj7GH4pv1R6tn34vh/vPapnrG6eedJUiAp4YlQiKAS9o
         MhAadcdT7TsUN8OHxvnDSKSH4pzLw/RVAj+xtVgQq9GC3UoTT6swk2K0KjTm25hb6Rn5
         Q9whUgc7QqH6cr+e9P7x+HPDJA7zfbcrIdaDRNjUOvufT6pPp5vf7XbRcJke8dmukYjC
         oHaZY9T72w9Qug+hP2Tq+1/A1YUgamWbTxTajDk6ZyIcg9QUHHa4xlx63Bt0EtPJ4y3h
         kv6A==
X-Forwarded-Encrypted: i=1; AL+hErGwMSMraxuyfKIam+6Gsifbd6iOTndkHi8rySMnF7W6KNRGcXYoQgSsh5/wR7XsSY9azMPzH4w8ovmcxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvsGZzuzYOd3dJhBGlmrrsACXKU1gO8qbO743R9knb4q3t0XLQ
	8tXsYmzhj5FvIb0AAmltQDhDZziCqKZ+YfGg+AW3n7x1wsm7yofdaSWad63jeuob8bDi+qC8+If
	yLfECWtELhXuk1VvG/ILIIrWHowcNC3g=
X-Gm-Gg: AZFdTZduiLXfEwTe0kPznYgVrPF9/VUbzRoNFWhKmmbLH6z4SUHKjloYvslNf8N4h1z
	kFVDdU1WzkPmHc438llbHeWS7KKDHYESBTcQHca/aCz5+94T3fheckKQKu2oMr3pbfAzKXd/yu+
	yf8+Lmvg3HuLJ2nyk2uwAZq5ZXgJZSuald1paBFYT5qUG/9aNRH2bZsL8rm3/OztqYkL9RkW6W9
	Y5whOOwKeZMurUDHANIYFJyjWfcFtf8ZPtoJg2E0ng9E4rGn4p/KXI98F8foiGn4nIk2u2B6vcw
	ExmYcpP4tYcH9ZPdzxO39TzeEVa3xhjS3V2Zw4vpWUKMhPXhBwTst+32uJ6TCnnxkKXdehhZbBW
	zk9oi7KuTOFFErgxIhZw94itd5IvqBi/9Vic=
X-Received: by 2002:a05:6512:124a:b0:5c3:7f98:6db8 with SMTP id
 2adb3069b0e04-5c3861e7c86mr1664973e87.66.1796559502580; Sun, 06 Dec 2026
 04:18:22 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-2-499917221d04@gmail.com> <axE_q4lxaX2PxV8U@ashevche-desk.local>
In-Reply-To: <axE_q4lxaX2PxV8U@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 6 Dec 2026 12:18:11 +0000
X-Gm-Features: Aa3M54q1SxyxN6A1m-MZfjUf408Qfc35m2NymCANHQGpDDswvx4oCqkO3czF7dM
Message-ID: <CAJsKa+4-mNxO883fph1qJ9xPUKDDQ_NGdwEZBYg5oqay6RYAZA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] regmap: mask values to val_bits on write
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 10:09, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> s/are/will be/ ?
...
> I believe I asked for a blank line here and split of the AND operator to make
> it look like the above.

Both done for v4, thanks.

Best regards,
Raffaele
