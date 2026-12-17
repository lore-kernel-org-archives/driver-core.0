Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505450;
	b=AJN0SBx5g6W7efCOza+85Jy0R6z17KH1xFu+Jauw4f8vDv784M+oGOeFa3NnD6yqnT41
	 HVkhJYLoVp6ffbM4lPkbh2GPLcK3h+3+tWo0Del9m0AH2Gcxt7EY6ckM/a7MLS386tuKE
	 WCgP8CgFNYGfNuj3S+U/1LbEe9HvFSrd8HZZSS3g8s//Z/CWPJ439MRbI8VBjkTfE5Eyk
	 1R0/xbIA6R7wQ4xSZyt8zt4cBunitoch7QD8gpXsHWqykjmU7WTLwM1+4N0GpRqGWM6FU
	 sJ5Jt7T7LGEUwA4dqZeLZ0xxKfzSooUlV71FjHYRyZ9AiPbdyCQU70jscWcDQwOdLsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
	b=tuTnDVVwiU/sZzx7ptbV0o7HQAg+tXoaB89sgNq7nQHmVXP1Q/HWxBNWoJgbtOvbd9bX
	 E8GFegYcyV7yKQ3KDRPLJu6XqI/ysylOPB4tfW4cGoXUPWts48EAyOgd31Hnvul4iWRSs
	 8gGAzhaqtdZ+4LYADULaKrbM++rf6q8Al4sVebJ9uR5yhGWz8JkacONLPSQbGfmLizhJu
	 +TvkpxzBuVbvfpOf+XKchmdJIuZ6KyxRPV2cM57eF4+1DwkQuTGb0mp82hyqaB4R4XsmK
	 pq2ZLoxzJl2TNHEk11oxEtkgTw0SBR8C5wy5gYOGRBKkSJPNtnQc8XEMlUeem5PuhSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFTAaygD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Asv4amgH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A32606A33C
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 11:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A32606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFTAaygD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Asv4amgH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoM0c310532
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 11:04:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=; b=aFTAaygD+wk/uJF/
	Y9WC+51lLysLEUGXHGNZyANqTf04lkmkoDucNmp1jrHZFylSo4Q+2Geb1GT4PsCy
	TA6msA210zhkCCpCymAZOdDqANzYDesUU9LYSDsyfjusCRiwzfmrLv/2KyPXrYWO
	yUPdJRLHe1SibfSGxD68SNYwL4sKitrTYw+Kv9JtlUr6iG43AqNCnyGO9dWZrGvK
	mg6zM69ySTrrq5Eoh+ppIzCOgmkE2dX/tQSo28/cda1m4XfX6todWS9oaDP3xff1
	Utl/sF4+8743ywojp+03hmz0hpD5r9VXAw/3gSpqhzl+gTW6FEDIqVG7XQB7HRUv
	Skdc3Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr518-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 11:04:09 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so491872a12.1
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 03:04:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505449; cv=none;
        d=google.com; s=arc-20260327;
        b=CaeiIBsmfbjf929BFj4m7ItSXweWRm8Rk4Og9LFzPqphxu5fFBo8a99N/EhqoixgrF
         Kk00ENkBSAwC8vOiDKJ3m63MG/vBDxrFGjeUX3/H82BJthzRLPKJXT9y5Qo/P6Ui5QOu
         bmeoJlg/3wWLxyzUGmG8T5FZyPd8u+iWevPmzRHwcqITz4WdlgeZ60vDNpB4g481hj2/
         Ta213HyWZ7svpjgvoig2dCRarx+ZgtpGPWSCOCikYRU3GvkJ/xc7925RWbyBcppRqYpR
         pfKq7g9/jVIdiH+SZ4liVHvcGIwEO51KquS3nJCDrLYVUudigJz1wjbjiWksO/FzyrLy
         lFLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        fh=O6qm+A/hNtdwGH47gwSnCvT9nnc6LrxPHlx+8PtzqLQ=;
        b=BzTj4eJTTECtL70Vm3D77nX6xoFmg5CbH308yYd70sxOX+ZgsX1wg+NRz/LJvFPKVc
         tp5HlELeeD6HnKx836ZclZA+8jRhU891qi9YIpEeZQuN+uk/6LbcpkEMw7hKb5CnnMm+
         MN8oMnHgXltwVzSJsZKx/oYatBXuh/VX6wHsPfR+dFunfIloTo6HKX4wJD+/3iK1KNnk
         Ko89QYLCV7svR7ZrtMy/Juc6O5waWySCqr4oUr6ek2ghg72UoRU0MPrc2I1Sts9hwkUb
         dZ3TRMzxToLstPnS6WqODW45bbGkVvGIOYsxVMYHmjR4sr537qzhvXx99CpYin8vRzb5
         JM9A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505449; x=1798110249; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        b=Asv4amgHoGK/KYPi2F9Qf9BQeg/GMDSvIrY+4k1vxsgqiX06yhnQwhJrpqVO5Jg7Bo
         4sT28S4fNdr7IIR1xWNdGo9wFJ6Az6VI3LqUr2xTH0O7RKM45UylrqVveXSTSJG/bqW4
         MpUFz6d6KyjgippqPo3AhkaPt/9QYrcleHvSg1ENWTch3N60P0DVaT7Hc6oYUPexpehg
         Qft7t3ghCt/T+mUGktKzezY43ezZEqOJU6p4csE17qKbrgQDkG0wYMm8IeB1df286Yfw
         eN+bTb+G5iu0/ppYsOzpARfYKsJ+fxZbGFkb8j1Cb8QlN+7+8VzI+cJWbp4ijun+nEjr
         0DrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505449; x=1798110249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdtgN/8B5JQw2sfsebtJGKC7UwnZ8lc6E1I7E9sNA+0=;
        b=iGseodRQX0+yJQAWSdvQWW2A7TzSxQs8vovQucwfd+ZBGrEWA4H41PaYYa2zxabdkv
         umvS8UBuJQ9tgBvjshPR1Oz+3YjVufsgVxOX4KNCxiJbpmD6hL2IzfjpKUTPlaBEp+vq
         MWWx2oAgT08lwcQWsRt9Rk6BIUh60gLtWTcdyQAlJ9XiIcnvgZZ7oDCRBnxFQtiU/aNF
         5MR99u880TakXhWXTSHxUbbDd8nlXC4BvMFIRkE/nsDPL+ISMD6jSOFsnTJuNTtQ60cl
         7lF4hc3WYko5dPzJ5wJXmvfoM+1izPHexrjjfJkoUgil4+F7IWjv+kSwuHhmDhIUCoVV
         H9MQ==
