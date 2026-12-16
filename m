Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441635;
	b=hw7n/K0juZEewmFzOJTuwB8s4ugcCxGm9b/mr+IWcYtDpX7M6EHiwSEkN9+tnimwvn2v
	 QupgO+AS2pG2TxUwpdH3L7p8aKIsU6O1xq2dHH9ZjDndFwn+YraWAVvHgpruy3sq0RJb2
	 aikyHgJGhp1jg9cFaS8W3BZ8VyO8gdO982MQlIOXTYdWjx0nAHytXKroIFsGTvyh0lR5Z
	 UREv3k1RJLKlDDyoLQzmv/J6Qam+v9yZoKb+ddnDOwH9hoiiencLyeG5Wk9vrmrYrH99V
	 5/ildH/iv2fwW8lT16I5OaQHTfceX0QN2QhAqzfevVs3xRnV9bhn+53cf9CfXvhXaQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=R2zlvWyiA/cbRVKq35svorVVe6vP3mhNkRR5lmLR6Jc=;
	b=aUVDW8MZOm3ow7o3FY5UmGJ/5KpmW425mcmd1Wm2qR+9qskUOQ618KIipUW2SBvogq1E
	 9sRdLsBjUtnOTD3cNlSpCUYl1GkNpsFa27YR2pTgjPVuR4bbmfFhxQmDVi6R6hsSl81xA
	 bENZBWwzg0pUNQvidIqzBjx9Bjw3rfCcvUOYmk4cPDA/ryRYVpuDO3CQCAPzNqZ/4TFJp
	 eZT/9nX2jiWOqmgdNLQ77SXxBdEBfRhvHHdli8Gb90G3dAvj+6Oc8w9KjiQgQ/55DH6Pw
	 6ARzNo1HWbaz6vYQZcv2xYhAYOguvb28rlu6lyG+3qyIQum8n1eZjt0hz48gNIdabUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QgjagTKl;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7766606A31D
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 17:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7766606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QgjagTKl
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso6785e9.1
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 09:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797441633; x=1798046433; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R2zlvWyiA/cbRVKq35svorVVe6vP3mhNkRR5lmLR6Jc=;
        b=QgjagTKlO/hDoOEjf1g+lkxtr3qMi+XywGvurU3EjB7ehtYtF8u8o/GDF5jBNJb241
         GTA60565X/zRRLI5n7bu8gOygn1pApixcGknD2Wbq1yEbVV8iT4srjt6bLRrzyzsmUN8
         Wj9X02T0LauwYxEPXR1MkRxDfR482o/9uZnVQnu7x1hJ+i78t4Cuh8lXs1lAUxTRDU2N
         It9l2aDm8+WHbG4ct45KckJ6mIbNwJFJwd8BNYavQbHH5mIZZV4cA4mcGT/baMLdk2NV
         YnlHfSszLwpnhNOfmZhOFblWvtalxFCNOKh4iiHqXW0uz34pii5Zjb3cWatB2VN8usxX
         40fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441633; x=1798046433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2zlvWyiA/cbRVKq35svorVVe6vP3mhNkRR5lmLR6Jc=;
        b=RM6T98UIHxkB82eXCBAfdhmlROI0xrkQg++f+S3qiNiTKwlNdekHp55xzEvS3tGI+Q
         YbHsjlWJAGrTLxrhkcmgdXv9Wn2j9MKekknq5aDe89VWabtuweDk4bgeh7wJAKIsAcvX
         oWdKNjEt2bwhCYyzR7Wz/SfFFVKjoiqzSdCMox2fnmpPS2a9RnFTaDZUEvHGpeJgy/1U
         /w3wDN5mULIxN2RBSXrxAhcKg9JfUnZ3GLEH6N/dsfYbTCXxfcEhzP0S2GakbsCNLS5a
         cL3iuBhcFpjH4jeQBj89Yal1aSNuNlUaNUUo1hYbgRTMQAWGT8TbpZeXHEhtpoNh24jR
         SzvA==
X-Forwarded-Encrypted: i=1; AL+hErFe43a5g0G0bETycz+M1GtEFRPz0cK91SpQMtx52rsZq/SSPjbqNY5odX29L3bn0BFvYrmEn4co0nDFQA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGaY3DxSrpm24mat2YcMq4Sb4wIx4y48j201dk8lsjRPB8qY4ob
	1YSTI78j2hw2WFgZu8uzljs8dV8ObnGKJBYLqAAO+DYFSxSqegRgwEoFq+4woKNuIQ==
