Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747991;
	b=wTgPoY4Ug2U21l2XkRp/O2QfnHUeDA0cUcaeAn7J/XKiL7GK3PCYR2yJo68f2lrQApxE
	 ICaFE99XMY9Pu9W6zS1afdind/IoU1EMA9sKK0BxTIIUJGHxuqybUrDu13SFts6jkG5bv
	 IYSMPLADdBgjyTnvKQsekL6LYgg5IziSdFxDEMXfADiFcSkZ70G9cV2Ymqa6H2St9/GSD
	 RD5NsIbR2JDwXzhF5HqvKbJi7HAYX//6vFgmjmi7iM3SYqop0WaVokFuTZr6QUYG0GQoO
	 aYp9xvbR2lOcQz+tSGUijkFKNNI5unKO2fDFu6YKn/23qw1r1d31ORcLOG+nM+YGOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4LuMHWDlpGROa3OqyjMWC8+L2JD/Ecbi233lNplj9jM=;
	b=lSjRtO6d+Alyjh+un4UGNdAKCl4VSPSTAfswKSjDSa3X4DaF01T0RQ4/SFvzoc+aIE3w
	 OYyqfZ8XsWSIr/lqNT8yWJQfL4RxU5IUX1eojnjbLqGLPlxglKInUDLwe1y3/7XLeREjY
	 NoIOy54dyi+2wJatTFh64L/1DT3p1FR1RHMTwnVh2TH6+/Mo8HeNMudTjvwHudmbdSMjN
	 GCVff86YtMliLMTQxqy9ziHaDUFfRJ3WmwYSln7Fvg+Bs1Cr2QGnf+5UyPjsMddO9AAUB
	 h0MbmVNJIoSroFfeCd7USpS9wIYPKXIUrTzhL4hPv/FhZ0ipCY8SKbZZ6fRMHQatvGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="OZXx/DCP";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E0C2606A338
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 16:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0C2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OZXx/DCP
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 354C61476;
	Tue,  8 Dec 2026 08:39:47 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2D7F13F86F;
	Tue,  8 Dec 2026 08:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796747989; bh=nHqnw+KsFQN2CKd5YesIaZL6I1Fci5j104Xii/23XpM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OZXx/DCPjgHxxzH5gjEIVOIn7GdeDtuNMxjZ5isrv0MD3C57acnh5T3Rwx6cHHcDa
	 4eZrTLKiizxGR34Hvdxl+Qy708t/2fqBTTUizKK6HBZL84NhhGmqZoGNXUnm9nc3ja
	 n8oL4cz8lsa4FW60qbFhvL9G4FScR56QqZWkjsEs=
Message-ID: <e010b8d5-1893-424b-acfc-a0de7375a57b@arm.com>
Date: Tue, 8 Dec 2026 16:39:43 +0000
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
Subject: Re: [PATCH v5 2/7] arm_mpam: Fix MSC MMIO window size off-by-one with
 resource_size()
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
 stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
 Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-2-150335a79381@oss.qualcomm.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261109-mpam-resctrl-dt-knp-support-v5-2-150335a79381@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Yin,

On 09/11/2026 10:05, Yin Li wrote:
> struct resource uses an inclusive end address, so the window size is
> end - start + 1. do_mpam_msc_drv_probe() computed it as end - start,
> which is one byte too small.
> 
> mapped_hwpage_sz is used by the register access bounds checks, which
> have the form "offset + width > mapped_hwpage_sz". With the size one
> byte too small, an access to the last register in the window is
> incorrectly flagged as out of bounds: for a 0x1000 window, a 4-byte
> access at offset 0xFFC (bytes 0xFFC..0xFFF, legal) computes
> 0xFFC + 4 = 0x1000 > 0xFFF and falsely warns.
> 
> Use resource_size() so the size is correct. The ">" bounds checks are
> correct as-is once the size is accurate and are left unchanged.
> 
> Fixes: f04046f2577a ("arm_mpam: Add probe/remove for mpam msc driver and kbuild boiler plate")
> Cc: stable@vger.kernel.org
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202609030809.ObirDhR3-lkp@intel.com/
> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
> Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
> Reviewed-by: Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>


I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1]

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben

