Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435130;
	b=noiANPnkzsLvdMv0kZNObkQujEjMAhPVscUKkh3ykTEZDzQ3B6akKbZ+gZ0VKy6iKwLh
	 l8q/9k7iYxGPwqk3rt9V2CksHP19eG0eafKjCdeaUMX8okD+UWnKB5yLzPb/yLtXy3z0j
	 QKDHc+2SA4+hcE4+fs40/GCG2ggWk2JEAu1F4+VWZjzxCC9A+zGBNo3HA2pMUELyq3Vmh
	 tlKkfl3XdJXPHIfaXpSM6E65OV5DVopFClcppkLoU6IPXh/Z98pu+xWZ+yAhrMQNy4iHb
	 BZEMr0cccRdDhxZFMAK2POwZm6LiL5RvBrLtQHbhGOOOgCDgBAM7nKU3zvvcIkCzsTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
	b=zMsb5iFBVUYBrrTa0uKmByf0cCs9aiPDbncSJd+f/JXs1ukcGuHBtPuf9kX6BR5+0OIx
	 +5WoAKDOuV9khdxh4k7EYzVbPQjM/fanLJdZ+9wz3/LXd24il/VMiK44126U3fm6WvSWG
	 L9v5VDkGC+NR5JOcRAHYyPbHvVU6wjSSHYO1w6LKw7RtFkOs8gUoM/hJw7jnZIuD46uyi
	 kxOQ3LX9u0YiP6+UBfPGf1VUyR0UwGcBASliFfc0y4Z1c1KNseH93/pjFP8xLz56WcBNv
	 42RZwDeMhNVTf85D7NWrgIIrZDPFBymjtihnAOPhWTYyk27cg0ldWiPgYDKLPpcarkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X/sl9cew";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0mU0on1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7B5606A31D
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 15:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X/sl9cew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0mU0on1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbMYI2030865
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 15:32:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=; b=X/sl9cew6o+4USjT
	vEU16SDV2Nxlw/WMpMfbEjLfqNzYVhbMqrMrpKs3uJBodCRlw5F0wYMECnD753D6
	02SvcB5akXFIninftt8EnQUOuQL61Oe39TWDvFf/edLUilcOjb9a29nMqna2QSZN
	Awp9ZlRE0/B/EbIGaelH5j0+3MvRstn+mVXpw/vMxjOizRKzc0HHuaSTir/mGbl0
	INYsQIOGaZq0q27r7nfkA+8fnBwIbBfyEdsy5EoYKWzI3y6dsujA2RD8HPcG2uo3
	u9DOGPek4uwWQFQYS+OCnjUlEkRZ03+e4OKybQT7YTm4yGFLIWOlSfa68nW7SdVR
	CDXE8A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjk4h1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 15:32:08 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso22186975ad.1
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 07:32:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435128; cv=none;
        d=google.com; s=arc-20260327;
        b=E9CTwi4Jbv2J8bG0lGvWEj4DrHSALwWuAzXMckG6uEajlNq6tRuWNUtznKL6glgDFR
         nue/ocyLl6N2VcRhTTJJEYFtpgr+H7LkO106aqNYNz8v705XCQ0gM6vwDEe6sYJCM1pk
         pW/7mIKgX76+WBJltIpivJvCG4DxITuBKzf9ThLq/Yk/007ylS6M8yz2QljPhOUMaSye
         H15xSwcvmCACgE+TpNh+nYF9joC1ytjgUi4FL3t17nX3ZBZt01cemXDk2C3luH0p7tJ9
         9Po30AImwWqCOPilmr3qnSVHWamr5KeLZXSAA/YMGPGWKVocdqngmSMFahwG58NyEGOA
         CPuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        fh=QeWhIHv6jMOHc0AcYjdIio/n/BvYQzQPLQyld5CSVpg=;
        b=Un5WaYltwqg4cLIMr7YTBfBdDyS/U2qTGahRUrPdccXlsz/q6pdvaKixyb4ka/QHLZ
         IMdtORhfxNncutIrw5ahrGmzIceJwnAvpZbRY7NX6kSLlWHcVrBCVRWHLtq8qG2zE43/
         /tKVLT/Ek5XftPa41mNJNLRG86KlKMDSKs2xgIchE/if8xODM4BWOHOi0hQyCpHbkTbh
         /2FHFh/NfhFxSvc5BiSFo8kkQiz3YEECOG87JtFD6Daf2r53yFZH2GbroFi9f/5WTkpN
         5F6jsFimpoWMCbPsoAR46rZetNV65HxJzHm52qcJs8Sx0DjLGEs42oDEzmCu7XvbUGnj
         5rdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435128; x=1798039928; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        b=M0mU0on1Ps2SkGpydhzAaQ70FrZAYNnaX0MXFahAgTWyVfMlka1k5M73xuIKHlHgSt
         uGbiop3xog2yKJYGN196RwDmiN2YyLXAUqOK+y5Z+CJsicgPLWqlJ0f6b3hm4ZIbUhFy
         CIz0lEATzVx8PXlOxwWpYyFxBUwNHdS6U0yQnkcDHT/cz5DstyRpHZV5PD2PlYl7QUIY
         igoeUbSZwJhEkfiF6aO4orHYJYbG67qg61IQwgC/lpmP88HDJBNgrePvlySE/6MrahM/
         4vLKoL2umweHpJVZXOH4Vfv7ah4s4+3cr0SvxZ4KxEvjjqPvbq4Ak48LFN+oceGrx45l
         4V/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435128; x=1798039928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        b=OaUgo//up5VzVfN7wOYpCyHZWsKHdADEA6JXxuAvnQWAAlS+TuQ5lAWRCSX9iMicEe
         gwL09TAp65qR+zR6msQ4uK2wJ9oAUVmK1OnQxNidO4dL49yFbxoD2HeJdWl6V9Jua83w
         eWVhbjvETsSCPSQtiRY6D0miQwbjVVkrOiYq6Xnxnl4a+U899du5xQ+m+za9ii4ZssTc
         sy3Nnb/0Jufk/uVuncM8JdCqhrJsxW0uS+IYHuhnDEK/a58/V6YdDT+lTkSJV8RW76PV
         Z5LcWy6ppFiecgNGVeUst/BWO0zYqlur1cOjXiaar7tlAzejejJw+H1dHmyvP1Xp9o8B
         XisQ==
