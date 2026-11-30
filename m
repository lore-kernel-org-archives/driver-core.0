Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058505;
	b=O81cUgoiAmvsQuPP6/WK4mhQWedrFA+WWSYbqKZpxNWiz0RDlWEBqME5Q9c8UQnik1Jx
	 Lv4fOfTodncfQtIsgwDXZVt88Pm66fG3f0X7QEo4Uu4KMpxHW0p1BTHmjhkfwG5jaH+WX
	 H8SW87o67CcucofuxSVzh0Spb5pxS/UIIBOx4KS8pTAN+k2UEVLuiLNbS9qJ7D0cLdO0b
	 ZLcVa0eTg66CMHXYRu5oOsp9HeLU7AjC2RrOe5HHB3uv/1B4WHXS2N0TYDWQIZaHSVNgE
	 aRO0T4/re3EWMEDjGL7s+LdC1MBCdZBJI4/WSCdtJJbem4UUrzyrOBBUnCvEzMi36tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=;
	b=nBldS6ERl8QQ9SnQPtsrnzp+Mf6oots7Ul2a1L8Zq5bKL8gRmQmEijzI3pv76rZYLBWu
	 sg6SpsTCHhcHcgf67gv7OKyaLAr9m6U7OTwFw4acONCHkbx5sKktLMCNp67bOSvKhiUaz
	 pbGAk2MvQ+z2Iaxj+ELO9dBi+ZMm3cmm+50+DLKNuoKtjXSZ+ZpqVHcWvQDMpDuHejjCv
	 r6d8DUZtWkqNDClOWRKP9qcNmdtbITTQ4lpNtdSVCNssbXpX+QWXatVWxDbC/LgYxepXY
	 +oZ2PohJJcn/iH0z6eh4M9AaAB/zeoXpU6JFJqrQ/k1A4Qj0qpSfU7DNFV2u0S9Hgfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ho/P+q5U";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akNoAApW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF26606A684
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF26606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ho/P+q5U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akNoAApW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjvcW1406659
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:08:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=; b=Ho/P+q5U5AXcS1sW
	yacZ2x16psgxu2PR5aldjhK91QzUcsAmfZVcI9nl7iDBpvJb7Tp1g+hbL4nNyIUh
	m5gtq/4ZYlqKTB83DQ60nSGPAYNBFicj9hfZmT6liiiKnJRDBeope4/Ds2QxL8GU
	U34qkXQVrSjUPLDZrBT95eDauSh5bl9lKladog/w3iAI5vuGwOeyi4m7tN/nE/tM
	fORWvKClz/Lq21j8JHa+iw6+cjzydXxkZJyLRahhhkTRGYKhN4FCrX7sQlQtAOkd
	k9Tq35xQonMwSpTZuozCh6PmJbNdO8lwfrANQFcfKXFxSJ3w31MVZzSGnwbABvE3
	RPvl+A==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrjcrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 17:08:22 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so6219469241.1
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 09:08:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058501; cv=none;
        d=google.com; s=arc-20260327;
        b=QBMiw2P/HHzYuTkyLByqU8z2bCfJNDhWt2PYz6hyWC6gH4ceaDo2kIcgaadykzxNkX
         Cima2m4eDl86zQ2uid6y+zQQXLOUE4g6k3sARR0JLgsJeDNLJcGS0Pt3kZ9cxggeQNBs
         0nnETuEr59qVUqnv9R++Y9E1uuOWSlpLXLUWxjZwlVkQ9YinP1OSAktVUc5r3wCQpEoR
         brb5H6FTgJOGhupMmuYaBOpTSmCCzO7IqLblIP1kwp/JkoWbcK8VUK+y0pHUI9xXMk9S
         ItK0SqIZq0pdks7OoT+BibnUdbtqn+PaTwB+OUFsPe3bWK3te9PKIOMj2Jv487DhBEj7
         ky2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=;
        fh=rUKq8zeUf/vXKhRrrDYgRlGPhwY2n4w6SdlNcNni0b8=;
        b=V1fJ/GnV9V1ngKJNwNPI1YzMZPuesP+TIcMbF3AQJq75nkrMUtibQMOhBdqGyudW7i
         SlWXLMCHeKTwlJUBiTDxlNipkj7ZOc7HxfZk3tS1KYq70E3c0nDBH+QGHnuScyQzuqmQ
         N66UcPxH/njiDM00jwVYOxVNyJKzmpBJXbWmddJzwXEhuIi32efOjZumfGiZLjmuocBm
         Uy6e19w4rPum1DxYNg5V/IKnm+x6/XCdvJTvRtWKYkGsy+2SzuEwuQG/6CFTZskhKF3M
         wDkBA0aZAYHuErVfn/LSRKyUfJZE9NmAfh/N8x4lePPtUnS0a9t2MxZZZx2XoUhn8UiI
         0X8Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796058501; x=1796663301; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=;
        b=akNoAApWASNnTlZBWNpuoR45r25oDfn/4NiDRhAlAOYcPQySstDlEM3wSba409W05y
         dqNYhWbcqPq+79/JQXJ8DprWgzppDGW4sCcfpjw9UCrJOCEuB0FmiptpS4WkkIEQGfwa
         +yp8GB3fWj/OPbDOeBQdedtirzvyABBd6ns2gY5V3DV3+G3SlrpKKh3IVaz+EJqNgTKw
         B9vibo6W5CQigq2HQvOu9hLmM0UHyung1kNRjnWl83zqVIN1800xWdm9Mt5Sqd8+U07z
         dsaswiWGeKzAzC10x4bRrfszEZ8dC8oLFiSR66qQAS8AfwE2Yd9M6Mnh4HtyH5OyiZJf
         VXzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058501; x=1796663301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=;
        b=XTiEYnRNTfnmvS7b6u5SOcuBbzo4tw0k1kP1/U5FjpxzAwIqgVQQ7lp8nHFkHzbVkD
         nYd7/ISAP10AEX2akHp34tTLuWUaBlHQMFbOKQMPLobxjXlMrzFne7DDfmmQaE4rZ706
         lRHMvljnP6SqJhBXcwUPOnV0E+fgyHe8Ue70+fz3vWAzRonPIjfwOYC37ZRR/+SL98Hf
         /NN/IiXaaTEZmWN+yoLsJoKRrZ/m0vgdjWK2rVj97lAGig0KMT0YNjH9DKem5hcM/428
         rLuU2lpt9aM/wQ5/EtLfPiUbIEXLBNIRCSToZ2TvYwE/ZZHBRw5QrQxaXPinxqr16qVM
         2Evg==
