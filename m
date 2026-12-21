Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832980;
	b=V+9u53BBxdP3TIOeVNmqW/Geb9nmA3UwAgo7vhS3pQQgVAXuGklUkJabCADrxiIsKasE
	 bl1Zowd3NzlmAi75GmJQtrpVQjgix1YIeTkoOq3oYlFWUpXTgsGyBxIPgnSL/7I+mJupN
	 IxovFJ2wBeO0YtOS1XxlPe2y+GvOK8l8vodNWybPMlOcPZmTxkrGCGPsF+a8QZZuwvYK6
	 sUZO3goRMD8VQWWDoJm7Xw0cfusqTCceIM6xCe67XA2O4Si/x8RpWa2fWgzDr2PL9yC+l
	 uuB9/Utx4l7bMWHcdmYZ9GvhnvQdbzw6T8TSyAnXODB9Gp4Jj5BbeLKjsb9L0gOuO4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
	b=FZN88jb9f+RrTI63oU7GF7Meho1EOs193NedcvkMdUVWoaSE49OWZHYHg45ktPnuViQX
	 8b+1nYcz60f2vMbUpvZ+yEBvPgqLUJ5ZsD0+iT361GeyxLrDujDG9ncc5xJkTna1xYX9S
	 3IxY/pDeQiDriBAm8lPISBH4vnsfokOuqZ/4sI5V7oGUzs7tQsmVr3zagN/dRcaQ4qrTy
	 2JQ0OlXpaRxvgqO7/6WJb/Q2xilgSmuV0T87BdNCMOs9s5vQctw46+MyLg/nWE8SO8rJA
	 jGTmzoFCSrTOkouXbznFCvNhxXY2Cja1UKEKCqDtt3nPNLToTSNox3P9Lol5WXcOu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6LmK0kv;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C62606A334
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 06:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C62606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6LmK0kv
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6635177c88.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 22:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832979; x=1798437779; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
        b=u6LmK0kvWdsjIrT3sEEB/20aYvDWCwWaHhc/2hUjVnHZqBpMf99ybU2tJ7/xQFYMNO
         cKIw+cVPm1oXvbjX+nXDZbCQrpFfFYBhreEMvS0H7fBnFs/9J4XSI2s4lNh7t8I4wCdJ
         yj+Z2wg0CnSfx16kmRvCqC3x9dRLrFViBURT5qgDnEbjT8cLjG2LEvObscrjt7I+1s8s
         K8LaX+tsuFZ8O9xphcvQUTbIf9ApkCFv049s/ORP4G1FxNJobqSf/RVYhQlKoR/cH5YE
         +pvPmAXIIkbPHvGLV1xBXGIUD7Yhcj/0TD4O604fQbhe+LxWehx3QM8pwP8n2rm92sLz
         YgNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832979; x=1798437779;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hN3kXwKDdN49mEJpr5RUgg9awtsd7Z1RKpDM3oBuStk=;
        b=nxslnrmEOuE54/az+F8TeppoatnOV37QmsPncm8WIJtvi5V/idDI3dXYTZLELwqFd9
         6Gs2dRBPh8QkKp6lrRM15theaDe2sjMg3d2V3D6XiBzwaCFxDoYhCwn7FV1z/9tp8U8r
         qJwbFf7FvvMGws/wS1MDz3yFhEGhN5ETPZShgkTpHYwjI6yY1KFnHiw+QHYD6JjoEmOt
         Gf+enrW3/mlYcebMwFAdmBzA1iVw27Ds9uPw7WAgaxJUqvWH5ioPejzSIWXsBtKIM3K4
         2TR7lAAcveElGLXEwWtyiS7167C1HmSzj3wr5gHV2mQtKbHriSd633ToYf7LyQUD6r0G
         6Atg==
X-Forwarded-Encrypted: i=1; AL+hErFPd/RbvRKPiacSYk32+3U/+G/5qE0OzNVXNHqetko81gQzRuDWOG+cakpafRAqWnuTER0DZcpVv3LIUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3IlQJ6uwscxm/M/CfT45lQ5gtPFM41c2MCt9UEdsafJm7b8WR
	nPeNRwAuW4QivjlUyrq5myj6I+SfSMPoyeEYeJU80/PUmZG5MwktMxIW
