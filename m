Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953592;
	b=SsRDU/jB5hUm8vbl21L0dFSE5BDvV4WQmDmkznITiX0Ma/4+Zc8szsB6c2QQPv9ljDiJ
	 cqJO2L9yzODB/0cqe52QrFRnHzTH+bB7k2YEmkCiyZa0/WDoT+G/JHnvCC1gOulPxPzoP
	 Vk9gUt4v7rRUXVKWvpEGA0N5CuXMuHWBHukdi2J6V0eR5c0vjVYZs18/ioWzWmDkk7KW7
	 K9fW7uPhQ22SrD87XEVpFzANpWrpJhvkVnWjKZ4pJIIkLs5Hcc/wCs6/hVUcLm6r0mZ4F
	 kHj1lJ+J8N8lc+5Y0r1mvK/J6CP9pplCmk3y83i0bpcdzAISyuE0mstns8LQbHNyeJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
	b=TeJ5TlA9kR9j23T3HinmNs4mdCfr3oDx2WeoateeK4VBh39OevmRe/biE8sTfU1AeOeR
	 SFc+2kzjeLMObQJmn+O6L1c20oUmktnh+qatBTHLTDPtpi2VZjG3PSFMnVGh22h7nQXF5
	 98aPLckKeyCj0irWj4hPkXL8M/hi4WSZ1Eo4Dp8M4O2nKYq6+fyZDO57Ff7d36iRjPPmd
	 uEy6hwibdtLXXBtXtya53ifIXkoONHG/PpTmP0+62TMDzfwpxyBuFIOi5tjMbRWuLuiRg
	 4DQFyH/2T89xd9XQkjb/C/nkP/gOmcvW/6YqsW2YFMrmVVbOl9xyu1HDsudtLNAIrnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BImJ0lMz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52800606A32D
	for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 11:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52800606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BImJ0lMz
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c10dc41270so9892101e87.2
        for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 03:59:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795953590; cv=none;
        d=google.com; s=arc-20260327;
        b=BW5dUQ2XEvAjF8e295YQQnXMrllheXadXsD6WVG0lhGcSaWUgU8cK/eNosduGNEOZ6
         guUK+djIBv2kchAbbF1bAI0pYaSKwRjBw5fnYdqgrZYizJ2I5AhLOXlGj0tCihAgBsFW
         tU1Dj7icB/vyFjTDCACaoKJn2f7lRpVVqdODoTDzjimJsdCEkfMRfl44ymfwZCTvkkWt
         EAm+AFO3gYW/iBQh5ByKKP32FcIcJfgEL1EI2LF8sgO084rLlt1vXqm1CzWO7Jg3U/vr
         s7HHJ9iYryXR+boAcAwm1OCEsO+69hjoP5Hor67H3Nhc+TBkGzYhZr0xSmBSG8qfsBFN
         hVnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        fh=pqxJ6MufPAWAoWFjvb3B1IutgbXc4LX6BWKGb1KV4Jc=;
        b=hxJyg2dYDf3vZTJ4PetpovtwWZaakMj66l8rM8TyIMgJ2AsV9/uckT1P5NQiM41jXs
         aIBSwa6Yj3+Alw8mFoRAa8t3yoTpldtMR3vsRJdXC1Jgz/eh8o3m6enSWsvJGjO2i+XZ
         XiCU/RuM4XuTLcmxz8pO/gHFAjGX0t3pm1oZOeXpLydZ0NuGTnFjBUmuJjsNsm/2i9Y3
         OKWDqu6reJ2iLFJ5DB2PGv6qKl7Jha5upaWLIy4y4ZKNALGDXDCW01XTf7aX3/AQk2PH
         qW2aKR/4M97kSEfO3aekJ08cKUVYgW1FqM8qj6kzHCuy9/2PVSN+cqnb+Q5nmddkfGVe
         mpQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953590; x=1796558390; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        b=BImJ0lMzqBexttijDJIYnZ8hnP/klE0ihEuYAOMCKkEK29WjKA2IQJdkR5j2EpKN/w
         KWubd/l0+1oLfAa+KYC66Q5bdEKaXLzf/iu3niQs3h4mMRyLsO6JljgxlAeTPWO8yTt/
         cPCRI/Jq6uK39jrAs/StTCiOsTsNCv13Vpvid+W9SXEPBYY45kVEJS5a6eZr0TpZrsws
         +vICIZhmaClEQDi+BgSDgs6tl9WWXr8OpANJ6JdhMDkG2kkk5lHJYn8o48BkL4UxCV8L
         zaW88rmMySRfNTbtgskhHMjonWShr+drlRV84NTle+7rkTTVvnRlf8V8Wt3KLam0DAsm
         IUow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953590; x=1796558390;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        b=MSQCQbRvFVgsM0Q14ULSjvseM3Si5Lsv6viU7pN7oradKVPx9YFvK++rLv7utuZJy3
         8Em+hM2qfDm1z/bGKNK4OqORb41LVC8A92iTpJ+JOqARVFz6eUVX1pe9XFptZqhMAsHj
         6ttohYKgm/l6DkeoMtikkMyq0BBHfySrMMSSDFgKm5P7lrQvJOMByg2AWagMYQ15QB20
         QyH66iViipCtdJVTue3hNhXTVRDDWZDG1MF6vqcaA4BDJh5NKU4SDsG+kY1pRkAt1QxM
         Msn11agQgpZ3KRVqNl9m33G0qGZLowdyMtT71WKVZGwsJllhHHaXltpCkS812zyvqD1p
         yamw==
