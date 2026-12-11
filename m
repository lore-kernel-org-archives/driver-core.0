Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981269;
	b=zgolTaYGMOBvSx5m00dKCQopLSGUvTCfomS5VXvi5fOjes0pm26GbJNdfd4c6EUDlGs0
	 M3sqJwpOfw710DMjo72iP2At1EU8LQHwr4f73t/3RPxJxemM+GWx3PIiSOQG7GmPwMhPP
	 MBbBopD2x1RlD21P8n436os+Y7ycD4ArJ+SH4iZJk3386nd2DTove04Kfj5vfYqB7C/Hx
	 SoHAPfMmzb2fTTwzeHpdCCuzwLUDWx1vEIdqDsmqdKmTCQj6Z7h/9e23Fk+/ZInQOhch2
	 I+9LjNeEx90jppskOJhGtw0y6ueZJ3ZIyslnAnMv3ZAgBtT13hxpqNuQOq800RbI6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
	b=WXcElQ/ovxWtj04rGa5FjFwa9BurBmZvgtuJ+9fpruZWup2Qpg77rztDivhLVsCmOEvB
	 1yuXijBjK6a8yWYQ40ruBnLm+nG4Bk0PRyQu8/SpquXqTzf66bVj23CI8c4Dlc0QZ3CIv
	 OE6iQUAMsgRTkZOoq2N3eJXKa4P3vuJeAJoFQ92/IIn+E7ydnK8mx3srd1IhGaPC0lA/B
	 fy9R/ynpCOixpi+TurodHxlYdSALZKxRHOxIUatQgy1fBRZa7sO268itvRq4T/IKr26EU
	 77AibvVti9FIJRASOwCpX+QZvO1b63azc/agzpUXRyIyk5t2aAtOvaejlh0z+wl5QHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMYAMnRJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwo9zpwA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE31606A325
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 09:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE31606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMYAMnRJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwo9zpwA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBjw074129
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 09:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=; b=BMYAMnRJOz+P9gbW
	T4P//WAW5nWZWdM3SLqty5iPlsPKw8/F3CoUxgNvugKkEgKUtsWtwbrMMflzLAL0
	1hQLMFuAkpGce9R9zFkRk0k/7ED6BZcAy4zyd2o4hvMopZ/x+nAnWuZzG5WB+v/F
	q7YOlnDm3I7bmJ3v4v4rxsKQKNUlZn9piqzPDbnfwkyu84JpBX/A5kO4sfuSmoCA
	GWALrxEC/PqJxH0VbgrPX4jjatx98dfHslAnhRyiPOmAyykAQ/kgGSzrenU50pOv
	SeAY7zRSYDlvh4rVShnGvJwa4/gX4BXccPLuDZdXUsQ7vct87DTBMK3oqfCe9kRs
	mogWSQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90pby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 09:27:48 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so738026a91.0
        for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 01:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981267; x=1797586067; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
        b=Xwo9zpwA7jYGA7vXfDbwlINPqmbB4UwJAwhGTCA57AYJUxxT9aKxBtaCKmaBT4PF/y
         8aaVDdKB2Yfg/iBkQ7mJe0tP/awuqVxnwQPPqBKr40C0qUoGnm+L+7TFM6aatCg2zYI5
         GURPhjjJ3ncDVyaMojWslXyzJwFr+K0LQbWiyxvrR7mLQBoeWzo+Ps0svlXEJMwpmljR
         LPB+w/Z8sYSXR9LE1Wy9O5AF2EWQuN5neaB0XmS0zvxKEFCTFp4Gb2bXB7EkwkqVJDDh
         WriRerumdAM1UlGxjGM9QsT360YiPRTaVQIitdzMzmycZ3sn8sNRluIrRAtW/Jvv9PfF
         3euQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981267; x=1797586067;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
        b=yx0VLJaPHVuFecU4T1ae+SK8h50yyj+prYvDPjyJ8oRTCbMBy3ZM3rCYOBUyuS/zfQ
         lQLIoLvKJNuCBNKEM63Icnjzv9xrBNG2HM9IZhqrUnGJfV5hoIVay8/P2ypY367wvTzg
         Lt14nuu3Jy0+X9SIuXaA8fnkoccpwFuItUTOsmRokoIgLL/Qr86Poj7Wq/FtdbBEwpjX
         vGSA1iUg0LJaUg4R2bXHLy18iuJzHicOW0K766p8KR5SpxwOTQXjS87IPV80wRqoCQIZ
         y/wC0s5/rI5Du0C6JvL2rZ/tQO015PfXt7RHxd2dDXGiGq5NDP7H9drvhMdCi5Xd96gs
         4t7g==
X-Forwarded-Encrypted: i=1; AL+hErErtp1l6dbvVl4E7WA5oZtqRKxtUoRyPATQC1C6q/fAceXVSmqE8Za9GwCmLvWQbStc8yJ8lYx8cw5IlA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG9vK0Qw9y/3kSnnDeDG2D2ak9xvCq+/Heyf+/TkOy+CetDxYyq
	de1avtt2i69jshrQ/5LOlVUVRtg90Zt1YgF77vfph5JW9TlcYoVqtHkbi2g7sk7Vfknp80mQmc9
	LHos/7ykDz6tyZPXW2EaGJK1dZdJAckNTvzxovjuJcBZIeha7x04jESauu4irsGK0bIiVmwPNog
	==
