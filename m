Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747955;
	b=HHcxUi/MRGcNoDevdw0o0ijdNXE40/CFbw9Na+iw4g27AUgRE4BgfMGospcDuVvh3uRg
	 hNUJuQZcvW+lWAG90VigPT5IjR0poFPhw+fW8S3wL21ldq3l5Nn2shBXSOg6Hzb72WjPN
	 njC91Kdvo1FpRwpEdBIhRKZymisCO1Qq/vUvItWkXAnEFA+iyaDQZC2Olwc/88GIBxLhS
	 a/0zX3dvApAs2v7SDsOVF73umvOoPAVkFiEWSgNBm7yG3jbzkuBLpmsjQZ80GIVn+cqKs
	 upwdXmbjZpuPSxppAEpgfO+sh6aPEAqZhMcMgT3Mrq8j2zD1zxlphe0XNDe04oEOwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747955;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2aW5ot/Yzw+ORTCQmS+Cl0goYwmLVGg7CV5UHyPZGJY=;
	b=ykZ5qt4cV38fu240Qs7WQIajqpXqglY4gGigMZPV8x+4ok2srZazKWUcwdtWM3yiuQE/
	 QM0/mEsG8wEWD/O2LSa4enkBefsbDPqQZseUzpLy8Cg6bKaMgCJMRllAE2h1lLRbPGRc+
	 KwUW7lpavU1dtcPEt05Kr14IftUUalksx9vouaqiSpCkrbuKpW/1NaLWlCYnlX08k1Ye0
	 cbIMrzH1b7Y821zeS/2DmuIwqK65BRUqSFVqfGVyVxkWjaScCMXmkDDe7jDukRDaaaPA6
	 KNv1/Tpir+W4fIExOyhumC7gA8GAMSR116NB5I7+wu5jyoxAG9H+/PCOyDGCXDmtELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r8vVenuu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B33B0606A339
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33B0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=r8vVenuu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 675021476;
	Tue,  8 Dec 2026 08:39:11 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A42A13F86F;
	Tue,  8 Dec 2026 08:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747954; bh=SaPVM2Ia8v9jN+gHzknHmB/snFX4XDVVZDangL3jGng=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=r8vVenuucLKaBRDVRGr19tJoRz+d1T4mLV9h3Y62AD1syr1QClp/onE4xtCnUnlMI
	 THm/IoDZVgVAPHbWm0EByzeJsfptDDRh3WDwz/5wPKv0Sq9jQrzeQMDE0ZX9nfRFeS
	 527U33piNrwVBO7lrR+avT0RBW1TCTmo9sw9590Q=
Message-ID: <1b7cbefe-9b93-465d-a116-ea91649747ca@arm.com>
Date: Tue, 8 Dec 2026 16:39:08 +0000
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
Subject: Re: [PATCH v5 1/7] arm_mpam: Fix the RIS index range check in
 mpam_ris_create_locked
To: Yin Li <yin.li@oss.qualcomm.com>, James Morse <james.morse@arm.com>,
 Rob Herring <robh@kernel.org>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Andre Przywara <andre.przywara@arm.com>, Drew Fustini
 <fustini@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
 trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
 ganapatrao.kulkarni@oss.qualcomm.com,
 Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
 Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
 devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
 stable@vger.kernel.org
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-1-150335a79381@oss.qualcomm.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261109-mpam-resctrl-dt-knp-support-v5-1-150335a79381@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Yin,

On 09/11/2026 10:05, Yin Li wrote:
> The RIS selector field is defined as MPAMCFG_PART_SEL_RIS (bits 27:24),
> which is 4 bits wide and gives valid indices 0..15. MPAM_MSC_MAX_NUM_RIS
> is defined as 16, so the check should use >= to reject index 16 and
> above. The previous > check incorrectly accepted index 16 as valid.
> 
> Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures for firmware described ris")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
> Reviewed-by: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>

I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben

