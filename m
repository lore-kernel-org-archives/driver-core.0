Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138137;
	b=QW8h3udMo4mn+JNNxxEL5T+dM61PnH21dZi2KDc1fyE98k00N1+KS3piAHT+uAejAQRg
	 q8U6dwNURD03prSXWxtbUZEHF/0C3zjzxtdyOBng1yNEJX5BIhjCqxj6scQfWhYcSG81e
	 moeuFluCTKcUt0ST2qLi5Kbiwl7wFAf5Etw7Pe98vT6N/nzv16Ie3S0lWiOcxQ7WZnqoZ
	 jk0TY53fnYGVE4WIAPMy6FdbUSpLpuWm4oSGGZU51sSJH/iSa3NELaTAbJMtPrlacB2c+
	 VOoWCa9T4lyDHbJSA13WDWVK8aO3nT2tlnPzOVYiPazbP2gzLRKAsSDTYRZ6I2at6+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=;
	b=ZxYi19qvotbqykjTGryc0DovC3bi+TZG7kpA2PcEcw/eto+qj9Vd9PSqezp4qt/eABqz
	 TLZ8LwbjBdCgzkTXJD6fBoYN6WVncYkl+dHSRg8AOvVgzgGkKMY1wVoswVGTAln+uOmck
	 szZ9AQGcu9MY8Xptj2WOB3NuKoSKeTvW2jU2r5KUkV9VzbYvobLqFV3Zvhfx14RiS7jdM
	 ObNLJCIRI0zqYVzGQpgr2UquspLa3tvsoU4nmpdt0m35xBb2tq3RE0xNTwrgD6+LMDxkd
	 zYGGxpLykWLZr9B81siLTTNXSlFM9+iYBndHzJKpkvp61b2q3x+XaaY6RkISuGdD4rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g4E3SE4D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N66Gtl9T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270C8606A320
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 15:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g4E3SE4D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N66Gtl9T
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6l4c085497
	for <driver-core@lists.linux.dev>; Tue, 1 Dec 2026 15:15:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=; b=g4E3SE4D+swisTRA
	5NW6HSvPorS2xDHQPXu7e+Xemz3WjS6l2Th/pLY44FKI1YYFYyEwRevF+GTQq6Bh
	JA2MHRyViR7hxoV0KZ4klPhVIgtTLyP3jSh41HVZVWibQZmKeQ3oRsxF8Na8DWHp
	Pf/F9IdShxHdQc41rFCmH4jlWswNXaRp/CPLOA7FpL1YQMeE9o0Igv/rFFqanVRK
	iFRunjsH4kiAOYJux2vVwcTMcPRhTUIXlyGVb+c8lTZ3d7S0mOweL9qakOynucjg
	+sNa5qGYPdYNzM303MvAHauUGeGBQeayBm4hV/VdA978Jw+Jye3Jh1IL0M10gckU
	xa0raQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw790wh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 15:15:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so84453465ad.2
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 07:15:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138134; cv=none;
        d=google.com; s=arc-20260327;
        b=WTKmGDQ0fXk81/C+qn6gMOxh0CRJGYORgJ/hiuEM7jm/GOx2gR5bT6EPEr0tgOh5N2
         ba8gEBuF3zM55HrRnLNviOk/dR4ffpYXoR5DgvxkzIqyx/9zpksSwMw7ZmoqjbmFLvsj
         WBY4jq8J3RfYemaWxF4WgP72hVWovWFlXId9UX+VhhqmyD4YKpIlL5L8txMMD30w+c1a
         DIud8qZDXtfHbUSyhQHEKeljsEoNtHlnqx3wUneQj0zn/VP48m1tnMxuYEkORQQzt4EK
         kMO+2xDGmsNG3epCrCjT8knKybAu2UReCOTEzj+onweq+kOwdvYSj3O9Sv8khE1N+Qfd
         /TxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=;
        fh=G8ICrm2Bpj1ZiV/WY1FXIScfy8VLFGEbWOLY9wmDm0s=;
        b=CmvAgI5S9FrcNKeDbebqg+suU/TgRArGAHuW0z4gWPTQ+Gu9rERTlpgenK3tTFMtop
         doV4QRrbSZCRMHMdOWbiTj+NrvcVEkXiu4LvKhnyLgwxgixjcOvy0deLX7Dd3fr3r3as
         /4R7qJjhB9SYZGp1dwWWg+Fz4ljWWOTpVW3iwtH3mSbqcx2X3i/h9XlZM+p1b8UhAzNX
         BK8vRJz0lsQs6c/1KJDxvr01Me/C3Lz5YN95Y0fVSfSwHhgCkcDefs+94T1zb+vmmSzR
         M36dXHyStn1vm/dtUQn/UwA4vXOGEzX2GaDfanOdet3ALkpLoYN08OFGCpqNsaMCNYkm
         ITkw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138134; x=1796742934; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=;
        b=N66Gtl9TZiU3N0cOvjCYnCCstpDO0Gg1Xyb45kyL6gyFdsL7d+AENYnloF2hsjlA25
         Dz5doL39zu4OquvsuQmqIwxke3aUXGThGhFOkMBTjJdKzpMgSYpgdOga+oRdRV88Uv36
         L2YB7oI85PKps7jy+wRfh9qoqfO7NOy2C0kUsrTrXs90WIaiSSDAFv/sT6xEsmX4gVT3
         yMERHTYF20xj3G7JLv9HYvSW4NqJZmBOKC9CknNJmakfXqevwIwTuyCFmGrDAQMwrk5V
         bWzD2WJUuhFXLtAW0GoIM8atNgcI4FYZK/YpFHZ1jdiFirz4eg7KXCoDcqnQV2mQI/3u
         vzuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138134; x=1796742934;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=;
        b=HnmYXfPnsKB4cGKeWZgDYdUqThtbqoVW/errs3maPK746KMakj/F60Z7mAAmCNX82j
         E74i4eaZFO7WA4yGqebufLi1eAJOBRzmEk5v3jfzWaZ639t3vb6l5Yg6QuDIOeFBStcl
         lbSr2koR6j94Kcy3Jaq6uAbtBV3Pvo709rdaunc9YagoBanKNhkqGgXGWqtLfBTvPfAa
         cUlG+OWf8Um8IfjVG9Yyl93Sb1+uGA+F4diciI4E+tTaoGWp0Il6DA7nryKnswG/wRAf
         vYeVOoTDiC7Z0flE4IaFo5xCuTl6dedxb+IhBAIZfl4j0ySY9/cGwy2x7xnJQkZHmy5E
         XAnA==