X-Gm-Gg: AZFdTZemlndyO69rXbbEurvtsJ5xjBkWqUbqgjEFSquW3LL0JX8euj5nGW4hC0YfI5R
	56AB//1x+g5dqFeDH2NqCSFc1wZ1NI+JafoIWdwF++YWH6xvZ+ntPLZpSFqBO8YFO+cLig4pr/4
	YfEhpdulLI67preuOlsZP4zmaVm8B3V4e2ITTA/D695h+s1CCL23aW4w70FWIHBRId0Mame/MBL
	0oswiJDqH6YdwvQsKxYk/OVgoh0+eE7dPEWb9p3p4xNd8VGxFWf0TocHTHReCSdlsiAvcdksG6A
	DFAOYM0biIwcxzBd0AlqlKepkbpeKVmBDDUwqfKNvJaIQOv/klC4uBS0Fl1LlVm9hhNaDhRH4nr
	xm5iC6Pa/M7jXwOL6E6qIfp6Rwx5qV6osaawR79Ok6R7hCmzQN53AoNy7SRHHRpP90emPseDcwB
	8lCw==
X-Received: by 2002:a17:90b:4d83:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b8ba41fcf4mr1666307a91.6.1796981266720;
        Fri, 11 Dec 2026 01:27:46 -0800 (PST)
X-Received: by 2002:a17:90b:4d83:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b8ba41fcf4mr1666293a91.6.1796981266291;
        Fri, 11 Dec 2026 01:27:46 -0800 (PST)
Received: from [10.218.18.30] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24575b4sm1307346b3a.36.2026.12.11.01.27.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:27:45 -0800 (PST)
Message-ID: <a2eb7bb0-7e45-4492-8621-2ed7aba4177d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:57:07 +0530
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
Subject: Re: [PATCH] amba: Fix driver_managed_dma check
From: Ketan Kishore <ketan.kishore@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>, joro@8bytes.org, will@kernel.org,
        Russell King <linux@armlinux.org.uk>, gregkh@linuxfoundation.org,
        rafael@kernel.org
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Will McVicker <willmcvicker@google.com>, driver-core@lists.linux.dev
References: <20250425133929.646493-1-robin.murphy@arm.com>
 <5798db8e-4c26-4208-ab65-16ff3ad4d446@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <5798db8e-4c26-4208-ab65-16ff3ad4d446@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX+HR6UeWKcD96
 Gi6vk6xBfRZtZsctc0Ls5oSi7ogltfA9Rvkcc7NM9QFDXJnE7VtCbntPeWrCHPol+7kMna6MzMo
 MjDm90HFCTp4NFfd4u/TEPj/4xqZP0E=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bc214 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NDX_3o54rcHsfE9-pOYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 1H09Vt2L7wvmon1IHMBSQr7uUKGdY-Lg
X-Proofpoint-ORIG-GUID: 1H09Vt2L7wvmon1IHMBSQr7uUKGdY-Lg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX3PJU3PzBRKtz
 /ItBWYtOZWAlkHbN+gl7V7NVMIwcz5FpJ5SkQCoM2Sp4o5CafRjGXCP2HFnODo0qaoP5WdIk7Ly
 LB/xDCuV/foMuZzmgPa33eyKd9f7abR3fVP52iNAjgc+V7eeBBDOnyjyIhQhul3tzK2mkrXI7nj
 sNKyjI35/TC8L9P7Rcog0uPRmxtaFe65oPCqYkzqcoAAW2akqs6ytxJDJpKcYnl4ljX/8bRjoFS
 +E/2VOoKnB1VfQVzrovNrzLngRrdEHJyU3d6tKnLCQTIMwoUOEDEntxUsVszCc9Swjgf1QL3h1k
 gO/arlV8a4Ie8PfcPN6ZHcUmGmnscIofOlHx6HVJUL/DYj5YmUBV+FQqKf4DPWGUhg3yEs5/DjD
 Eind4r3S2CYp4M0Oa0QPDOugAZUef0W8cODo5mxrW2bWKZpfkWIVt/XizDqQI9D6VeagFBdgzv1
 BVCXo3MsLFdOsMS9/Aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037



On 8/27/2026 3:43 PM, Ketan Kishore wrote:

> Hello Robin
> 
> We faced this issue with amba_dma_configure race internally as well:
> Call trace:
>    amba_dma_configure
>    __iommu_probe_device
>    probe_iommu_group
>    bus_for_each_dev
>    iommu_device_register
>    arm_smmu_device_probe
>    platform_probe
>    really_probe
>    __driver_probe_device
>    driver_probe_device
>    __device_attach_driver
>    bus_for_each_drv
>    __device_attach
>    device_initial_probe
>    bus_probe_device
>    deferred_probe_work_func
>    process_scheduled_works
>    worker_thread
>    kthread
>    ret_from_fork
> 
> We raised change for this based on already merged changes that fixed the 
> same TOCTOU race for the platform bus in
> commit 95deee37a123 ("platform: Fix race condition during DMA
> configure at IOMMU probe time") and for fsl-mc in commit 152f33ee30ee
> ("bus: fsl_mc: Fix driver_managed_dma check").
> Link: https://lore.kernel.org/all/20260825-iommu_races- 
> v2-1-49de6de71357@oss.qualcomm.com/
> 
> We later found this change you raised which was never merged.
> Can you please help to revive and take this change forward for merge.
Hello Robin

Can you please help check this or provide some insight on this.
We are able to reproduce this quite often on internal devices.
Would appreciate any comments or feedback in case any improvements
are needed for this patch.

Regards
Ketan

> 
> Reviewed-by: Ketan Kishore <ketan.kishore@oss.qualcomm.com>
> 
> Regards
> Ketan

