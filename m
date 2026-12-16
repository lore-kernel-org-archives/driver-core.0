Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414778;
	b=GFbaEzg/wxPH1uyQKfyRpzaX0jRdbMsUSc0klrusGHWBRfZ9X0D89ICG23oeNSCG6UfQ
	 LuIWyfojz0Lri3ykWYAs/X3/EwJzPi2ebqU9G+dxxTo0uQT+qXAXk1eGyO2BtVRcG8nqk
	 IGeOghkTj17CMtklsbz8H0/ZszrSJxdV5c5FPEGAYjRigZRVWfgA5g1gLlDdmDeZBrCwa
	 r7PTKqScqlw+comTME07e38gAAidUNgTAOltmBNHLW+MHJktpc7+i4bUvaWAvzsjzuVIo
	 qds2NrpBMdjhfyylm68zGHf+CUqTvrt44E4b/RHOaLCu/kOvVONx5Mx2Lkkuf5rSc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414778;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9/iH6JNvDlCli5VJS6rD+NEVS0Bv6mMwB+9/tF5y22s=;
	b=yllzBllRcOzdVmkEN8sDjBtdoJn+SUdqKNVbCA+TcrRSp31sU/p4E1Tree8iy751jrRW
	 /t0NvFN21nWeTwbBsiIcPS3yYat9AX9A87lAzjLwhhlHrafnkB8xu2NLC+ISLJ8dJZJdA
	 roCsXzGm6/h/DxL8plWEx+9UQ4C8V8QN9lqU5j/pnKtYxAQuELwN14j0FX5+goftB5dO4
	 zeSENM+SvvMoBSOpQalGMnhG+UIsptBifVsa8Pgz42yvRY1YdKedC1+WvC/3eYTJacIGv
	 SvqGmNxPvjN7TSNcNvvNm0/oNSgJ7n8EmnLC62t5f1zZBS5IW03rjuOTnHwvVHQ8NJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=g+80zifX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 734EF606A320
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 09:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734EF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=g+80zifX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8F031143D;
	Wed, 16 Dec 2026 01:52:52 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.93.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DDB7B3F86F;
	Wed, 16 Dec 2026 01:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797414775; bh=bt0JaQK2+fft3EbgaeBUx38DBE0bakM1fjX+uDB61tI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=g+80zifX3o2ACCZvY5uh/D1cvbLHJv0zO0mjbX1bBdsHgdvSQkDbjXuSKlfaIKydd
	 zUaYuP4T9fNZ0u/tdJQlTJ8KGFSQeZ5GQYbizGrsPOUoQMBAtg26aWhQ552VwiIhLL
	 ebWgip3X1VvgrHRAsqJqcMWMPlz5CL+hmaRGjgp0=
Message-ID: <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
Date: Wed, 16 Dec 2026 09:52:46 +0000
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: Yin Li <yin.li@oss.qualcomm.com>, James Morse <james.morse@arm.com>,
 Rob Herring <robh@kernel.org>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
 Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Drew Fustini
 <fustini@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
 trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
 ganapatrao.kulkarni@oss.qualcomm.com,
 Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
 Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
 devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Yin,

On 16/12/2026 01:45, Yin Li wrote:
> 
> 
> On 12/15/2026 6:57 PM, Ben Horgan wrote:
>> Hi Yin,
>>
>> On 14/12/2026 14:55, Yin Li wrote:
>>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>>
>>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>>> cannot be probed yet.
>>>
>>> Add support to discover memory-controller MSCs from the device tree:
>>> derive the component id from the NUMA node and create a 'memory' class
>>> RIS, and treat a memory parent as accessible from all CPUs.
>>>
>>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>>> [ morse: split out of a bigger patch, added affinity piece ]
>>> Signed-off-by: James Morse <james.morse@arm.com>
>>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>>    for component_id and compare against ~0U; drop the arm,mpam-memory
>>>    handling (a phandle to an external memory node), unsupported by
>>>    arm,mpam-msc.yaml ]
>>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>>> ---
>>>   drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>>   1 file changed, 29 insertions(+), 15 deletions(-)
>>>
>>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>>> index bc8d45a3a392..51cb7e691e1a 100644
>>> --- a/drivers/resctrl/mpam_devices.c
>>> +++ b/drivers/resctrl/mpam_devices.c
>>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>>                     u8 ris_idx)
>>>   {
>>>       int err = 0;
>>> -    u32 level = 0;
>>> -    u32 cache_id;
>>> +    u32 class_id = 0;
>>> +    u32 component_id = 0;
>>>       struct device *dev = &msc->pdev->dev;
>>> +    enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>>       struct device_node *cache __free(device_node) = NULL;
>>>       struct device_node *parent __free(device_node) = of_get_parent(np);
>>>         if (of_device_is_compatible(parent, "cache")) {
>>>           cache = of_node_get(parent);
>>> +        type = MPAM_CLASS_CACHE;
>>> +    } else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>>> +        type = MPAM_CLASS_MEMORY;
>>>       } else {
>>> -        /* For now, only caches are supported */
>>> -        cache = NULL;
>>> -        return err;
>>> -    }
>>> -
>>> -    err = of_property_read_u32(cache, "cache-level", &level);
>>> -    if (err) {
>>> -        dev_err_once(dev, "Failed to read cache-level\n");
>>> +        /*
>>> +         * For now, only caches and memory controllers are
>>> +         * supported.
>>> +         */
>>>           return err;
>>>       }
>>>   -    cache_id = cache_of_calculate_id(cache);
>>> -    if (cache_id == ~0U) {
>>> -        dev_err_once(dev, "Failed to calculate cache-id\n");
>>> -        return -ENOENT;
>>> +    /* Determine the class and component ids, based on type. */
>>> +    if (type == MPAM_CLASS_CACHE) {
>>> +        err = of_property_read_u32(cache, "cache-level", &class_id);
>>> +        if (err) {
>>> +            dev_err_once(dev, "Failed to read cache-level\n");
>>> +            return err;
>>> +        }
>>> +        component_id = cache_of_calculate_id(cache);
>>> +        if (component_id == ~0U) {
>>> +            dev_err_once(dev, "Failed to calculate cache-id\n");
>>> +            return -ENOENT;
>>> +        }
>>> +    } else if (type == MPAM_CLASS_MEMORY) {
>>> +        err = of_node_to_nid(np);
>>> +        component_id = (err == NUMA_NO_NODE) ? 0 : err;
>>> +        class_id = MPAM_CLASS_ID_DEFAULT;
>>>       }
>>>   -    return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>>> +    return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>>   }
>>>     static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>>       } else {
>>>           if (of_device_is_compatible(parent, "cache"))
>>>               get_cpumask_from_cache(parent, &msc->accessibility);
>>> +        else if (of_device_is_compatible(parent, "memory"))
>>> +            cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>
>> How does this work? I thought you were allowing the memory MSC to be at root level.
>>
> 
> Hi Ben,
> 
> Yes, this series supports memory-controller MSCs only as direct children of the DT root, as shown in the binding
> example. The existing root-level path in update_msc_accessibility() handles them, so they never reach this branch.

What's the benefit of having a special case for MSC at memory controller under root rather than having them always under
memory? Do you have a DT system with an MSC at the memory controller. I think we need a dts to justify this addition to
the binding.

Thanks,

Ben

> 
> I missed the "memory" parent check. I'll drop it in v7.
> 
> Thanks,
> Yin
> 
>> Thanks,
>>
>> Ben
>>
>>>           else
>>>               dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>>       }
>>>
>>
> 

