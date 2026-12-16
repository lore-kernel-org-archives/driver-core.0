Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420403;
	b=QPHT7hIjLttYvCDnEMN0W8gfz9jYFfVnoE1Xnkx+oc6CVoCzXKhcnFqbA7JnzzPhOdhr
	 nsQJ18OBGD6HX5IBffHhrRbevQuYqW/mJC3x0q8+tLy7Fv+rtHBowe8GNSkvffBTJ5I2I
	 5tC5G9L081E/n7AM2NcRrifDogu87TF8zX2P1r4xTDivqDRBZOezZo9pn1EEbefi0GIV+
	 rOCFH8+yVUCxRKUYnQBfU+qpkuHyU9jhIaqMpsvQNFBakXwIZQ0Bf0FhTKPNec4Hsjmq9
	 WNkzn0l41zsfOlAJOKKt6T0vuwRTARI5Ho1kTvX9LwKzT7pAwYQZxyfp3oIjoMcRYdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420403;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x2SAjeDsi+0EgfGBNZo6SLEbzxKfpa8nzrIjB9gmmOk=;
	b=OvZJlhQB4Wm8pP0R5wqMlA4mrzLIna9CgWsKvt18Kq6LUz7z6RmPRys04Nmr4V04D2jI
	 ofHg6YoKR7mZ7SUUReTyH/0fQ3Ihi3C9YNZpvwpw994jJXbSHrl6yhgszqKDHME97cWFt
	 APJyFacZM4RvLapRFaqX+A1aO4E85/LN1k12JOpyiwvNPHIhs+RUAa3MMRwuwGaeTSPcy
	 lXFBXVw3I/S8FJbgRExisrRtt1Ceiw0nF/2GhvHBnJyMbTiUGW1ZcvsTn2DlgLrd11pYd
	 pjGS5LevFm1li1rNxWsbD/8j6XGbLBi591azMlMstdy7n9RAVTm07+XjkubRd0+xgqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AIuQIWyq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27E30606A332
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 11:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E30606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AIuQIWyq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 86066143D;
	Wed, 16 Dec 2026 03:26:39 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.93.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6E8A13F86F;
	Wed, 16 Dec 2026 03:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797420402; bh=2EQlvekuvB0mko4KWlAenERBMipPckRH/kWFbGWDPCc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AIuQIWyqJwxDxShaprJ0P4WWnl/4R0Q0V9kkCSnXRvyjPiQcR6DI2ClkTS0/JBS++
	 4aDxyMufuymzz+t6zpF/VCk7Ptx6X3eRzmZuR/HgGBm31ftO3yxFxDgjDIS/KZqJvD
	 oQ2cBr4ZrdmOSq/FG+hw0kZZLW4yl0X58n+tBgOA=
Message-ID: <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
Date: Wed, 16 Dec 2026 11:26:32 +0000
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
 Abel Vesa <abelvesa@kernel.org>, "ping.li" <leeonion.muyu@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>, Drew Fustini
 <fustini@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
 trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
 ganapatrao.kulkarni@oss.qualcomm.com,
 Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
 Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
 devicetree@vger.kernel.org
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
 <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Yin,

