Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832744;
	b=Y/6261ben+/LCsWVLkoquChzOibirGaSz16fdIIsBrJa2l8l3m/z9ajIEVudb1Mg9QT5
	 r5Ej+dhN0EU6RP6DwMXdLfC1gjS47Ly5S2A9MQNhm2NfkChzfFhaDWejqQKvbk241oGB1
	 5Ps78ub/rpd1cUdjyztDprWklOvpavTrWNkU704G7wZWRXguoTF4AW5We57Od9vxWGQ8G
	 8cWE3cOJp9LqZ95SHcqkfomAN/h4PT4fwbzcHv46U5miJQRZ4A2/GTVlwUmBE+2OK6Zp+
	 YKrUTlNFn44i2ddLCDmN86p1JaNa1IpOIa9Rpu5b1UXUqKhCJE/U6nVktkEnjPJPwNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
	b=mAsASICBFo9zuksVYT3IamJrQ/QIzhwizSXTtKRLFhDCuTi/Zv7Ga2y78irKtmDhapIj
	 irFHL7z9BNI4nvimHft2An0e3ZTZVQUuE/9uUrstE7/WPwcTFXrmml68oLqlyq+bT+P7E
	 14uRauXJjrOvGj4mbONyWRafC2j7OcNAiIaWK9fbU48SLoBqXQCluumS565x4Gw4XWeTE
	 xpDfp4/U7SVxy36hrwqjCg/gkuK3DegKQZBpOpRYcbvW2TIZXEYmdQm33CG0BFsV9SOB6
	 EI3goyA37aMWlZ6K/Evb+PGq7JKpDlczB+hxbLmFe9K9kVUp/4bgDl/Xmi00nlqe6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4vcPCiC;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B47606A334
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 05:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B47606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4vcPCiC
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab8092b33so1176389eec.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 21:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832743; x=1798437543; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
        b=D4vcPCiCB8JIN4W7p4H/op4G9bQDpW1/jEElwx0vJxqx7HWWzljODJc9WTxdAm/jQv
         tMlUelLkCDKgqoOzrfdvf83uVt+kW+ZQNafhBLiIOR4o8rL66WX42Ec4BwSLEXPvYeQX
         vPB4pyMD1OXBohcIf+ZC3ZT10+h2FoCgUsUNngDxnGj4ubSLIOfSvO0HIR5TWFePxutO
         iFYsejsxiCgVawD+AjX9eS+boXjZY7+L5rdcnZvWeJUvIP9hTPWIhkNagjEzdIiUCJSA
         0Hi+DRwWiiwJuSsjB5vXE7V/r1LAu5upU9q7BkhMtAc7iMRPfpKmsgllQdFE+rMV2HND
         xFgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832743; x=1798437543;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
        b=jt8wrp5/Gr+CRbUR0bwOpUWNDVLAu0iizw6/ab+qKLaUvXO/6woiI5y9sM9WKCAw+j
         y7zvEvRHRN3Tyknxqi+O9doxYxE7JsEN9BKNoAi3ZA/HPzujJEMxSMec/utB7DP9NvrE
         HW3byLV36EUt3vZcCpwMf/3f1TDw+9CVBcvvpFnGHB1nq/YpYCwx2YL72umdbjlOqvhr
         mkM9L7hyCuFVQLf2JVIk+iMjxfWfDStHWcje0naNR/D3HbGzCndoS2hm8PLg2FVpQ2Zz
         DsB7MT1gWDvncRzJJMWjGi3YxbvExGO3C2fZP1bPFlg3vr1Y0WwURj2BGB7M7jNOAiM4
         RgIw==
X-Forwarded-Encrypted: i=1; AL+hErEYediDiIJqPPZqd7x/V+wWlab5iRRDbCUgObum479DG3JDwpLUu67kaHN9DthBdbo5ADyWBblrjB4u+g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGqSo9Lr9wMRg/thZQ+72xVaEAyBwNaJff+jHxr+FmFs32Yd8mI
	Sp6mvFi+MejD6czsUS0HljHl5QhMzhU5plQmYThfBWrerSN35NXYv+t7
