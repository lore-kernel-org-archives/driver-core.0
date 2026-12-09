Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823081;
	b=5iYaPAcDC5Ody7W18sd4Rz/wFATzcn2cS+vkz7TJf7QgjKmZgAETFod6yKC9NV4Vc5ck
	 Ij45wkeifU3mNPkuDBTYMi8eCWTy+V+tHDW1CjXXulQ446FsHoYuxoIyV4PGZuQWgVTIY
	 kgRpvLP/YSG0TWz94vRxiSwTNhZTRwiLr0v77PgJp2yZfvJiduM6kqJOGbntNaS+Asui7
	 pEoRR0MpggjPOTfbIYqw8Kr+jPU4ln+fDqQXfyrhlqlEcfAJcLzf1CdQD8lT9AicZJHsc
	 JmW/1I+tHyitFlS8kBLa9Zqqyul37Avj3pHjhCakjZcJFVf0ncLUaZG7rZ/F/r2YaAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
	b=qAsmlGT0U2GvX2uSHhUCWFoToUTg6XABnoNbetGPAZehNG/LxRtfM5APiPuACz/7bYt9
	 pobRZ8ayjglJb+3Y5KsclYHvO7psraUQ3Q9/x+It6OHcoLxpZ/YZJBcl+RpJlDVMxy9wB
	 90cZzfkIob9Fd4YU0s7CzUYvUHZko3I8oCuKDjGe0rEgC2fPIFA+w4GQ6TXiiV+78YwKu
	 nJiYnn9+1e04TIutCtIPfTjjnK9axDudnPRxQOzwCivcTprXypAUAyHhbc1WwdLcZk3Ce
	 8Y3ZKedp3ObDOr8z6eNf58whbzXoEBmzs4Mds9x0MrAV8zzx19nivui/I+YstJMbC9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7hGPT32;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Um/Gzn+I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0FB606A334
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 13:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7hGPT32;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Um/Gzn+I
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlTY1101053
	for <driver-core@lists.linux.dev>; Wed, 9 Dec 2026 13:31:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=; b=I7hGPT32gZZXqkRU
	0YMMsW52Ue7K8I3/lMfN2N8HkaaskvYZF4EgvpbSsCSocDMuRiptdg5M2t/maEv8
	7H/cz4SWLN4O25+tMytKnsLkemsTtWgx+ttiyQvdosgRqVDIrHFiR3bVkjLnney/
	uso7rzPY7pbL2rUXPQMgrYSWwjJge1Iqie4ke+2rPd54+e+nnqYq5V24SqxN2xXJ
	ui6RCFn3Sf4myXY8PSZoILga6utDFyK6Vw1TunJ3W0m17xObIsX6Ti0gZ2C4mGgv
	Onuj54sbdJg2ayWR+mhEi6HL/TxyhliT++MOLDG8KEi/OlPI9fHMcauujvHRWTt6
	vEJ4vg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93hku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 13:31:19 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so8628255ad.2
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 05:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796823079; cv=none;
        d=google.com; s=arc-20260327;
        b=PC+Pb+1+GXKRV2Cz/I6+OrLL35jaeZFDBmxj3AiGdEa2OWwlO9F/v3UAcJutRnFt75
         oGrUyw4xjPjhXvEZDp8fKPVF9Cm2eGuG3yae/r59dsgEaYCRYpni+D8cOxdhry4yi7VC
         1uJ2oiGshtA+hmrDWptsMC24vblF0WVqG8mZqODWUSPHQrmqPF3JSzQoVZeK+1/dLIMn
         TB9T6YOyaeksocrfOkbQOd0bFPRN+9wy2W/b6P3J8IHga0EnRe1eKMti8bmvqv4+HZ6Y
         tN0BjHIanCKSJwdWIw7v9YFl46YEG7PAeQLC5TvzEkdKyiAS+cn1DsWPz6K1fHjTvijW
         mipQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        fh=L/80K+epLuzXTd46XiDz40Uav12cNb1Pi9T6FowpX5c=;
        b=ZBrQd2Uen18I7vQxfQzCNgxc1sYx4/rztw3Nx1SK3+2zJaPZsOkhFWlo8H/7m878lm
         p85QViKTABup9aH+qWshomhXPinRPpRj66F98x8xzjhu622V5PDOQrTJlQWU7Nqawz+a
         rrASmEkjCzFML8QrviTqx7ivkz0yTQl7JDPVl5eFcOG80YAxOmGUnoHyrbiBYL8k3jg4
         TVu5d81J/HosrUmsSvAJyEoiK9Hina7xgGNdXQ6dEzyoA4dg0atQ/rvSDjZpkDozLdMQ
         EbVSCWPZoGaGeBg1dsMTSHKiXik/ddZIBYSs4Y5GVBJk8va8kya88JrbdS8e61cSVxdz
         xNBw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796823079; x=1797427879; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        b=Um/Gzn+I0q+2TslZf1wZoOF9lEkmUWjfDuHDjtIp6/RiN/kDUwjC68tSMRG5wsCYsH
         xcRCweLTO23Bxzn447Pa3azlYQd9U27LTumzQTIq/Vtzz1pvUzyw72x4cc0AtOMai5BP
         dTQ9T+0mjjHFamFMpi3FfHwB7SAlsz8/b4F1nM30mQuuOEwFu2gFa/UdzfDMXR4jU/RM
         tjCztPtef4Js9eTCe5DDkrTGFCGLz5qVeY8xMbHBb9blSDrQpEE15f1srN5rrD5tAWQ+
         8wsMty2aB0tmvmWXk7JXI8UG+Tvt8hGdls7ji8FuadKlWurT9RD+0TUOUHjjHfjc+9lA
         zPdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823079; x=1797427879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXxCXGx6K9KsdxEMaQqWuZI16w0tO22xpLLLWQI7ZDQ=;
        b=MBs7sIYasbkuV0AcDJsr5y9ObB6ZuKddR7tMQPCHk0Bhz8Wt0DKg/+DlTXjiSWL2Su
         42mbDLd8+bcic2xXyDJBnNG2t/ZnJW6XpaB9Yyy3LlnO2oFEHWCTzPZhgQ8qi+fbnjy8
         MlzDLue8MCK1K2+qCzd4A0IML3wXqOv0BD8GNFq0PmTHusNeUzOwvt1YaOPaFR8O18bf
         Itq31qP38c1ro4aHg1ktkoTUWrgfFAAaEwTXIkvYWJe87iMe46ZQ+Ly/zNFmfryo96vr
         UwsqMHUK6YqoCSNsirZ2XYQ3h4O6Zu2jbhER2aa9lbnxI8Sb7S4wSfr9Dt9+bSHOENue
         4lmg==
