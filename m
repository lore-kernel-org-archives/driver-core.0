Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058561;
	b=Gul73iBlYnckZlWS6xMI31u8AIiXhFBO4/1HYDBfCRaZ1XxeApYffGEGfYObSi/IEDWR
	 3VDS5ZE5MxLuF6tetsL580Cny2VM1TU69O/eMt/7xFzWOYoSes1LhoQ6tjpkXGB7uuoIT
	 rREQZWx3G7k4AQkB6oHUcbxW4oMkqQ1PGj5+zw5BwetiWpCG8rIFmlLLwx+CGg0r8sdJk
	 8j5fGAZ9iHxJMV5yLKqI58mVFw4VskCdEiK7u8bwS3jncMFVRABXFJlKqh6Oiwh9E5sfC
	 Ayxhpo4Du6X9zF3tgaJJN6vyNou6uQ+hBJKKC+TYsSTemw2uxTaINA8cD7uXDmCsZQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=;
	b=GmlQ3SqR3ubGOKpLuLdbyb2Y+L8cWs0fYDHPS1one2+EZxgpQWZjh2/7LZb2rxHR3bqQ
	 lootKWYn3XIZhAZGhEJVDrb2gGjrmMVz0roLDKLpLQlvtQmDOchwbsirb2eRIbIcLvVS3
	 DwmInMj3ChPZl27DUESvBEmt7sTKc+iNS5KsgeGVfyhYuAOc7U1LdKiYaon8u3M1Q5LJt
	 SfxS9eJjq5t2KX+reYSRzxRoGnXA1d/zgDFibz52WHw0+Yp5eUHP6hm7QvXQJL9CvPdUF
	 Kyo6cfbPa84u4678fPoPh0ai7ZS2YWxQQKjJxocdTXj+e9t5sW5gUhXyzkOYitMgaSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j6XsMDlH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGeeJ8FV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C43B606A334
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C43B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j6XsMDlH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hGeeJ8FV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjwWn1406698
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=; b=j6XsMDlHfWJXg2Ei
	B+50XkSFYp75M2ZAQhEN1GSCQ/53UCD3zVkHy0/E/7hmguOBTuvnP2WFjdn9DBCw
	ZALd8gnQmJQfhC9jleBBmcANpfseHJbmRJKMcP4X4t8jnvK1KwqNSmhZlQ/zWq4y
	eC00GGSFSpwQqmrHaB+TCIT6bm2e039awgt4PjmZM0/wHpX4yD8GijmJ/udqLpRr
	fzHtxbM/+iuqtIkqJE1Ztf4K5SixT29iaXgeiISwERT0d4vD/1hffAPajpNjOFCS
	LOdJ4NFG6fK4HPCpdQ/ZTTIy8nrHdvq4GmRndYbVoAzkhQV2/fNiBP2Cz5r7THYx
	uilhEg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjcy4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:09:19 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-97e8be2221eso1405741241.2
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 09:09:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058558; cv=none;
        d=google.com; s=arc-20260327;
        b=YD6xLa7DDrbuqpKXvXQiltxb8OduAi6lZOXRzoDVPSH8LAJxgpJQW7w3AjE6spISKK
         m7B5pvWgvUFQT2EVtBm/QjD1CC/DnzuAm/SMNc6n4j67Y4Cfg2YCr5zN0LqVel0a7Zn7
         CGUMS6xJw1Ll7ah5oc0FKMUOxC5ymJ9ZVjFPoW4BrdRrqGYo29XJuhU8aygDDZJieEJL
         HLUomSIEichl8CHAsYL3V1BAGXuVfAui1AHW1pdD5BiXWk5fuIkK5BqBmFnMLrqeaKzr
         KZZlLmmuUfrS0lwkVIiuFSOkiU16zZKVHPS7vZ3t1mA7et1v1BANMkptY2VOQ7YnPmbZ
         TUaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=;
        fh=bZ7R/PESD+PSSuPsU/5PrdxXfQiu+7mBzL+HLyjc8j8=;
        b=iFrMNFSjZz9UgtZWG3B1hD3gVniNe+C7kitCrTSTM9tEMo2R9HK4umRWNzp1z8yz65
         CWZ4NKYeADh4Kq8hyTRzff4uUbQJFMhdyG6l87XUMpuTD+DRqCbDgZ0qUMJ2mussYDLM
         oS4qbKfF3Cta9icyTCVOywG4MOMsm7BtZ9+IYErsm3cdqBYYZ1AhDTGqbp7thgGy0/pP
         ANPueJNqZyqNRXEDITRyNpLzzF6A4sHru+W5YEt1f7rVwoP6UIDm649BeViESKp+GIw8
         gW+0EGBLY4q+Hy6XoyCVfrDdUhx20JTqoi5hwDPU/X432GO+aoIaqLp7OMs4/75bS4LJ
         tPgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796058558; x=1796663358; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=;
        b=hGeeJ8FVpk7KnD8g47VukBDmHTaa+Yky07ghUWvoRWPu34LBTOV5wlNU6mjyQ2Rhbu
         h09xv7VCAMMCSVjUHfkZfOduHFLe5yK1xZgivQZUUoC6D9zBiMWzQabBUFjoRtJH2SDX
         Dw9qVeSrPJV7XZjsZfLDn8R9KCcFtLWQX3eL0fvSaGRMEdsNwerGuaWe6bDvfNPBqaGi
         Uz6BBCgm9SR49gAZbn6xwf59mmSmH1wW7WFibZha7Hnx8YbsXmHFcf3SFjzbZM/i/H91
         2z675GZQIx1FjzWu6AhTgPgC6q9XuLgIs0KfE42pI2J1EZTm3c0IjULYXR/nUcc3wTEo
         twkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058558; x=1796663358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=;
        b=orZmQioNICnaMEcVSrow/QvMZH73Y/IQrNvbdfrIaQbKDHWuHFKnnZ20LEP0B8JiaS
         nt4p4EmKjK4bjCIkZc4G/NQ6xV0+Tz/RRrb1CIpRxsuVD0kLu3leEVjzgNbDNbDvnMzd
         1y7aTaedPkJmQ4WQFrK6WOsFKqBPtNPV3Q5h3xH5GHhl4DRdC81LgGfaLE13FRi8kOA2
         MZ8RfbpvJywpvF03io/j+rkndUXru9fcAikrXS5M/IeZ1pzmC20HDa7SklLKwRQV0E/W
         0T0pMAJ1LRgBeSarthJR78aE7a9IcTpQp+NYt9uaNEnzd08c3RimZgJUDJnmTvNaFuCa
         vCJg==
