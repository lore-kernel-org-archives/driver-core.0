Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310346;
	b=zacV3pAKPN9W1CWTkOrv/Rt3pUiEHifmxkm/1/Ic2MLwCpwSaR6CUBSoVM+QUrTOf9Cp
	 IWGqaDHv0F6h1L8ZdFSJ/gF3KYUREaE1zv+U5OTbkQRLZgJAF6j/jDyJjcxEwv1kGH1WP
	 cNQ/jQRLk/K4oNzazwqhoNOpeZEhWK49EkIHQ5Yno6nwhjvsbRBg62eeYKJBYQ2AdRyMY
	 GzNnLrS+OD979dCPBSHz3hkMWk7mkutdopGQpetPa4d6ko/gsa2k3TomG8ZpbZnCvgN0L
	 ZacO3BFTJ26SdSy0qMxm3rM1tWgGu2cGDCKkz6kCqKf4kvSG5jU4p/bnu4cUbSA1kNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310346;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kCeCjKJR6IgSku49uqkY+S2WMK4tq+XzDIpUUIvvcoo=;
	b=EzZ/7NS94ZVXdXDE7HUl45n8+JB6gEDdyDE1+DL+d2TnrZhnh9xAr8A4GUZACDe6y1n7
	 eIGdJnRrSlENeq2BA9JH2NniNUHhvYjgDRvGvHnDj9SWw2xuFS37BO4Ypreu2C/PtlpHc
	 cSq+wWBiSXsGji3YwBe/v6tpf8qYhF15gUVJxD3TxzPjJSE+LL2WvaGOhXfwVyH/Ggdqx
	 mNgnhtMYEj8PuMGhSPltZzynS0ahNVZQWpoYaEOoFl322h02DapDVwkJQdeM9EZ+Y7wNp
	 JdnNYC3G3JXVKT7gDgf2ynBKkU8YKkGLVCeRCz0V4I+kaIOwVtqGAkzQKCwoT+E8nOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE385nBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24ECA606A31D;
	Tue, 15 Dec 2026 04:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE385nBz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E069C1F01564;
	Tue, 15 Dec 2026 04:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310346;
	bh=kCeCjKJR6IgSku49uqkY+S2WMK4tq+XzDIpUUIvvcoo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nE385nBz7/W2O9DwjDyAo9dN7SNwe2YmPQMHuecIQA2oGdD7X3m6XaAjYYZdrmApS
	 KOQpkEYnCvIoX4s4ruS7PFKCQ1Y8NhgwG9uY2msfJSo7rbIMl6zCMz2BrCYXLHdmZe
	 fi6UuMKOAjuCmFLjwyk2Oh88ZHAL/mVeNeTpDXdQkoOAoCpgGaW/S4BTRLOW5Rei1x
	 y42UZyzvp3L9YnjtuQnF/uK/QxgyOU3sFh0DCuRC3MYvirFvmv+8k5WTcCsGnH3JdE
	 rBnRvfobgcRxOwqF+PgyI6i4K+3AlwzCZwU0E6HoTkpKjYh/yHxtT8oz4+Wlny8+Mi
	 SfI5NWX34OLmg==
Date: Tue, 15 Dec 2026 05:52:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yin Li <yin.li@oss.qualcomm.com>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Ben Horgan <ben.horgan@arm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Jonathan Cameron <jic23@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>, Johan Hovold <johan@kernel.org>, 
	Conor Dooley <conor@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Drew Fustini <fustini@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
	trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com, 
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>, Huang Yiwei <huang.yiwei@oss.qualcomm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
Message-ID: <20261215-petite-garrulous-capybara-bc37c1@quoll>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>

On Mon, Dec 14, 2026 at 10:55:33PM +0800, Yin Li wrote:
> +  msc@0:
> +    $ref: /schemas/arm/arm,mpam-msc.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - ranges
> +  - "#address-cells"
> +  - "#size-cells"
> +  - cache-level
> +  - cache-unified
> +  - msc@0
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    cache@19870000 {
> +        compatible = "qcom,nord-l2-cache", "cache";
> +        reg = <0x19870000 0x2000>;
> +        ranges = <0x0 0x19870000 0x2000>;
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +        cache-level = <2>;
> +        cache-unified;
> +        cache-size = <0xc00000>;
> +
> +        msc@0 {
> +            compatible = "arm,mpam-msc";
> +            reg = <0x0 0x2000>;

So the same address space as parent meaning it is not a separate device.

No need for child node at all.

Best regards,
Krzysztof