On 16/12/2026 10:17, Yin Li wrote:
> 
> 
> On 12/16/2026 5:52 PM, Ben Horgan wrote:
>> Hi Yin,
>>
>> On 16/12/2026 01:45, Yin Li wrote:
>>>
>>>
>>> On 12/15/2026 6:57 PM, Ben Horgan wrote:
>>>> Hi Yin,
>>>>
>>>> On 14/12/2026 14:55, Yin Li wrote:
>>>>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>>>>
>>>>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>>>>> cannot be probed yet.
>>>>>
>>>>> Add support to discover memory-controller MSCs from the device tree:
>>>>> derive the component id from the NUMA node and create a 'memory' class
>>>>> RIS, and treat a memory parent as accessible from all CPUs.
>>>>>
>>>>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>>>>> [ morse: split out of a bigger patch, added affinity piece ]
>>>>> Signed-off-by: James Morse <james.morse@arm.com>
>>>>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>>>>     for component_id and compare against ~0U; drop the arm,mpam-memory
>>>>>     handling (a phandle to an external memory node), unsupported by
>>>>>     arm,mpam-msc.yaml ]
>>>>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>>>>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>>>>> ---
>>>>>    drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>>>>    1 file changed, 29 insertions(+), 15 deletions(-)
>>>>>
>>>>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>>>>> index bc8d45a3a392..51cb7e691e1a 100644
>>>>> --- a/drivers/resctrl/mpam_devices.c
>>>>> +++ b/drivers/resctrl/mpam_devices.c
>>>>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>>>>                      u8 ris_idx)
>>>>>    {
>>>>>        int err = 0;
>>>>> -    u32 level = 0;
>>>>> -    u32 cache_id;
>>>>> +    u32 class_id = 0;
>>>>> +    u32 component_id = 0;
>>>>>        struct device *dev = &msc->pdev->dev;
>>>>> +    enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>>>>        struct device_node *cache __free(device_node) = NULL;
>>>>>        struct device_node *parent __free(device_node) = of_get_parent(np);
>>>>>          if (of_device_is_compatible(parent, "cache")) {
>>>>>            cache = of_node_get(parent);
>>>>> +        type = MPAM_CLASS_CACHE;
>>>>> +    } else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>>>>> +        type = MPAM_CLASS_MEMORY;
>>>>>        } else {
>>>>> -        /* For now, only caches are supported */
>>>>> -        cache = NULL;
>>>>> -        return err;
>>>>> -    }
>>>>> -
>>>>> -    err = of_property_read_u32(cache, "cache-level", &level);
>>>>> -    if (err) {
>>>>> -        dev_err_once(dev, "Failed to read cache-level\n");
>>>>> +        /*
>>>>> +         * For now, only caches and memory controllers are
>>>>> +         * supported.
>>>>> +         */
>>>>>            return err;
>>>>>        }
>>>>>    -    cache_id = cache_of_calculate_id(cache);
>>>>> -    if (cache_id == ~0U) {
>>>>> -        dev_err_once(dev, "Failed to calculate cache-id\n");
>>>>> -        return -ENOENT;
>>>>> +    /* Determine the class and component ids, based on type. */
>>>>> +    if (type == MPAM_CLASS_CACHE) {
>>>>> +        err = of_property_read_u32(cache, "cache-level", &class_id);
>>>>> +        if (err) {
>>>>> +            dev_err_once(dev, "Failed to read cache-level\n");
>>>>> +            return err;
>>>>> +        }
>>>>> +        component_id = cache_of_calculate_id(cache);
>>>>> +        if (component_id == ~0U) {
>>>>> +            dev_err_once(dev, "Failed to calculate cache-id\n");
>>>>> +            return -ENOENT;
>>>>> +        }
>>>>> +    } else if (type == MPAM_CLASS_MEMORY) {
>>>>> +        err = of_node_to_nid(np);
>>>>> +        component_id = (err == NUMA_NO_NODE) ? 0 : err;
>>>>> +        class_id = MPAM_CLASS_ID_DEFAULT;
>>>>>        }
>>>>>    -    return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>>>>> +    return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>>>>    }
>>>>>      static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>>>>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>>>>        } else {
>>>>>            if (of_device_is_compatible(parent, "cache"))
>>>>>                get_cpumask_from_cache(parent, &msc->accessibility);
>>>>> +        else if (of_device_is_compatible(parent, "memory"))
>>>>> +            cpumask_copy(&msc->accessibility, cpu_possible_mask);
>>>>
>>>> How does this work? I thought you were allowing the memory MSC to be at root level.
>>>>
>>>
>>> Hi Ben,
>>>
>>> Yes, this series supports memory-controller MSCs only as direct children of the DT root, as shown in the binding
>>> example. The existing root-level path in update_msc_accessibility() handles them, so they never reach this branch.
>>
>> What's the benefit of having a special case for MSC at memory controller under root rather than having them always under
>> memory? Do you have a DT system with an MSC at the memory controller. I think we need a dts to justify this addition to
>> the binding.
>>
> 
> Hi Ben, Ping
> 
> Ping posted the DTS excerpt below in the v4 discussion. On his SoC,
> the MSC sits on the DDR egress path and has its own MMIO window. It
> isn't a sub-block of the memory controller, so the DTS places it
> directly under the root rather than under a /memory node:
> 
>     ddr_msc: msc@2238000 {
>         compatible = "<vendor>,<soc>-ddr-qos",
>                  "arm,mpam-memory-controller-msc",
>                  "arm,mpam-msc";
>         reg = <0x0 0x02238000 0x0 0x1000>;
>         arm,not-ready-us = <10>;
>     };
> 
> https://lore.kernel.org/all/20261105055347.947416-1-leeonion.muyu@gmail.com/
> 
> Ping tested on this hardware and confirmed that the MSC probes from
> DT and that bandwidth allocation and mbm_total_bytes monitoring work
> through resctrl.
> https://lore.kernel.org/all/20261111130457.4143667-1-leeonion.muyu@gmail.com/
> 
> If you'd like a board DTS patch as well, I'll check with Ping whether
> he can post one.

It would be good if there is one. I expect it's still at the experimenting on fpgas stage though. I am not going to
impose any extra prerequisites for new DT bindings over what is imposed by the DT maintainers but I was under the
impression that fpga wouldn't count as a real user. Please let me know if I've interpreted the situation correctly or not.

Thanks,

Ben

> 
> Thanks,
> Yin
> 
> 
>> Thanks,
>>
>> Ben
>>
>>>
>>> I missed the "memory" parent check. I'll drop it in v7.
>>>
>>> Thanks,
>>> Yin
>>>
>>>> Thanks,
>>>>
>>>> Ben
>>>>
>>>>>            else
>>>>>                dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>>>>        }
>>>>>
>>>>
>>>
>>
> 