X-Forwarded-Encrypted: i=1; AL+hErHK27pQ+nx4zUq/8NrSttM/oKA9K7ZJNdpgbht3RGK1dntLOOoLZLMLJFr1TctleRiqWhF8TdYl/yrVig==@lists.linux.dev
X-Gm-Message-State: AB4q+uFVq8woEnhz9S68xU40Mk0IBmPfypQf1tFLTY2ATuoSqyzcy0dV
	h04Dp7XkNLkJzwJh6p+Y1CVQ+1+5U+EqdJWHNOmC7n6CLY/3Aw0fDDEl9CJuFfUeSsy+YuJPCye
	FjDsxkNmshC2XTxXvCFyUQzrIxA1TwaiB6+sjQMmapY9OePBfJzljqLS1TNxfpfPyGqcxHszYG6
	JVNu3SbQhMuU7oEPNWclYLL+O9EWgG1+VVnHGrixHY
X-Gm-Gg: AZFdTZcKO0PKZf8IRih7/ocIg1oNSf9JkM9lMK/HmTYdUJHPfl++bEVxDEeBu3wC0zo
	GdVv+4WR66r9IM5/trBYb8JH2nts70p6qTLnxnPOdMP2rAM2zAafAQzLJAPCAEAKoS9lVyEMkix
	Pr4JnbgPHwrM1v/07x5KvXwb1/0bm/ViezRDJiBi4GD2lxcGmpro1LI6+h07NCRsJ1LQiH
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id adf61e73a8af0-429e58fd8fbmr1718774637.4.1797505448887;
        Thu, 17 Dec 2026 03:04:08 -0800 (PST)
