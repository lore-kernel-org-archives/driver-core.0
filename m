Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569900;
	b=5qaWEUxfQbNmCCKSDkyQznJzJc2AzF4rrUKSr/Ifzw/XF65Cf6x7Ilyu4MkFe/VdJGrN
	 z8PMhTYZV++spDSjO7DXzQsujgx4zVxCuMM4EABuEMD/iWujeCmt+Ih3D41jfFfiHcglo
	 0X1jaPmS6cB7C7DLBu/ufHvzlv2sKr+rHT+G2i8SqmzLDIaTeIYtZgo97BXJDP9wS2VJf
	 De9WO/kdmxDc49erU948vYxFvcQtyGiXNNpemBxfRzHRA8Do/BPAUnb9aYQvhqm8PwMS6
	 fW9mGJ/IpbEdpmkPhKRc5E0HLycomlEjvd8ElAn3oYHiXfm91O8ox2+oY2NXROw9D6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569900;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zrKSeXugpIfo4J3BNiPWLCnHyTUa606y+21Npya2owA=;
	b=WSYvr8RlO9OVv2/0k5kbiGoCLEIm7jdlMfir0QRRkefxw8LXcb9Gv/tLArrGCsgWxQfZ
	 KmQDqSz7yNCGPrY57jk/GHPTWxcqlDqwnWvn6dyjJp4W6Y8nQztp5YQBJNkcjikF7Sce+
	 OFtNt1dRnZ6fMDv+aDPN2Zbt9JNHSlS8ZA8rJ3txDIuEzPWQPV7o+jkX1X99j9IkzOWy2
	 wf8wOc4UNBXCzwITP73f/C3q9xvHl1wW0+lb+JV46tnoWGgGccRyrJ+EzLOkh3daLJ8Lt
	 7N6bbzCTid9x3HP7zJiN1EmINb3FXKqW8+r9apOBBupMLEWPEHxB8WDboLIHkW7nHDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXnqsUmb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3455606A31D;
	Fri, 18 Dec 2026 04:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXnqsUmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E2D1F000D9;
	Fri, 18 Dec 2026 04:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797569899;
	bh=zrKSeXugpIfo4J3BNiPWLCnHyTUa606y+21Npya2owA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fXnqsUmbMmfGha6Av3q8r1L1moLES7k66XrL/PovQtz2V4jCKjpt9CsM5Kw8K8JJ/
	 p44nthxPZgkL4oVvs2FEDl16grrUtc+L+PLj1uZHIJ89z5h4fFvDPnjsHjiCVfvsK9
	 WZS5m5KBAmNskQG6Zz3OTEiJj9h11xlFQIuE3zAnvHvwBTzeS9/l7FJonf7cRt6NmT
	 FwJe9ORCSac/M0u8f5+O2JIaema2f6x5GJPjsFbkY2YC+JlEazWg0i6oQoxhXCsOba
	 0HbiO8QEoP/HBjQ0GnTIOP3m5X3GTY+9rRI2HFGcTf6aKv+2yvYpsOQ22COJEv2Do7
	 l/qP/BV4oEeKQ==
Message-ID: <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
Date: Fri, 18 Dec 2026 05:58:06 +0100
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
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Yin Li <yin.li@oss.qualcomm.com>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
 Shanker Donthineni <sdonthineni@nvidia.com>, Ben Horgan
 <ben.horgan@arm.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
 Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Andre Przywara <andre.przywara@arm.com>,
 Drew Fustini <fustini@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, trilok.soni@oss.qualcomm.com,
 aiqun.yu@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com,
 Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
 Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
 devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
 <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
 <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
 <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 18/12/2026 03:32, Yin Li wrote:
> 
> 
> On 12/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
>> On 15/12/2026 08:03, Yin Li wrote:
>>>>> +        msc@0 {
>>>>> +            compatible = "arm,mpam-msc";
>>>>> +            reg = <0x0 0x2000>;
>>>>
>>>> So the same address space as parent meaning it is not a separate device.
>>>>
>>>> No need for child node at all.
>>>>
>>>
>>> Hi Krzysztof,
>>>
>>> On Nord, the MSC is a hardware sub-block of the L2 cache, and that
>>> window contains only MSC registers.
>>
>> How exactly can it be sub-block, if parent has no address space, but
>> child does?
>>
> 
> Hi Krzysztof, Rob
> 
> Sorry for the slow reply. We've been discussing how best to describe
> the L2 cache and its MSC in DT.
> 
> This series supports both cache and memory-controller MSCs. For Nord,
> the MSC is integrated into the L2 cache. Describing it as a child of
> the cache makes it clear which cache it controls and distinguishes it
> from a standalone memory-controller MSC. Combining the two into a
> single node would no longer explicitly show that the MSC is a
> sub-block of the L2 cache.
> 
> In an earlier revision, we moved the MSC onto the MMIO bus and used an
> arm,mpam-device phandle to reference the cache. Rob suggested moving the
> L2 cache node to the root, giving it a specific compatible, and keeping
> the MSC as its child. That's how we arrived at the current layout.
> 
> http://shc-kerarch-hyd:8080/kernel_archive/CAL_JsqKqqL5e=6x55y6vvFX6fhEHoDQqCb0XSznzBzMUfuBLVw@mail.gmail.com/

That's some odd domain you use.

> 
> On Nord, each L2 cache has a single MSC and no separate MMIO window
> of its own, so the parent and child reg properties in v6 do describe
> the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
> the CMN-700 system-level cache is split into slices, one per HN-F, and
> each HN-F has its own independently programmed MPAM registers. This
> illustrates the value of the parent-child model: when several MSCs
> serve one logical cache, each child can describe its own register
> window, while the parent identifies the cache they all serve.

But you do not have this case. I do not understand how other device with
different hardware and  programming interface is a reason for this binding.
> 
Best regards,
Krzysztof