X-Gm-Gg: AZFdTZemb/Y8/m3HAkkH56zYA0xRNCEpcLaZxfM94Z9AZ6UsFjO8LuMRFtMOgRmNRBa
	89woQFD1EIrnSzk3OKCMrOVzMyAfS39rv7j5ojfvGU60fY19DY67rT2K9Ug5z0OxqT96hYiqwkO
	pX4rIRyy1vu6rn+mPs02tJQHa/8GwO2/wpR+ku/isQgNOXbX6titzcG7zLAv44R/nq5C3KTMjxT
	8OTPTcRggVc5HLsUBraNQTmcsqNs7kRlfS3yE8522S/8U//kSgQPu8FZrn6BLbJZoNV7Be9V09c
	m6IYezQ+smr9hbAw/7vyuxdtSx8h/D8bOjfniQ4hses5CFMZvUrMS9vXMN9rXrdAr2Ib3ZwnTKr
	AvToXXRInz50Pa/54LnGnqiA41icVUc/s41zKZPlFMLj6gSiRZdee1TXhdslk2psM5elcyXiquU
	F/rG6B8469wfew9eFnyIXuMPR1nKnmoX0Wd7P5dizz47yAbuvpL/USZu7TmRoxyiJXUyXy7hs9O
	bg8aC4O3CA3r9OnY4Rh3NXyPItc+GyqTU1PZXaQjSmaR0jrClulNqzfW2+NzaxfX4FsWP5UNpfo
	w8MlAJWWP7aHKT/C7BeUNlYLrZroVE4VYKfvc+sbi2MK0k6EBIwO9Y0Sb2g7+RgxIPn7MYHE2YU
	GUd97QqnBsfpPY0Pk
X-Received: by 2002:a05:600c:4e8a:b0:4bd:9327:b06b with SMTP id 5b1f17b1804b1-4bd9327b0f9mr504305e9.31.1797441632367;
        Wed, 16 Dec 2026 09:20:32 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm6901734f8f.35.2026.12.16.09.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:20:31 -0800 (PST)
Date: Wed, 16 Dec 2026 17:20:27 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayLIW_pfXCMyldTX@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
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
Content-Disposition: inline
In-Reply-To: <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>

On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> In CCA, the ACPI/etc doesn't tell the OS whether the SMMU is a confidential
> T=1 instance or a normal T=0 one. Instead, it has to be learned by issuing
> a trusted RSI. Before the kernel can operate the trusted T=1 IOMMU, it also
> has to validate all the information that it gets from ACPI against the true
> information that it gets from the RSI call, to ensure the ACPI is correct
> and prevent substitution attacks.
> 
> Use RSI_VSMMU_GET_INFO during probe and require the returned register range
> to match firmware. Then use RSI_ARCH_DEV_ACTIVATE before mapping registers.
> 
> Currently the driver doesn't support a T=0 SMMU inside a realm. For example
> it doesn't make the page table allocations into shared memory. If we are in
> a realm reject any SMMU that is not T=1.
> 
> Once the SMMU is activated, its DMA will follow the DEV_FLAG_DMA_CC_PRIVATE
> rules. It must set that flag to ensure its coherent allocations for its own
> structures are allocated from private memory, not the SWIOTLB shared pool.
> 
> Also skip the Tegra241 CMDQV in the realm world. The CMDQV hardware can be
> used in realms. But neither the RMM spec nor the RMM firmware supports the
> CMDQV yet. From a guest perspective, there is no way to verify the NVDA200C
> ACPI device with the RMM yet. Thus, its MMIO space cannot be used for now.
> 
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> ---
>  drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 78 ++++++++++++++++++++-
>  1 file changed, 77 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> index 6d4520c473086..f71982d72cae7 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> @@ -11,9 +11,11 @@
>  
>  #include <linux/acpi.h>
>  #include <linux/acpi_iort.h>
> +#include <linux/arm-rsi-cmds.h>
>  #include <linux/bitops.h>
>  #include <linux/crash_dump.h>
>  #include <linux/delay.h>
> +#include <linux/dma-mapping.h>
>  #include <linux/err.h>
>  #include <linux/interrupt.h>
>  #include <linux/io-pgtable.h>
> @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
>  	struct platform_device *pdev;
>  	struct device_node *np;
>  
> +	/*
> +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> +	 * standard SMMU for now.
> +	 */
> +	if (is_realm_world())
> +		return;
> +

This seems like the wrong place to have such checks. Shouldn't the RMM
or the guest bootloader enforce that and not the driver code (i.e
there is no handle for it and this function will return anyway in the
next line?)

For example in pKVM, pvmfw will check the DTB to reject any silly
configs from the untrusted host.

I'd expect that CCA to have something similar or it can attest
it from RSI?

Same for ACPI below.

Thanks,
Mostafa

>  	np = of_parse_phandle(smmu_node, "nvidia,cmdqv", 0);
>  	if (!np)
>  		return;
> @@ -5572,8 +5583,19 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
>  static void acpi_smmu_dsdt_probe_tegra241_cmdqv(struct acpi_iort_node *node,
>  						struct arm_smmu_device *smmu)
>  {
> -	const char *uid = kasprintf(GFP_KERNEL, "%u", node->identifier);
>  	struct acpi_device *adev;
> +	const char *uid;
> +
> +	/*
> +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> +	 * standard SMMU for now.
> +	 */
> +	if (is_realm_world())
> +		return;
> +
> +	uid = kasprintf(GFP_KERNEL, "%u", node->identifier);
>  
>  	/* Look for an NVDA200C node whose _UID matches the SMMU node ID */
>  	adev = acpi_dev_get_first_match_dev("NVDA200C", uid, -1);
> @@ -5779,6 +5801,56 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
>  	return ERR_PTR(ret);
>  }
>  
> +static void arm_smmu_clear_realm_private(void *dev)
> +{
> +	dma_set_cc_private(dev, false);
> +}
> +
> +static int arm_smmu_probe_realm_vsmmu(struct arm_smmu_device *smmu,
> +				      const struct resource *res)
> +{
> +	struct device *dev = smmu->dev;
> +	unsigned long rsi_ret;
> +	phys_addr_t top;
> +
> +	if (!is_realm_world())
> +		return 0;
> +
> +	/*
> +	 * Currently the driver does not support a T=0 SMMU inside a realm. For
> +	 * instance it does not make the page table allocations into shared
> +	 * memory. If we are in a realm reject any SMMU that is not T=1.
> +	 */
> +	rsi_ret = rsi_vsmmu_get_info(res->start, &top);
> +	if (rsi_ret != RSI_SUCCESS) {
> +		dev_err(dev, "RSI_VSMMU_GET_INFO failed for %pr: %lu\n", res,
> +			rsi_ret);
> +		return -ENODEV;
> +	}
> +
> +	if (top != res->end + 1) {
> +		dev_err(dev, "VSMMU range %pr ends at %pa\n", res, &top);
> +		return -EINVAL;
> +	}
> +
> +	rsi_ret = rsi_arch_dev_activate(res->start, RSI_ARCH_DEV_SMMUV3);
> +	if (rsi_ret != RSI_SUCCESS) {
> +		dev_err(dev, "RSI_ARCH_DEV_ACTIVATE failed for %pr: %lu\n", res,
> +			rsi_ret);
> +		return -EIO;
> +	}
> +
> +	/*
> +	 * Once activated, the SMMU DMA follows DEV_FLAG_DMA_CC_PRIVATE so its
> +	 * queues and tables are allocated from private memory, not the SWIOTLB
> +	 * shared pool. It only translates for a device we've requested the RMM
> +	 * to put into T=1.
> +	 */
> +	iommu_device_set_cc_private(&smmu->iommu, dev);
> +
> +	return devm_add_action_or_reset(dev, arm_smmu_clear_realm_private, dev);
> +}
> +
>  static int arm_smmu_device_probe(struct platform_device *pdev)
>  {
>  	int irq, ret;
> @@ -5814,6 +5886,10 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
>  	}
>  	ioaddr = res->start;
>  
> +	ret = arm_smmu_probe_realm_vsmmu(smmu, res);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * Don't map the IMPLEMENTATION DEFINED regions, since they may contain
>  	 * the PMCG registers which are reserved by the PMU driver.
> -- 
> 2.43.0
> 