X-Gm-Gg: AZFdTZdZQSOI+MMjbr8bMTSHiFNMvbtQ70d+tQqS8wx3Dxe4KyTNnwPTlJdtPfH4gSm
	ngZcQbxTFYlACRgOoupKLazmnyrb9eS9g2nbMWAcKVOvIIImmwZkltRQTTOd0eWsrCRQG7j3Gxc
	AokDSE043w0sb8++/QYJWnzzuGeJxLv07h7mfJprmRbHfFnqcjYKWUiT01Vu7MJx1gdnKpn4d6o
	9fFlk+9KoREbbL1UT0pYvcY41/vl7ROlN7t7C20NYOHx8ySZXIGaq6LIqaj8rbYQHyNRueuTrCU
	FN+vJGsvwiPeY46B4Q5u5/NfdBx6useCNz2iOgw6ilSB6ljiIBePlah5ZMN4CWVV0TBD+aughQu
	w2nTlQUJTwOS6jKVjvMihSm9az91t9iKoq11/Jvwu13Kcj5JT/tRCD9j5d4TNoeUChoSoELvFaF
	sP59WnvZN0cYtcVv4bsmxyetgkAZ/RgTjU0g8l3YPVChgrPTuUJRAqN1mqSg3pZY2hZd5tQZhuG
	kxrZzMEXFWPLXwm+IhjHn8bqwhQiL1AUxTjXxkL6HBb6rbIKcrm3ohWfPSGiU7WVsyV42h2WI4B
	uIzM/lbcBDewajLEx7TADlJt7lCAEodoxKdVqFOnxUIFGQd/k8DoQt0WEYH1z3cZCz7lCqnjk3r
	IuiLuVbMTPZXnZb3ptdAvftGiZxVpa9CR78MK
X-Received: by 2002:a05:701a:6999:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c4eecae12bmr2449955c88.8.1797832742674;
        Sun, 20 Dec 2026 21:59:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm20814952c88.3.2026.12.20.21.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:59:02 -0800 (PST)
Date: Sun, 20 Dec 2026 21:59:01 -0800
Message-ID: <dd4b40fd5c64af616ae3fa6a70a71e71@gmail.com>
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
Subject: Re: [PATCH v4 1/9] software node: return stored argument count when nargs is 0
In-Reply-To: <20261220101410.70485-2-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-2-cyan2254650260@gmail.com>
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

On Sun, Dec 20, 2026 at 06:14:02PM +0800, Pufan Jin wrote:
> struct software_node_ref_args stores the argument count in ref->nargs,
> but software_node_get_reference_args() ignores ref->nargs and always
> uses the caller-supplied nargs when nargs_prop is NULL.
>
> This prevents callers such as gpiolib-swnode from distinguishing
> references with different argument counts, such as 2-cell (offset,
> flags) and 3-cell (bank, offset, flags) GPIO references, without
> querying a provider property like "#gpio-cells".
>
> When nargs_prop is NULL and nargs is 0, use ref->nargs in
> software_node_get_reference_args(). Existing callers passing a non-zero
> nargs or referencing zero-argument entries keep their current behavior.
> Add a KUnit check in property-entry-test.c.
>
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
...
> diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
> index cf495e67f0..99281e2d34 100644
> --- a/drivers/base/swnode.c
> +++ b/drivers/base/swnode.c
> @@ -571,6 +571,8 @@ software_node_get_reference_args(const struct fwnode_handle *fwnode,
>  			return error;
>  
>  		nargs = nargs_prop_val;
> +	} else if (!nargs) {
> +		nargs = ref->nargs;
>  	}
>  
>  	if (nargs > NR_FWNODE_REFERENCE_ARGS)

I agree with the bot here. Overloading nargs == 0 makes
fwnode_property_get_reference_args() behave differently for software
nodes than for OF and ACPI, which return 0 arguments. It also forces
patch 4 to call fwnode_call_int_op() directly instead of using a public
helper.

I think it would be cleaner to export a dedicated
software_node_get_reference_args() helper that uses ref->nargs directly
without falling back to fwnode->secondary, leaving
fwnode_property_get_reference_args() alone.

Thanks.

-- 
Dmitry