X-Forwarded-Encrypted: i=1; AL+hErFPwkpigfi5c1TR5c8DY5PWhHKkr5QXoa/ezeYcg48b4BGhU/pWD6bTbNg6LOuIV1mZkdD3H6zhAmlmVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxq4vDt3B+wo5hbbN4KM0WE3LQGeltgM9jYGkAwSgOnUAx1rZN
	9io6fckDGNyHN41feXdWuJJ7pM+K1ujEFrWHPC63rOLvMGm2Ae9xkY1cuOr4+4qNgEus8AWiXOV
	WzeW5XSY98rpnJlq65QQfm4eob+kj3GinrzZvr76yz0OAF2qmBxCd1sqMpGkUPGTyX8lVO3lVbd
	IfVTsPtdJPKtWThCRVkir3lovmi0G+wnKyZMZ50Nnd
X-Gm-Gg: AZFdTZe7oOkmSrSacHARCq/LcQ0RviIlaCu4t6SbPNTONFzcJwUoRxAh73W7vTyAHG+
	ICPdvGzHJ0h/Z4oZSKaNwyx7BVxtqKtWWk3pvxsn0n/eBsVl6jXVM7GePX/rJnUG2yiowIdkGCO
	T1Viu3uTAFwQMlES42CfQvZGWCCJrkR20ETR6JUKTfAk4I3udVBNTFk6lV+Q==
