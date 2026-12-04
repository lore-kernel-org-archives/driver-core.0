Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410766;
	b=lp9DNT4weraXagS1tFVVxvs3jmzI/N0QoSqTGWXU5gvNHFAcTt750g2/IrnUeEpjlEdj
	 MgVJnULc5duwfC7+5XhMGMAW7kM6gC31jJtHpuS9dKxc9shMmJhPRVfcs6ZGEag889sg9
	 om+vol321IsLLbVX2gyTbcLhiyiQxjPvVKAmjo0Zc4skf4xloa86QAdh/pQr9CSIFAJZc
	 D/ENF09XegapVfxPsZAV48UfldBdgCiIaVLTgYihYj/NlRQ2xnk83+03k2uEIJcy1vYcv
	 yebBzZIpQCSGG8xjMytPeqAxvjUsSu8Vvcnx9H/k8z8DkiEwYAoHvnO6ytBIi0QjvXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410766;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t2iqR6Ey6a+r8PN7YM+w9RXLDOloF0estjIDEjwntFk=;
	b=RG1Xn5eJpBZ+dLz8AxhjtjLvSdLPX/hSapOaVVKZ6JoFFGAXw8hPAuLtnAPR6VG8BZ8m
	 uRVj3mFOCwJdGLM7NQPu2dJC9NdYb3yTcTUA4lrL1HG6MbWldtTSK9mbbPGX1Z1VLlfWm
	 36NSekCrl1bmLqgjby4ALU/XUF7Tufgd9H1hLSAaM5L4d2NjEQp5LjGP/F4MFtQoOjOn+
	 DcN2o15bYHXz/jFmfJoHcTzsXwLn+eAQPJrh1SQtWSXe+Wtky4jEHJ4jk0toDmcMwxOn1
	 PazSIdofEl3Z7RYpHMP0Ngus+jey5XrddOu+n6Wz20vU/h0cip/RE/kphrNYfV4yuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=thLjX3Lx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2CAD606A33F
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CAD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=thLjX3Lx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1AD9A14BF;
	Fri,  4 Dec 2026 10:59:20 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A15A33F7D8;
	Fri,  4 Dec 2026 10:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796410762; bh=iGSM77hJYiDa3OvM5bZndkjGTKDQg3C0r5UQwMBME84=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=thLjX3LxYNbl5twBkDSJiwDUUUitjn+E9F2k76dIKiNItnu539x2D5ZPwFuXrEWL1
	 p0IVe1ing1oaVHwtF4yZ7SFkbdHvSYecfZGwnQjRDhatL9RjSEpznNRkZNdatTjLnv
	 srvY5djI0Sa3aFMps+rF9Q/EEMCaFLABfFOxJfC0=
Message-ID: <77b863a4-0809-4e67-832c-d8aca811c3cd@arm.com>
Date: Fri, 4 Dec 2026 18:59:18 +0000
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 8/9] iommu/arm-smmu-v3: Add IRQ mapping
 -EPROBE_DEFER handling
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> With the advent of GICv5, IRQs mapping can fail if the interrupt
> controller the wired SMMU interrupts are routed to has not probed
> yet when the SMMU driver probes.
> 
> Handle -EPROBE_DEFER gracefully for IRQ mappings failures.
> 
> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> ---
>   drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 43 +++++++++++++++++++----------
>   1 file changed, 28 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> index 6d4520c47308..602a31ea3bd1 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> @@ -5779,13 +5779,26 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
>   	return ERR_PTR(ret);
>   }
>   
> +static int arm_smmu_get_irq(struct platform_device *pdev, const char *name,
> +			    int *irq_out)
> +{
> +	int irq = platform_get_irq_byname_optional(pdev, name);
> +
> +	if (irq == -EPROBE_DEFER)
> +		return dev_err_probe(&pdev->dev, irq, "failed to get %s IRQ\n", name);
> +	if (irq > 0)
> +		*irq_out = irq;
> +
> +	return 0;

Might it be simpler to just return max(irq,0) by value here? Such that:

	smmu->irq = arm_smmu_get_irq(dev, name);
	if (smmu->irq < 0) // can only be -EPROBE_DEFER
		return smmu->irq;

Or perhaps it's just me and the fact that I'm never particularly fond of 
output arguments...

Cheers,
Robin.

> +}
> +
>   static int arm_smmu_device_probe(struct platform_device *pdev)
>   {
> -	int irq, ret;
>   	struct resource *res;
>   	resource_size_t ioaddr;
>   	struct arm_smmu_device *smmu;
>   	struct device *dev = &pdev->dev;
> +	int ret;
>   
>   	smmu = devm_kzalloc(dev, sizeof(*smmu), GFP_KERNEL);
>   	if (!smmu)
> @@ -5833,22 +5846,22 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
>   
>   	/* Interrupt lines */
>   
> -	irq = platform_get_irq_byname_optional(pdev, "combined");
> -	if (irq > 0)
> -		smmu->combined_irq = irq;
> -	else {
> -		irq = platform_get_irq_byname_optional(pdev, "eventq");
> -		if (irq > 0)
> -			smmu->evtq.q.irq = irq;
> +	ret = arm_smmu_get_irq(pdev, "combined", &smmu->combined_irq);
> +	if (ret)
> +		return ret;
>   
> -		irq = platform_get_irq_byname_optional(pdev, "priq");
> -		if (irq > 0)
> -			smmu->priq.q.irq = irq;
> -
> -		irq = platform_get_irq_byname_optional(pdev, "gerror");
> -		if (irq > 0)
> -			smmu->gerr_irq = irq;
> +	if (!smmu->combined_irq) {
> +		ret = arm_smmu_get_irq(pdev, "eventq", &smmu->evtq.q.irq);
> +		if (ret)
> +			return ret;
> +		ret = arm_smmu_get_irq(pdev, "priq", &smmu->priq.q.irq);
> +		if (ret)
> +			return ret;
> +		ret = arm_smmu_get_irq(pdev, "gerror", &smmu->gerr_irq);
> +		if (ret)
> +			return ret;
>   	}
> +
>   	/* Probe the h/w */
>   	ret = arm_smmu_device_hw_probe(smmu);
>   	if (ret)
> 

