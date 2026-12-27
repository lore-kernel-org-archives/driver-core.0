Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351220;
	b=Fo7OUbHMvEAp1LmJ6YtmGcHAekO2R1euRwJTJTv/WtF8LfLtwilcEyUxAg6Z9NGhY9dk
	 p3p7zlTcZ+sgDFAwk4azwOaSMDQACj9VOktUHPxF8xPXo5yO8/C0RJpDi9USGgWgEHBEo
	 n1ERVPeU6CwwB9+EspDDlEf2RsByL9/8lPqfa05Lb+KAa+5azS8sMxeoR2R4K8QN2G8vO
	 gSHlb5Lnu5I3kbIKnieYa5l3hh1XMgJ4el+SN17vbVoxyXh3pi9Oa8C2hPsQL9S67JPSF
	 5x5GtK03ol0U3GSTGZwo4w/7SDOczUKcrUEnFKNl+QC63V6OYSRNgc10pzATz2NQiCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
	b=ResGSVDWQtSB4Bnj2+XyfF4rOSUVyrIkNPa/j5fHloGwVXc1FGjRXJHOGtPib9m5qI28
	 ckETfrRzcy5MMUVLL/3pViFbbuPuwEXLS2yWJRM83dxBme2jd/vdpc+M1eOuU+5locpyy
	 Ui1lBVq6R/ZEsncTBpUN7SmFXw6R8KJxpbTR1uj/IkDcvQdlAz8oV4yTtqr7F+ITcaDwV
	 pttVD89ZqpY+WTKYBT/DiJpdp3u7AbqYWf052dh1j/4pIvdveNkVtfHGjmI8JudPM/gng
	 AzZKHrHxHTJ0itsMoM2nnXggK5YPqD83uV2fqTLqLLxmbdYMYnhXFES0kB+NgfFcIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOw9tZ3A;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C0432606A683
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 06:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0432606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOw9tZ3A
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1d6231bbce7so1792841c88.0
        for <driver-core@lists.linux.dev>; Sat, 26 Dec 2026 22:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351219; x=1798956019; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=HOw9tZ3ATrOr7e3I7j1aeX+kkFiPZmBJ9VA/c39ME+8wavqfalAHbErzgmPw0i4yGT
         K41Sd4cGzne0Uzpbky7GyZOwgULFaWdev/xFdkWBMg71NgcoZIMLJJOlS4NZsls2T/oB
         yXwAnhdaB8gX/PiEp5Ffvr/xodyWPkHAEpjbNYl/GTjXnkRrfB4mYQKp3iSaC8+p3rmX
         g8ocZaHq8GXNTt4uO7HdeiiYucFLyusQWqVYU+If5zI1r158sk9bmOlhgqCdQF369s+q
         QKBp77gZz2VaQUQ13i61n+k/nUrMC5jJGmPDI2LFnMdnG296fPqN3b4xK68ucVw8d3MA
         2rBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351219; x=1798956019;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=bY1pTAeDHeNgtJYTva1yAGsJLWdJZKjLDzAD4+fgpGGzz3opAsfFuDOxzhjqaWAXU8
         q/13oxomu/I51YJMA9yGHPkGEcNXmCyRr5dyx+en/boBYmu6oKiZpYT7ebS1FSEDI3L7
         iODSw+QNA9zJgCLvCanzy4+a+jQDU/VeAgEC8A1ynQNI5liL3ywZYoBuKKBjDq4Pu/E1
         vcogWvyeLVqDV0eXQjq8epHrn2Aa6Og0s5Hthab44haJdYw+7UDr5VYvDgwE+8aXh7kq
         AgPNVPPgQBJJSEjdnz/xkK6nLR+vmXQeGOPOHQxnct06hR4ZskQuppKQGF9EyEXY6/bT
         f8Ow==
X-Forwarded-Encrypted: i=1; AL+hErGKfJx4oTbP+3T445GXtY+1eOOWeCgCffR2dn8nIengsv0SCNw4bRAlUzUcwYRzVcWQEbsC6R3DqffcAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG28cIFJ6hbPG7MlOpwMVgeyT8c9dJYi23bPiyxkzoL8NzUqIDa
	SPpt+S/pmaSJrEyZLQyYNF+tq/QvR8wg/dOZY/uh/ew+On7aioX28xMt