X-Received: by 2002:a17:903:2345:b0:2e6:136e:f264 with SMTP id d9443c01a7336-2f42c595e9cmr29791745ad.50.1796823078551;
        Wed, 09 Dec 2026 05:31:18 -0800 (PST)
X-Received: by 2002:a17:903:2345:b0:2e6:136e:f264 with SMTP id
 d9443c01a7336-2f42c595e9cmr29791275ad.50.1796823078035; Wed, 09 Dec 2026
 05:31:18 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
 <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com> <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
 <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
In-Reply-To: <e82eb7fc-3acc-4eb4-bf7e-fb5626a9b32d@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:31:07 +0100
X-Gm-Features: Aa3M54obne3Guc1168oV3_wP0f6kyfKi5N-jrrKQpLMsfXCtOlbFGu4Sot_s_8o
Message-ID: <CAPx+jO8ZeRhUu20ftUHo-8mDO-3vyn5bq0EWuS6bZq1PorJtuw@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a
 pending sync_state
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b195827 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=15mrJedtZrGEv3mqjZoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX3PEUgYa9gIrP
 rLEBoLN7QHFg42LwjpgTmMoi1zN5MjN2wJbEyHVXHyWm+EaHosINX0qn8kf8cTnhR4fGUIyVtlW
 JVG14Sd/4G/72RXS97IQQJR73/oC6G0SUM298oXLs7qrEtdXATzAZ+ETuXvNwqKMlM1kB9ZV7VY
 zsXjeQdzQUQmfGzIp1BoL4Dm1iGmVvLVsSY+Nl6nM99MYGOX1Z9T2yxzWSsq5gSsO3+meFeH2lU
 ZjuSP6W9M5Kr+xVqi+pVNX4NdCf7hxJRI8WO/y2lRhbZXWlBxx89DFizyWOw6lFeMTsqG0DYPU4
 0ky+Q7t83+QoT3wQLM4JqKrIwmEJYe2OxE2xFMIb5kzfgjg8qgabroutA+JSyJnB3+tLKoMxOd1
 x5PAIx71sEXgUVWR0uqYPgXtBdqFofHMxM+3Kz909UGcMzuguxHQ/04Uz3z4WEg0RlSKv/fY7j+
 VJAZdInDGjfx/oYcK5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX8NQiW46bcg0z
 RdY/gFdYgX7MQgXU16vpmiqcI95FrTzNdPnkCEqiKPcTMxeDJSsppt5sSYX+vU/NUY0u1bC9Ij0
 1hS7H5pK9bGjSoAPjcHhep56jbtaWao=
X-Proofpoint-ORIG-GUID: z23aD0E7NMCDiv_Wc2w2BnwG_VdI70Ch
X-Proofpoint-GUID: z23aD0E7NMCDiv_Wc2w2BnwG_VdI70Ch
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

On Tue, Dec 8, 2026 at 7:26=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Ulf,
>
> On Tue, Dec 8, 2026, at 18:51, Ulf Hansson wrote:
> > On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
> > <geert+renesas@glider.be> wrote:
> >> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> >> > The message that is printed when a supplier is waiting for a pending
> >> > consumer may in some cases be misleading. More precisely, when a sup=
plier
> >> > represents multiple providers that share the same OF node, one expec=
ts that
> >> > it's the provider's device name that is printed, rather than the sup=
plier's
> >>
> >> ... the actual provider's device name ...?
> >>
> >> > device name.
> >>
> >> ... than the first provider's device name?
> >
> > It doesn't necessarily need to be the "first provider" that becomes
> > the supplier, as that depends on how the framework decides to assign
> > the corresponding fwnode that is used for sync_state tracking.
>
> Before this patch, it always printed the first provider, didn't it?

Yes, from the genpd provider's point of view, that's correct.

Kind regards
Uffe