X-Forwarded-Encrypted: i=1; AL+hErG4wQY8mYDv2jLxtlZnpVdTScAKswPMxkV7CS1a6+eq60bM7cHU1l0+ctrdeD/sjWzMzMUZod7wjC6Wxw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8K4cy+3VlwjGmaIsuD7T69GlYCMNtN58yAMBUlb9TWHx8BDA5C
	gnDklWC5yD5l6YqcvwOOmLOau490E9dWflQ2Flhr+ME464XfCLwDvwr4tIw+wy3AvVS3xrc8Cel
	YLXYD1e5h49gpGa95FjIEAf1pJ4jpWkc=
X-Gm-Gg: AZFdTZcXpO3acb/bwZQVII4zDz5cCmY3NquTg9EZEqGiJcjM8D8ZHQ0s5moZYaLuRMc
	T35rUUGPhyDw1I4fd8VQ1/L+RaR5i9r5tkjCLdFKkymLeNr+XJOInEzdTUYDsbZU/tdTYkNrez6
	YWnHj62/PlymOJ7tiXXVC46vmSG8Hx1ItXaT952cZwalCDRwQvyoqbIgsiX+1gD4EbcAhyA7Ogk
	EqwhapKpVd+nimyDvNiCSTOqQXBKS+8NYLLQAvjqRDmObWfhTDAEkTf+qS3zIe1U+PyMQwF61aj
	qJVhT17W0aBUGFaUH3/HrpQf+pfGrD2E/eGwGRzytCDipAdpkHwqWoutl7Ue4zC1sMzbSni5E2V
	W3iEJD8sc9lQZMtvP8Fhj2+XsfxakLLRZwyI=
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c33a8b0b9dmr2673718e87.63.1795953590261; Sun, 29 Nov 2026
 03:59:50 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125-regmap-kunit-val-bits-v2-0-81db3b79cd3f@gmail.com>
 <20261125-regmap-kunit-val-bits-v2-2-81db3b79cd3f@gmail.com>
 <awbk6Ah554O_Nxg5@ashevche-desk.local> <awbncgC-qNTtr_ID@ashevche-desk.local>
In-Reply-To: <awbncgC-qNTtr_ID@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 29 Nov 2026 11:59:38 +0000
X-Gm-Features: Aa3M54pJNmGL7GNHYqoU5uZCBv49Zyhh3_DEdTI7G-WK454LKrd__T2-LMUzvRY
Message-ID: <CAJsKa+5dvApyOapLg0BU2mBiyoOpNUcK1kSJift4ofiu0j+Mew@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regmap: mask values to val_bits on write
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 13:49, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > no? In other words, do we have cases IRL when val_bits > 32?
>
> But this question stays for this check
>
>             config->val_bits < BITS_PER_TYPE(map->format.val_mask)

No, I could not find any. Values are passed as unsigned int, the core
formatters and regmap-mmio only support up to 32 bits, and regmap-sdw-mbq
rejects anything wider. GENMASK(31, 0) is also fine, so the check is not
needed and only val_bits == 0 has to be handled:

if (config->val_bits)
    map->format.val_mask = GENMASK(config->val_bits - 1, 0);
else
    map->format.val_mask = UINT_MAX;

I will change it in v3.

Best regards,
Raffaele