X-Forwarded-Encrypted: i=1; AL+hErHJfiEdcjjaBRJremIv7oBBnBKvLgVvlWVe1yaM6k6wwZ6dMATyXOY/X60Pjf9FU5C0jvQVtKpG/M2unA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+/uKJ+qpTaFGxjb4tf099oT1TtwkmMbpXm6maupF+gdKLIWfUf
	KVQnFUWK95889dv8laaZ8o0+bx7rTeJSAtfjPinssW8fqgICJByIaBTeTQe7zturJo1wNeFkIxI
	2WD5/63R/6UWz0fFfXqeT6xVb9aM60EaEvwW/jzJaL8A4B10EFdr36deIjlh+wAGDZR/c+iLEE8
	bR18scwjJzUnv+7PUqi19IGb8qMEKMn1UP0KeOBA0r
X-Gm-Gg: AZFdTZerhqkMC3+wUFmcY3WpNGYPnhXDFz3iSJMQquGgO9EYkLeijceQJLpIXWxvB1H
	k77WFk1Erko6//6ClmZ1BdEY91LBOK/CyqSAKfLPCZtZtI/vaJPLah3s5HEQgJcfnOJ7IR8e80F
	P3Hnf/8aFya0xlrb256IRPG7RYdf0RWRMwSqbnE6SMhGRsT97JPNc3UjP27g==
X-Received: by 2002:a17:903:37c4:b0:2f0:422a:222d with SMTP id d9443c01a7336-2f0422a30dbmr389824985ad.22.1796138133226;
        Tue, 01 Dec 2026 07:15:33 -0800 (PST)
X-Received: by 2002:a17:903:37c4:b0:2f0:422a:222d with SMTP id
 d9443c01a7336-2f0422a30dbmr389824315ad.22.1796138132734; Tue, 01 Dec 2026
 07:15:32 -0800 (PST)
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
Date: Tue, 1 Dec 2026 16:15:20 +0100
X-Gm-Features: Aa3M54pb3yIn7wHc-NtJX1dH93C-kWxf_Z7y2M6wyNmKznBi8PRpykGwj2HOJaY
Message-ID: <CAPx+jO8Y61kZmcEB8jsnp5-5WofptfPgHraxjdEHCR6PJK2tWQ@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MCBTYWx0ZWRfXzygdZRPyz26D
 jRVAcROhFImJT3NMDMt3zE2HLCrNqhScL0CIYd1zqhLxj1/VO8TVezlppAmHh21LIoUdP0rX33w
 1H4ViMOb62ajPWL6t2MFLV7wCE04M/zHaZZLM21QrWMXOmoZh4aBeKZkXBA+/1/kO9g4bkkWtNf
 bn6omdHDDuKqgzN4RmrC3lbfTWhntDDRP3/6srPVel6h6XdP+sqHMgZMA95V0ue2dQ2pcx/7eZt
 GO1iKwpj2VzyIsp+NB89SFs51h+kanGCPliKHKP09gsgeuNfxN4TUyYxXnxvaPIYrq42Nc0j7kt
 q0QsBi7YgYt8waalIIXsInoK880FbQc9VLQPDqAN6evUWSuZBgFFLSXt6ANdSZrCzjvf5kbPTU2
 z66mVYIe1yXXez49O6y80RxSqgFD0ssW5dX5DCbHxYCRNu67b9x0CLe1M8zJplsQf8skYygdYr0
 epTBIA9GJcwzPosAalw==
X-Proofpoint-ORIG-GUID: 7gD_tAJRa5O7HJkV7jUQXKPjWkKPkh30
X-Proofpoint-GUID: 7gD_tAJRa5O7HJkV7jUQXKPjWkKPkh30
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MCBTYWx0ZWRfXzZcwaZXGy010
 wf3XfgnIMJzSmxUX7Cpasyni0uttMgyc2+s3okEAIYuPCX119m6Np7fPgdXet5X0hpPkWESa5gJ
 X5zdseUnBnJea0CiNleLtZCpYTeayos=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee496 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8
 a=JuVN2rSL1qdiH_fXFCgA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010060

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
>
> Note that if the device is prevented from suspending when rpm_idle() is
> called, the overhead of calling rpm_idle() boils down to checking that
> the device in fact cannot be suspended, so it should not be significant.
>
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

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