X-Forwarded-Encrypted: i=1; AL+hErHb10chKOM3qsZ5GkJ90Uh1bHgCXVJaX5M+jzJ3WpPtI46KbKmi/qEGX8t+OYJr+hb0YwdnTJ7lFa651w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+kTtRGWRuOuhZfUCeOG6OJP0BH+b09bY+6Qm8VOYgOC5DOncCn
	/DbOwmc46cL/Yx3GYxWtwSlzYalVlKnozkoMTwaatJBhR18uPox15Z2KEukHY7cri2RWy8rzCDO
	5MrE8yBphYekuWY/mGpNY29qVldrCX+e3ULEH2x8WcG+SfqLDTUofpRfY6IoG2vwEcWPvabGCgB
	QUMRVX2dxM1lRmz2+xt69D7/7Kc3HVSA6mOqspq/OS
X-Gm-Gg: AZFdTZckv/cbswRvwLg8Ei+uYeMQg/ZqGwfEnvRN3cqat14adJ2OEQyWcdyEocUA8T9
	FAcBhnb/Rxv94wgxl9IBIh3nmeaKXi0IAVl/7OjEeUYkATiVOdW4Ai3vGE3Xyx1BKWzDh/lURmw
	QWbtafYtOk4v5cRWV1OBxtk91ImGbuHC+O3g6wmOGhVaC7irE29u/jJeHVBQ==