X-Forwarded-Encrypted: i=1; AL+hErFx1+yzh5GMPFjFAwxq2qY6OR3dOUyzR55P41CEGqfpK/UigGS2Uv1MrN7ucpvtPNqmZ8lBaqDbg3ToOQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/GAVY3MKo5rQsJA0xYdl0lk1xwMa1l9m5h9wEMwLLACVSEGdDh
	YNKK9unnAcIqrdRLKyz/2hrTNkZv/l57THFOqn7VCUhRgh/F4JVe+y0dbLUhhTlVeRSnZgAnOp5
	LZ+L1AKF9lV6qaE3NpLPDrMpARKkgsACB+HU2fpZXmFzi0pae5r01NaHrWcxwQA7/mQ27LDs4s9
	wgijMIgBiEpHhXRy8e5LkVHSHeg45JbF/XtB6uosMz
X-Gm-Gg: AZFdTZca4J02ZsnqTpgeZYjZKNzfgt/H9ZB72i9FqGmpwVmPOzouoXX6YUyUtFK2CbE
	7TEatMtyQgrjRdZLDN3yD28Zc1iqL38nzfyEosLKdss80g/SMtW8RmrKXbabaqjyAv96tEFG0E7
	E0TqfEHOVg/TLjBJuU/CRbZZ6K2a9UBH0wvoxudwNyerutw3/8Ow8Qj0gC+A==
X-Received: by 2002:a05:6102:508a:b0:7cc:1967:5e3a with SMTP id ada2fe7eead31-7d7395d0df6mr21101797137.32.1796058500955;
        Mon, 30 Nov 2026 09:08:20 -0800 (PST)
X-Received: by 2002:a05:6102:508a:b0:7cc:1967:5e3a with SMTP id
 ada2fe7eead31-7d7395d0df6mr21101739137.32.1796058500395; Mon, 30 Nov 2026
 09:08:20 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <5129504.GXAFRqVoOG@rafael.j.wysocki> <3453261.aeNJFYEL58@rafael.j.wysocki>
In-Reply-To: <3453261.aeNJFYEL58@rafael.j.wysocki>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:08:07 +0100
X-Gm-Features: Aa3M54rB4CNs4YgI9XN4zLuxDnUPi0PrVpS0JjFHO1N2Z3lBLwv-AHT-qWJFjlQ
Message-ID: <CAPx+jO9=yQqQJ0BA-Yu6iNDqN0+b+NY1x18aJJ6VL3z9fYrKuw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Alan Stern <stern@rowland.harvard.edu>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX/eDxAt15y89n
 Hfb/NArA6ZcnOQwOkG5525uNs5c+q672ON6NJYcEPqtU2Wh+RRuNEuajn20sjKMJCZ2u4FK/S+T
 lf/Q9dVrs1B5BGkeN0xazt96jJ4vZUdoozPoIABrT5NFQUExphHmIunJD/l4gu8iPyXiSaaMFyJ
 3BIFVEHXAQO7QkjHZvS/auVvx08KDOyDOkVEAl82QBQN9sH5v5CNAk3wtkvkTJ5hT372rSn+240
 sbMJ2iZRMlif4ol8d+E7sFxezKtQEiQyd2uL2Ltcl3+imjqUpYmPtffZcglGJVCncK34DvCSYhX
 n0RIYLhH1beTnPC6Z1w76XbKoSPeMml4mmQdD9KRXIH13uTUbBcEPuBNvm+JV707cWI+9PhJLRs
 Co6VjdV5gra+nw7rsbsOcxmpTu2WebH7ZJNW3xCiR0soH2BCXybrHSB6OVtnkbeUpuujpltTSdO
 HI0n2XOOHm6+puYeJUg==