X-Received: by 2002:a05:6a21:8a93:b0:428:72fd:63e6 with SMTP id
 adf61e73a8af0-429e58fd8fbmr1718754637.4.1797505448415; Thu, 17 Dec 2026
 03:04:08 -0800 (PST)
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
 <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com> <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
In-Reply-To: <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:03:56 +0100
X-Gm-Features: Aa3M54onpF-dFiyDy-AIWORoT_Ti4qQg5Ne7pXWyie1oi3OlACyfcwXZoXgaKxA
Message-ID: <CAPx+jO80mWVdA_i65sb15DhrLh=2TLq7KcNEqsbbeOc2=euaKA@mail.gmail.com>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
To: Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, Geert Uytterhoeven <geert@kernel.org>,
        Brian Masney <bmasney@redhat.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXx8rSfTRnLSok
 GY096l2AYKeqLneEeWy9LmUFVR+gp+3iRuFm05g5SnCsnKtft9/l4reWc36ENWajGeQmTgojdXO
 5s2gyQagy4Y0/c5yFB5ADMPx5dsBVnY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX00cwi2NthgwE
 E5vUpIBNZBwbGCuT7y8gU9expWQAQWDQFFrwoofGxlsdMvDzcf7jiBbooU2BJC4opy5RiZVi1h4
 /FowcEBCX2RnWepgwWi64F9KsCHpd69MOdl2gQXkIENhZY5Go8qvSzVWSse1BUOaNzFShW460Pq
 OyPfYDRVZfqedQRseFkirCTBLhvWAF4QD/Uwfji0qZFgusnKkweWnQKpoTZEBIJxoutuonYb4Ah
 E7yFIvDGYYtBIWst1MGQc7NpwonrsRidp++mtj6npDptScQLqoAe3wNfrEjlxgrzaJtiTuHQbJw
 E26bj/K/3EpC0Dqu28LA/mvInoFkGY6zL9Jr7TpLptoiESRF894G2AeK2YyWLHBJiDuJ4G3aK32
 TXOKZOxiB69EgRDkqLLo1k8bT21Njvn/l8ENuopp5Y5iwWSCAkg3cKN11ve0h36x8eqhSujlKY0
 HYeSJjVEInXwE9M8mKg==
X-Proofpoint-GUID: CWbrG-px_Llxl4LRAdMB6l3yhV7X8_op
X-Proofpoint-ORIG-GUID: CWbrG-px_Llxl4LRAdMB6l3yhV7X8_op
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23c1a9 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=MBQc39Y7Z1S76KaSq8cA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On Wed, Dec 16, 2026 at 11:42=E2=80=AFPM Danilo Krummrich <dakr@kernel.org>=
 wrote:
>
> On Wed Dec 16, 2026 at 4:31 PM CET, Ulf Hansson wrote:
> > On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qua=
lcomm.com> wrote:
> >> Ulf Hansson (2):
> >>   driver core: Fix race between sync_list flush and driver cleanup
>
> I think this patch intermediately introduces a potential UAF in
> device_links_driver_cleanup() because it introduces a path that can reach=
 the
> dangling entry fixed by the subsequent patch below, which seems a bit
> unfortunate.
>
> >>   driver core: Fix use-after-free for devs in the deferred_sync list
>
> That said, it appears to me that simply flipping the order of the two pat=
ches
> does the trick.
>
> In fact, this seems even cleaner since we now introduce the helper straig=
ht away
> and simply reuse it in the subsequent patch.
>
> > Danilo, would it be possible to pick this for v7.5? There is no need
> > to queue this for fixes for v7.4 in my opinion.
>
> I applied it with the order flipped, please let me know if there are any
> concerns with this.

Makes sense to me, thanks for helping out!

Kind regards
Uffe