X-Received: by 2002:a05:6102:6044:b0:7d2:7266:2c7e with SMTP id ada2fe7eead31-7d7393c48f0mr18409437137.6.1796058558474;
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
X-Received: by 2002:a05:6102:6044:b0:7d2:7266:2c7e with SMTP id
 ada2fe7eead31-7d7393c48f0mr18409385137.6.1796058557964; Mon, 30 Nov 2026
 09:09:17 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <5129504.GXAFRqVoOG@rafael.j.wysocki> <2294698.irdbgypaU6@rafael.j.wysocki>
In-Reply-To: <2294698.irdbgypaU6@rafael.j.wysocki>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:09:05 +0100
X-Gm-Features: Aa3M54qWsuDeTzDMIDMPK9nC8_01CmYqCSgo5wz2NR3bug9qxOn-PREfdY87hYU
Message-ID: <CAPx+jO9WE-knwyG0REm76Pg4irjAbOxLv5t7tQQn4f8wSxe6rA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] PM: runtime: Drop redundant last_busy update from rpm_resume()
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Alan Stern <stern@rowland.harvard.edu>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX50fhBgWmT3/p
 8eMusw/MjLQTODmuSdFunfS7E04rfjZLpDweityctE8O8+nzjS3Y7OLLCxXg8WaQksfUqzc0eMF
 S6O6MjdZh8XP+FEjasXCfKSDS+12S95mXA2YrldTOLHaYPIhCFoZZRS8ZyvwSX4lvSC0Vvgke+R
 2dD6/xSez9bdkgtg8tL6Hz6z9qsdtc0GLBu1YBEj3ECNbj2esFN2L5qm3ogiknu34iPHXFOWkcw
 aPziDgdYOgwkmKRwe8abclcDtK6/257lBZV9AzDtWK8XWJSnmXvpEGPVEvSIjCdkypHPc9nYC2D
 QU2uop36zMKhdhD7VfnC2tkGGvNxwuzNodUnT6FhBjrZd1angQUUTHNMV4k9bQpjQvTFDRv0t5v
 h+zF8ITed2F0pL9nE6nbvxJQaNOWLAA4nFDXu9QTrJvGStVG4CYMQ8zo39VL9zNNk+x5tkW/iPp
 LxE7kmiWOv6Z9u0Prjw==
X-Proofpoint-ORIG-GUID: vqpNN3IlGKirjlQPG_Ir8vlZP6W5eshM
X-Proofpoint-GUID: vqpNN3IlGKirjlQPG_Ir8vlZP6W5eshM
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0dadbf cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8
 a=oS2SSIKPgk008GC4S_YA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfXyBAfaDfUZLhA
 p1LEtZoJx8asLzvu1hPNzihIXA9qDHwbSiJR0rwnRhUjSnPFIHdn2HZbkzeT8+4lXsWEIVqqSi3
 OgLkcTmvEI7vo1gXCb66n5/YKIguqQ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300068

On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@kernel.or=
g> wrote:
>
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
>
> Since rpm_idle() updates the last_busy timestamp of the device
> unconditionally and rpm_resume() calls it after resuming the
> device successfully, the direct last_busy update after changing
> the runtime PM status of the device to RPM_ACTIVE is redundant.
>
> Drop it.
>
> No intentional functional impact.
>
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>
> Applies on top of
>
> https://lore.kernel.org/linux-pm/4779892.LvFx2qVVIh@rafael.j.wysocki/
>
> ---
>  drivers/base/power/runtime.c |    1 -
>  1 file changed, 1 deletion(-)
>
> --- a/drivers/base/power/runtime.c
> +++ b/drivers/base/power/runtime.c
> @@ -1004,7 +1004,6 @@ static int rpm_resume(struct device *dev
>         } else {
>   no_callback:
>                 __update_runtime_status(dev, RPM_ACTIVE);
> -               pm_runtime_mark_last_busy(dev);
>                 if (parent)
>                         atomic_inc(&parent->power.child_count);
>         }
>
>
>
