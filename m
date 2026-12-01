Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116616;
	b=tzeGFvPzhBIVZ/wnE+i6IHc9qw1BGdfXFJAIqkKvTIYIbxIZQ12lJ33mQRMvp9Zs5PSx
	 H6+gcnzxV5gJfTECmhjbcObRL01IoyQvBdC3G5ZKf+Z249mmDGX3Qy5hKHbOYd29H/GtO
	 rHFbYCiO8LjD5TN6xQvWC4takvkRCaJ097lCoSYRNhFcHin6yDXCPB+abQW/MaI0FZyQP
	 ApTD/o/SZsT0gO0Lj8oznVunq5isDOYmnpT4i1TwbsUtA4sWxT2+7nQTmo97akDrANqri
	 UjFcALL8daBRR+ZdOUJyBQqOvDE4/Y7W3+7CiTWutbJSOO20k9tzkOSVyJlCvfCzAJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=;
	b=T/pPWPUZBgC4NdNH8QBLp7Ovknb+PunQ//pm1jmw2DxcOWTAaQN6a1Sb4zW5fBsiJwvJ
	 /kTCdeArtEaouswgRUTxYXn4gdaTxN0ZA1kFvn0Sx+NYaKq0X48nkQyjDRTLT4Kcpy+/j
	 cna9rknscIOHsWPMfEcztWveRzEIuYrMoyT95xzfr56PuGumJwArKh0A1MtWW8SV+yie4
	 SEUJA4xpw0KSFpLlmGuV+nW4W+rHaPZ+7pGu4k+7+Nrg/J9xlGMq5UQ2Ib3ssCOvQ5CJz
	 C9smy+GfXtc6hCdtyJbCoo5pnAtmT7OwZV9zCEuYuX43KlCdQdwcfd85bVf3zo7Qb+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jHSCKFdO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fz2IasG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670B4606A31A
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 09:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jHSCKFdO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fz2IasG6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18EJ9H1043725
	for <driver-core@lists.linux.dev>; Tue, 1 Dec 2026 09:16:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=; b=jHSCKFdOA+J9NjZG
	eVMNw7AHADos4hKkKf/zfYspgY6WVG5rdKKarxeWi87Jjalet4q9TVEtPbZS71bV
	LsJOF8ZBWb8UChZZqgGMJtnZGLFe4KyaTkptj5pI4s5zNUvHYzGMP2ROJHUyBr2B
	lpU6S9f+8kewyEI3pcgYNS9rzaj2BwoEHVtimTIRWxZzpvwqdCnNR0S1vRwFcNUv
	tXWiiTJYLn0JKZ02IulLWNyJ7W87MG21REZN7auGsnxOmCIz/ce+YUU7gKrNTlhd
	d80PQQzE5D4f4cw2i+VNpxuoDLx8x0oVsxYf/JyRCVisdIErxDwFQYhhQHUoKpox
	X11HVw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31wp3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 09:16:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b852fdd55aso3754369b3a.0
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 01:16:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116614; cv=none;
        d=google.com; s=arc-20260327;
        b=np6TnBk3IxftHrG0zczfM5RbexNk0IbMpu0qTd8369eDyvZrTmJXLZX7+01Uo/sRs5
         Jz6In63r7Gddhk04+0sdk6H2jZ1ZGctrBiPYW3B7CnaCNmkn2DIHXwOWTJTnGyuP98EZ
         46j4IqsMyfko2DoFC6NZCaAiOdDBoseAlZfwL2LgZFljnKzYUCXRGPSf4SbIrKvGs7yR
         otqRFxLKDSJ3P9uKMbw7iq2RvFLVIO5SFrwTvxlpu6IfeLMUPpZzEe7JWknT1rQSoF+u
         yzaiYXIidUPOkLQGG6rjwEGosdf7uocD7TwPYciNoWS61JsiwHeukyPQwQpdGIqmXBVt
         AZKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=;
        fh=mK5Fo4wnaFpqCs5qywg0qCPoJdx7xA+z3oQkIX27AhI=;
        b=fEC2cnvOUde0e8qse3Sb77rKwS0Ms7HwFz1wkEcJIFf+lmZVH6tOu28NheCGXlfMuP
         KIEgETbc2y5Od1oZwgVo3WgsRbOo3oVz9DdBOpIdyiP+qVcaRMjgJD7bos+YuXIebqFo
         KCjDI4LFLZ7hoa/TT7o/yERUOxpdD6h1x7XRK0GEyTtI3PFau8hd0dDnXhkFb+QEUWvN
         GP/BuZQprBMQQlP2uUk+dugkinDhSHHSKisjVULbxcZDEtyj1yVYQZI9lBXqTtF8U1w8
         ffDx1LUff6XPI67CSRJAj6EZAoosPiSY713O7u3JkV7AJLO6w2GXMOSj1lQ+rqcIyjgv
         xGLQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116614; x=1796721414; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=;
        b=fz2IasG6STnvxFtV2IngL56L8siko+PqcIinYoKmBsk4sM2qkqSMW8O+zIYlMZx/ng
         t+ihIXNXj4DmZbLjYQA0WYm9dhm4fjWEN1Xi5HnoQZDBn80bGTrgJL6Ewa8Gfc38gxCc
         lb+ntuOmsKYLiJw0R22V2lnix8gov46QptyHF0rXOJ4/F8UhQDextmtKAXdRUJ7PzhVc
         dtxwXJDD3PNIyMsO8q0XcNlHZYliviFf94ou1oIT4k6Q7hmVilq05MjrMwNowVVrnqql
         tcavKsaAcSSG8+3aIDdhxPoZ+LHyixoEqV/K7e+UVkJ1rzw3045HY6iKYYrUDRKIT01m
         5p8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116614; x=1796721414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=;
        b=1tuU2CT/eGUVV34wtek8TOeIJaHsCBF34Xv/sjUAHyFYdvMJTHQDaR0fIiraby8fYe
         kE0Y/6UOkLfZMRqLYJZyjTVrWuBruP/i2Ot3xjbb902KBGbmCIV4u6tw9BtLfM6qmB8F
         IKouN6puL8a8ESOso43c5VgEzSRGSJ/plEcen2jcCpMSPHJwWptFFnp7Yz49V8AzExSO
         +isjQL1cEUKoDQntDfiYYcOjF/jzfFr7TBeSRswGAKsPrqcTy8i56zqxfzoiisWzBFDr
         vm9upmmBBYQtFD/yBbHUCujxk2EncU4SWAFuj+kK7845mbajPKpZMd7phhM50N0T7ZIU
         epSw==