X-Forwarded-Encrypted: i=1; AL+hErGjCI3QRsB1TeK7dxJuMS3Xzv0LXbZgEg7dFBDAw+LnO/prQFyJ54FWaT5COxrxN4QLUgA1CZt79k4GFA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFc90dHwBXNEJfKzL7YGrQjizQMO9zfQgaYB8OGLr2pVshv0M4R
	+XrJW7GNLshpn3I05zKFJrd/ZLU1JiohLTP5a0i/NDgXUWzwQwrzHkyuqfBlyVVHZeT8M4wCgQK
	R8EsBc6Lbz3fwcduEbGqySkDTDv6Dk++oAifzD8gGWTsSfOsrzdWlo9EgrMRTP8KD5f0KfK+01W
	nt4x/T44bPizMOzNLoyB1WAX0yQLp6jFL68pxs14Tc
X-Gm-Gg: AZFdTZfPST7y4gVoUUebZHDccnHDht2st66HT5iHuQx7ZCm5lRFnJetAHT+Fr6YX7LD
	lvfOfY/lT7Kma+prPyRAIv/+Ano+wxi4GGZd1X/9RtDiqZVKfi+Nhpo+SwNKraSEwWyZiEMpboC
	JG4itqRqDK76GngQI0GPYrnWVr1sVKvQOBvUPmCgWlHs9BtZ+MBVyoM1BLtwTdgj2roDLr
X-Received: by 2002:a17:903:98d:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f51f23cff3mr25082985ad.41.1797435127864;
        Wed, 16 Dec 2026 07:32:07 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f0:21d5:7cc0 with SMTP id
 d9443c01a7336-2f51f23cff3mr25082665ad.41.1797435127382; Wed, 16 Dec 2026
 07:32:07 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:31:55 +0100
X-Gm-Features: Aa3M54oNUyuHPAwsOPY7eygA1I4_fzuMCvzyFgQh5vxzs-HKhkmfX4wSQWjDmOM
Message-ID: <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: g9ylQBw-TgShXyH1mwvpBLtZVxLub86n
X-Proofpoint-ORIG-GUID: g9ylQBw-TgShXyH1mwvpBLtZVxLub86n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX576LYFs03H/W
 l15NIgIsJDWumzcltaBc/J3vQSeh78+o2Pka2r0LVCIEn82o6Rb1kQlmE1bz2mrtuzCseSq34c4
 SZhbJThonKLO9TbI2vKeqIXoWznWhUk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX/YaKvrmoaL9S
 ooy7X/rQDpMopJBC52sPvYRnyTXePCfD7LqBRE3AeBl4T5t+EI1GI746nznrcwns1nAV4aPASFJ
 P1HXt6PH5b6Lsz9ukVnysIVJzkiKfIoNEJF4fyp2IhGqg66GO0jRg6k9YodqqnfllABhUtyhOAj
 DU7m8/G0oDDK9fymfjlq1eKaJOVpYbmiS8NdoDk0rt+bF0oMI0F8hgpBijScwLinHo3b3+KJX6O
 bTmhupLA87x6PLWs8aG/x33rVz6nIhOezdSFPHvvscUzxN5jF/YYJTC7dznpi8g/pabkxcSW+q2
 B3EaBAwtRcGY6+GbZxllC84waaR3F8b8+/o7GoSz3qSn7qMu8buxGGsdoHoEYhcJ/Ihhv0DtUis
 1Hcc+uvzFZ6/9n859ot5dw1Ppf+DadDBdiZs6a96bnhuCnWYtBXeMovyqIa93qwiKqwEtnA5Lk6
 mc1w3pfUS8/6MfLNxFA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22aef8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=OQqmx2codgoiUXTpA70A:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061

On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> While working on fine grained sync_state support for genpd I stumbled ove=
r a
> couple of related problems around how the driver core manages the devices=
 and
> the corresponding lists for sync_state. This series addresses there probl=
ems.
>
> More details are available in the commit messages.
>
> Kind regards
> Ulf Hansson
>
>
> Ulf Hansson (2):
>   driver core: Fix race between sync_list flush and driver cleanup
>   driver core: Fix use-after-free for devs in the deferred_sync list
>
>  drivers/base/core.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)
>
> --
> 2.43.0

Danilo, would it be possible to pick this for v7.5? There is no need
to queue this for fixes for v7.4 in my opinion.

Sashiko suggested updating the fixes tag to 26e77708fdc2 ("driver
core: Allow device link operations inside sync_state()"). Feel free to
do that when/if applying.

Kind regards
Uffe