X-Gm-Gg: AZFdTZd8uevnxQzkjtyaGMlY86g08owdiIys7cXSmdcD9Q+wRvl3p7h1OVtbit9Cq6z
	I09zQEuJWxvXWiA1ToEyXewL4tlnTgGM/n9HnnfqSLdbvcw3mKDSA2ly+aiF8Q890J1K7511giH
	GgFCiRmBEVcg+6HLKzYZhQnt5nxSE0R+cSykNPALW0ptmkNKo/oo1ajkqVEkg+dvz4Rv5EM8yRn
	DJDM5XgD9QLRxwvKpQaPsbPRS6pNm5uWLtOuZ2LhHIye2sLWsmH2syJlRfEA4ewT+Bo5n4GPrnb
	yt2m7SUtN/bvJ8XKf8r8jUopysi46qsV7+6uHNRUdZh8m7qcBEWOd5TDCB3esPhV0rsMEwiKik2
	JnmSX9Z1VdJ9A0UxlgcSEgabcEAzk5gBai2UpBtm/sLbLYh2BvPOefBojNFcplz4ayzk6vT7bUg
	aSbduzvpRImMc7j95NMfB0AzvpvySe3rNUPBrTjB/Ehbi9YtAiA/8KCOr0hFP4FpfCnsgKumBCT
	/3SXwQPv5ZQJXqG+Vdmtu+edFXeULeLf/dSDF6Bp0kzz1NIPRddT2imSIBOBgxx923vjKGwenh1
	zZgw71KFRFpTMwPfaVN8SoPK7wQtTyXTSMQzrHlrmNR62VM0bTtPDq+WphgLgr40IimzLsZNg7B
	uhfVPjTTaN6I01Xk=
X-Received: by 2002:a05:701a:cb90:10b0:1b3:a927:f17a with SMTP id a92af1059eb24-1c14dd4c74amr5731751c88.5.1797832979449;
        Sun, 20 Dec 2026 22:02:59 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm20645546c88.13.2026.12.20.22.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:02:59 -0800 (PST)
Date: Sun, 20 Dec 2026 22:02:58 -0800
Message-ID: <e609899fafea2bcb4ee5da6bfbd8f57e@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/9] gpiolib: add explicit bank ID to gpio_chip and gpio_device
In-Reply-To: <20261220101410.70485-3-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-3-cyan2254650260@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 20, 2026 at 06:14:03PM +0800, Pufan Jin wrote:
> +int gpio_device_get_bank_id(struct gpio_device *gdev)
> +{
> +	return gdev->has_bank_id ? gdev->bank_id : -ENOENT;
> +}
> +EXPORT_SYMBOL_GPL(gpio_device_get_bank_id);

Instead of exporting gpio_device_get_bank_id() and having reset/core.c
open-code the 2-cell vs 3-cell SOFTWARE_NODE_REFERENCE() branching and
reach into parent->fwnode, I think gpiolib should export a helper like
gpio_device_init_swnode_ref() to build the software_node_ref_args. That
keeps the encoding in one place if other callers need it later.

...
> @@ -1254,6 +1271,8 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
>  	}
>  
>  	gdev->can_sleep = gc->can_sleep;
> +	gdev->bank_id = gc->bank_id;
> +	gdev->has_bank_id = gc->has_bank_id;

Once the existing multi-bank drivers are converted, it would also be
good to warn when adding a chip if another gpio_device already uses the
same fwnode without distinct bank IDs, so new multi-bank drivers do not
silently break lookups.

...
> +static int gpio_chip_match_by_fwnode_and_bank(struct gpio_chip *gc,
> +					      const void *data)
> +{
> +	const struct gpio_fwnode_bank_match *m = data;
> +
> +	if (!gc->gpiodev->has_bank_id || gc->gpiodev->bank_id != m->bank_id)
> +		return 0;
> +
> +	return gpio_chip_match_by_fwnode(gc, m->fwnode);
> +}

If the finder takes has_bank_id alongside bank_id and returns
ERR_PTR(-EINVAL) when a chip exists for fwnode with a mismatched
has_bank_id, gpiolib-swnode can reject both 2-cell-to-banked and
3-cell-to-unbanked mismatches directly instead of silently matching
bank 0 or deferring forever (see patch 4).

Thanks.

-- 
Dmitry