X-Forwarded-Encrypted: i=1; AL+hErGVscItV2Bqul2k6vXcSPQrcgrIoiu+I6Wc8A6UVduJd1s94opk9xMA0TrIFmvu2UL1O/ppVZtVvFJ55Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+W2bzbx7LAg2cM/eJS7A5XfQEjM30zl6FbIoYq7wmQnoMSeTUn
	1Ts3IBKM/Hbir+2ekUQiS8lrB73xBVugVJBOZ2+1d4C0A5TvZES8K4RyqWuNdBjXwLhTgwP6gNz
	OKQH5i/g6gw/lIz1jM1mmdbynpl64FRVQjNdxIrgRiCw0dTdy/95rFYMfYAthmiN+fWw/6T+wsj
	dFK3BtO0JHlpCQiGfW97ChSi4r+hIPWkxlVll3k1qp
X-Gm-Gg: AZFdTZc7ey17USsDXcFGgXSctk3IH5GoB7jgUOHuwvtn1fEWKIP3zwbfXLPo0O1aqsl
	Nk01aaF4+lTkRegHb8FwK8sCdosutFpdQROvH7hQraTijeexuJk9jhxGEqsFP7q2AuqViVQ0C/t
	cqiqz5BdrLYQ5Xx6j4pgbyzIj4H8utx5Kz2iPY3+VHK3X+kmk7g5XemVXbfQ==
X-Received: by 2002:a05:6a00:94fd:b0:89e:df2e:cebb with SMTP id d2e1a72fcca58-8c87d51ede3mr38688344b3a.59.1796116613782;
        Tue, 01 Dec 2026 01:16:53 -0800 (PST)
X-Received: by 2002:a05:6a00:94fd:b0:89e:df2e:cebb with SMTP id
 d2e1a72fcca58-8c87d51ede3mr38688317b3a.59.1796116613259; Tue, 01 Dec 2026
 01:16:53 -0800 (PST)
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
 <CAPx+jO9=yQqQJ0BA-Yu6iNDqN0+b+NY1x18aJJ6VL3z9fYrKuw@mail.gmail.com> <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