X-Proofpoint-ORIG-GUID: 6WGtj7N03slk6d5bglfLZn4OFGVDrDvl
X-Proofpoint-GUID: 6WGtj7N03slk6d5bglfLZn4OFGVDrDvl
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0dad86 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8
 a=FB5QsY2Ptri3iVVQjBYA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfXw2qMc2bPREri
 j/Y37x/JjR75fr7YKApaPzwpMp6MG33HQOnRa8HrttAAdrVEjuxxZfsqY6mKX57z0119iatofpu
 aj9FCt3fGaH4qxMp9QQkIR/wCkaLEz4=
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
> If rpm_resume() actually resumes the device successfully (that is, the
> device's runtime resume callback is invoked and does not fail), it calls
> rpm_idle() to check whether or not the device really is in use and
> possibly start an autosuspend timer for it or advance its last_busy
> timestamp.  However, rpm_idle() is not called by rpm_resume() if the
> runtime PM status of the device is RPM_ACTIVE to start with, which is
> inconsistent and may be confusing.
>
> Most importantly, if no runtime PM references to the given device are
> held when rpm_resume() is about to return, skipping the rpm_idle()
> invocation means missing an opportunity to suspend the device that is
> not otherwise prevented from suspending.  If autosuspend is used by the
> device, an autosuspend timer can be expected to be started for it when
> rpm_resume() is about to return, but that will not happen if the
> device's runtime PM status is RPM_ACTIVE to start with.  The next
> opportunity to start an autosuspend timer for the device may not
> appear at any time soon.
>
> Address this by rearranging rpm_resume() to call rpm_idle() also if the
> device was already active and drop the direct last_busy update carried
> out in that case as it is not necessary any more because rpm_idle()
> updates last_busy.  Also make the rpm_resume() kerneldoc comment match
> the new code flow.

While I in principle agree with the change, I am slightly worried
about users that call pm_runtime_resume() and who call pm_runtime_get*
quite soon after. I can tell if this is a common behaviour, but I am
sure I have seen something like that. Did you check?

Anyway, for these cases we may end up doing an unnecessary round of
suspend/resume of the device. Maybe not a big deal, but something that
could have a negative impact on probing/boot.

>
> Note that if the device is prevented from suspending when rpm_idle() is
> called, the overhead of calling rpm_idle() boils down to checking that
> the device in fact cannot be suspended, so it should not be significant.
>
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Kind regards
Uffe

> ---
>  drivers/base/power/runtime.c |   18 ++++++++----------
>  1 file changed, 8 insertions(+), 10 deletions(-)
>
> --- a/drivers/base/power/runtime.c
> +++ b/drivers/base/power/runtime.c
> @@ -833,7 +833,8 @@ static int rpm_suspend(struct device *de
>   * suspending (deferred_resume) or wait for it to finish.  If the RPM_AS=
YNC
>   * flag is set then queue a resume request; otherwise run the
>   * ->runtime_resume() callback directly.  Queue an idle notification for=
 the
> - * device if the resume succeeded.
> + * device if the resume succeeded or the device's runtime PM status was
> + * RPM_ACTIVE to start with.
>   *
>   * This function must be called under dev->power.lock with interrupts di=
sabled.
>   */
> @@ -872,14 +873,8 @@ static int rpm_resume(struct device *dev
>                 pm_runtime_deactivate_timer(dev);
>
>         if (dev->power.runtime_status =3D=3D RPM_ACTIVE) {
> -               /*
> -                * The attempt to resume the device means that it is need=
ed for
> -                * something, so update its last_busy timestamp as in the=
 case
> -                * in which it actually resumes below.
> -                */
> -               pm_runtime_mark_last_busy(dev);
>                 retval =3D 1;
> -               goto out;
> +               goto success;
>         }
>
>         if (dev->power.runtime_status =3D=3D RPM_RESUMING ||
> @@ -1009,8 +1004,11 @@ static int rpm_resume(struct device *dev
>         }
>         wake_up_all(&dev->power.wait_queue);
>
> -       if (retval >=3D 0)
> -               rpm_idle(dev, RPM_ASYNC);
> +       if (retval < 0)
> +               goto out;
> +
> + success:
> +       rpm_idle(dev, RPM_ASYNC);
>
>   out:
>         if (parent && !dev->power.irq_safe) {
>
>
>