X-Gm-Gg: AZFdTZfKkRnl/DdNQ2+O5EJJd5/cGyB6d1VYBiIMWF77WUTAtAlUUggtsIS7XpEDmYU
	GmiEqUo13i09YCwSV7pj8eQNdirgEjIBqllO7BR1DcbEEl8Jp9eOQ7h5xlmm6YSexpCLmF2QH2E
	huJl1Fi3BnRHzPkqrov+IHrTYgVULVloEMZ0V/wiC3zuXS7R7gC9axuDHfBCqZJjU7zcUPTS+MW
	9MXv9j3CF1D6Eqr6VxLxkOv/N74oCTpxcgo2UumvvTYO1Euvk6TssxcVTKSJ/q9FAaOCcIhX9Ma
	S77BH8WGDcfQ9YLhgjRviE/ZtSmRGTcD6cNYQKMjSM7MflCHdrO2rhSK9iJiuP9I2rZm4wlRD8k
	8xGaOnXuP17ZEjWbYuqochbg7Sa6CSKzedEA2huJm6m3B0I52ZfB196DZ7RlNmppiml64mGRBXT
	4HVgk1+l2KMRlGfMbsK6qCyLgOu2ZHlhQwGyrM5KLtlH7kmt897HbhcG/C92XYunsEQRImTwDd+
	FoAGm9b+2YcZcMoU+upzvnAZvGkJyQYhTi8foj8DWQggT0Mq9r5xRm21zJbJpi2dtdvRkj5LjpP
	kpBAfVtjtY2Ns8x6b4qgJ/GbJ+HYpLrVMWHRenbwIRMpGRjxccNNpH9Z1REDtLNTqtl8tpszxY5
	ePS9IiWAYSAN3js8=
X-Received: by 2002:a05:701a:cb86:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1c9b893e7demr15812470c88.19.1798351217908;
        Sat, 26 Dec 2026 22:00:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm74160311c88.5.2026.12.26.22.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:00:16 -0800 (PST)
Date: Sat, 26 Dec 2026 22:00:16 -0800
Message-ID: <f8c0b248c4b5740043911e91e8430d64@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sá <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sebastian Reichel <sre@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Nam Tran <trannamatk@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH RFC 22/48] Input: pm8941-pwrkey - support devices created by the PMIC driver
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com> <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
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

Hi Dmitry,

On Sun, Dec 27, 2026 at 05:55:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
>
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
...
> @@ -290,18 +292,28 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	addr = of_get_address(regmap_node, 0, NULL, NULL);
> -	if (!addr) {
> -		dev_err(&pdev->dev, "reg property missing\n");
> -		return -EINVAL;
> -	}
> -	pwrkey->baseaddr = be32_to_cpup(addr);
> +	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
> +		error = qcom_pmic_get_base(pdev, 0, &pwrkey->baseaddr);
> +		if (error)
> +			return error;
>  
> -	if (pwrkey->data->has_pon_pbs) {
>  		/* PON_PBS base address is optional */
> -		addr = of_get_address(regmap_node, 1, NULL, NULL);
> -		if (addr)
> -			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		if (pwrkey->data->has_pon_pbs)
> +			qcom_pmic_get_base(pdev, 1, &pwrkey->pon_pbs_baseaddr);
> +	} else {
> +		addr = of_get_address(regmap_node, 0, NULL, NULL);
> +		if (!addr) {
> +			dev_err(&pdev->dev, "reg property missing\n");
> +			return -EINVAL;
> +		}
> +		pwrkey->baseaddr = be32_to_cpup(addr);
> +
> +		if (pwrkey->data->has_pon_pbs) {
> +			/* PON_PBS base address is optional */
> +			addr = of_get_address(regmap_node, 1, NULL, NULL);
> +			if (addr)
> +				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		}
>  	}

Why go through qcom_pmic_get_base() if you are already calling
platform_get_resource() here? Saving the resource pointer and using
res->start directly avoids the duplicate lookup and lets us drop the
dependency on soc/qcom/qcom-spmi-pmic.h. Something like this:

	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
	if (res) {
		pwrkey->baseaddr = res->start;

		if (pwrkey->data->has_pon_pbs) {
			/* PON_PBS base address is optional */
			res = platform_get_resource(pdev, IORESOURCE_REG, 1);
			if (res)
				pwrkey->pon_pbs_baseaddr = res->start;
		}
	} else {
		...
	}

Otherwise this looks good to me.

Thanks.

-- 
Dmitry