In-Reply-To: <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:16:41 +0100
X-Gm-Features: Aa3M54oA_Adh0N3SZj31XlSsQiOwjqhk9qW8wPiWhPH_TWj6JbI5NxrQ_g6-OBo
Message-ID: <CAPx+jO8optWjJzF_z_L7c2V3EWNQyZ8PJCYhzHyUd_z2VT_h2A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Alan Stern <stern@rowland.harvard.edu>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Uz0FxVk9Ld_3ygmEn3giSs8OboDgFlwx
X-Proofpoint-GUID: Uz0FxVk9Ld_3ygmEn3giSs8OboDgFlwx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX3AODp1E/wSZc
 Jc+j0j6nEDTvO1d8UKlwqwNCf6dKdQAnkmBB4z4S/IphmgeEMN+bcuwkjMkZdvOWW5GBpGRQu6x
 n9xbmWHVf7gcaBa3o4Vo4OeJXUcm3sz+aJBNXr2MH/pBJ0XzN1z1zbIiW32f/RSGotA06eM+1TC
 CBr9mEVT/bWK/f7NoM/mi7gEBGPRsK5OOHH/uMcTm3D3drIQc1p/6kPFx1HV3L3cEXlND9Blw/E
 XIo9uF38LNjbWspdMWkRF2QYfkeuwn4KpmppRMDmjaYT8DdPSvtAeCqQSiWVtp2JLZ7Jx6L0ntD
 aFnKV2juzJtN/5GwEEujxHD8H3pTmmFO8c3/6TQfbTiX99IOqLSyqSkICqSqyZRf8DvL0m7ipKO
 j75FWcZwvmHjukojprYRVmacTWwUApBtHzaNPjVKbyjzihxcWMl3JO68cTiiOk0JTTwYwbmdIUr
 5pzBrNPy5uebhHwLjsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX6CmFBzsp+xGJ
 ytPZ+cHBLG9/YSohqwOHYSZbJ2XtbolPHQk50xu9TUwftbS7EYNHjI4/GRUetLtY2ch+ziePpMJ
 NjJVpBQ6M0+6SbaLii5WI0vVH6m47pc=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e9086 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8
 a=nbYr6Wm5CaPK78Cik0YA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

On Mon, Nov 30, 2026 at 6:25=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Mon, Nov 30, 2026 at 6:08=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@kerne=
l.org> wrote:
> > >
> > > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > >
> > > If rpm_resume() actually resumes the device successfully (that is, th=
e
> > > device's runtime resume callback is invoked and does not fail), it ca=
lls
> > > rpm_idle() to check whether or not the device really is in use and
> > > possibly start an autosuspend timer for it or advance its last_busy
> > > timestamp.  However, rpm_idle() is not called by rpm_resume() if the
> > > runtime PM status of the device is RPM_ACTIVE to start with, which is
> > > inconsistent and may be confusing.
> > >
> > > Most importantly, if no runtime PM references to the given device are
> > > held when rpm_resume() is about to return, skipping the rpm_idle()
> > > invocation means missing an opportunity to suspend the device that is
> > > not otherwise prevented from suspending.  If autosuspend is used by t=
he
> > > device, an autosuspend timer can be expected to be started for it whe=
n
> > > rpm_resume() is about to return, but that will not happen if the
> > > device's runtime PM status is RPM_ACTIVE to start with.  The next
> > > opportunity to start an autosuspend timer for the device may not
> > > appear at any time soon.
> > >
> > > Address this by rearranging rpm_resume() to call rpm_idle() also if t=
he
> > > device was already active and drop the direct last_busy update carrie=
d
> > > out in that case as it is not necessary any more because rpm_idle()
> > > updates last_busy.  Also make the rpm_resume() kerneldoc comment matc=
h
> > > the new code flow.
> >
> > While I in principle agree with the change, I am slightly worried
> > about users that call pm_runtime_resume() and who call pm_runtime_get*
> > quite soon after. I can tell if this is a common behaviour, but I am
> > sure I have seen something like that. Did you check?
>
> I don't know how many of them there are, if that's what you're asking,
> but they should at least use an autosuspend delay.
>
> Also note that if the initial pm_runtime_resume() resumes the device
> and there is no autosuspend delay, it will suspend immediately even
> without this change.

Okay, honestly I didn't know this was the case.

I believe the device stayed runtime resumed until there was another
explicit request arriving to runtime suspend|idle it. In that case, I
guess the impact from this change should be rather limited.

>
> > Anyway, for these cases we may end up doing an unnecessary round of
> > suspend/resume of the device. Maybe not a big deal, but something that
> > could have a negative impact on probing/boot.
>
> If this adversely affects anyone, I'd like to understand why and help
> them to do the right thing because they are probably doing something
> super-fragile that works incidentally.
>
> To me, consistency in the core is more important than preserving the
> existing behavior to support such fragile cases.

I completely agree, but just wanted to point out the potential risk
for regressions.

[...]

Kind regards
Uffe
