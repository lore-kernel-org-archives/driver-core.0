Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751807;
	b=t0kpNptfrDy4H/ww5aSm1FjFVzAUwf6CJ/uMgZOXreX3njqqSsllhYOgNBvskBTzReeH
	 BJogVPtNCS6X1AwfrEiS3E398sSJxufzaZCtRydtXut9ZGW4qZjovnwsYMQjksI/A18ud
	 OY9G0ZVLKjo33osBMfFLqg5GfgSi+p3zZx/82rLJP67/VSlcloVMy4N0PTmGse/aQGRn2
	 3c2mfEdoviak06T7EwNePY84aiTxD7i7mjck2cRnvnWbvh9Yh7+Um9M5DiZ4mpLkJM0h9
	 5qisN9pJABx7pbdtg+SMeLdYjBOJF4ZHaxFtBlVhiuRzgK7LC3XBT7kuWcbvZ1eNAPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
	b=ZH/M01mbtW2RxsHtaulypuLkodTfWRvwW2dz4NbPkvqQBVVz4AeC6SpUXA1mhfL+QUJl
	 wEhr7k699FddqKzkn+omJdRoRKkwykHvGm8JBHVNIpWz+82LCCh+Z6v3l8RuuJfWuSPuA
	 OAf6Lqf0bh+ku8OBNfRsh2/lUkut9r1qkfJu+P4OUw+qQalVdTGXUsVYpbpep2AjI8xLG
	 oINRRgxAX7qI64LJp8/QJBDLf46ZebaLacjEBjW4/7Hce7E7SG0ElTukgZsXMwP/+eK8e
	 wnODWzr3i4TfmjvvrXYjlWeKb9GjneNP1uxTFYMIq/R+NYxMQV9NZmswbJqiH5WZUaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VqbT/UA6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E7C606A330
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 17:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E7C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VqbT/UA6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLhYi2996781
	for <driver-core@lists.linux.dev>; Tue, 8 Dec 2026 17:43:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=; b=JIwJJOTqh8F6Zz/V
	kGpiGoW28vyIoYRKEZmd7iAvXOo5esVvWn3nRb12xNTMyqBX30QVmzeqI4skpGoJ
	JmT4SmF9/bg7TS+UghzJtwXd3C5OR1g8EWim0mA0k5tgN5pxq7+3D20tUSdaw3lL
	21vQUFCbswXm6JFLE3xedXibTL6PrqqDBELwEPQ8bi+9qum9T37BG/MLZCbM5NND
	IB3DcBqkrZqhWegrYiHRnxZL3b9Oz1F28uROX0uP/6+J6g5BrfW03q5LZwbdsfAf
	ti2B3XV4PVf8aUsri4CYCzvGZjnnvOz1T4f5Frf8nITtVwq9hQAD/S/8TkAfwSeW
	Md+0tQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3et7uh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 17:43:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so81306a91.2
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 09:43:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751804; cv=none;
        d=google.com; s=arc-20260327;
        b=mFTsokppBsDeHvws+s3sBTdpeqY/ZxEH51JRwCI0Fau15IITwo4V2bTjl3IEmuq63v
         WsT8YUWxEcrtnuGqjxUNHfzEcaeuNhJ1Mt59NP6W0V2lnIURgcJysNgiPn475EGsR9L4
         2VlL103HlzpKB5f4h6bbm9kbo99cim5KPlQ1CjL71St5YVc6mWiETuFe2h3/SvawrkOl
         Ft+slYCoHyqFIogWwGvLgLkchSsdIsrDi5qVWjoezYr8jaeUENpsS4VnA20vT8ur1y3h
         hUzUV1ihy0aQgGyOpiCoGElAyPCW9pMg5zV7zirDpytu0uEqMGzbsD3aMscb6SRyR7Ge
         5gOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        fh=n3QIisxzgr31lYzv7L7bTNVD1kQyTdyJ20z5GwcWKKI=;
        b=UVXUxL0ViZDbcjLpDTcWolhNid11kL/f6aye8GpSYNrXNCgVkqa+3XaOSgncaL/8kG
         KhgajGI67dYXgyX1j6iksfoUFFBmUDPZJk/E3XUaNO97qVgRcNTPlRbCezNcLXetEIe/
         In/7jctNmbOzvPqtCYaxOvxbcTa5TANoklDkFYyVE2vtHOSvex24QkCY4HzPKwnhGaMV
         0sJguxhiLPaopc8CsnIeZfPrwhjVlkPsJTOJQIUyohnL8v/haIvOCg5bfJFikagb2hwO
         FsVZyE5VOJgRyo3+yWWM990zqGmXrYo9eL4Mf7JpEDGtexkJoKMgJSqWnydnn8M3EY67
         TILg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796751804; x=1797356604; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=VqbT/UA6TwYjoIyDvff+yuR4254+sTLPT5jtrM7m4iar3lTs/lpCc+waqsdZ+cFZm6
         lsohc5L1PhLZ65Hvu9Y8/jO7WvfLxm3rqPhpyEG62LuEPWEvAGU6dNQ0x1osEx0d5hpy
         QVnUHMYP+LDq1chI1leLA57h8dgqPV8n152xgXZzwQyvXzASnt9zdn35uSnn+sLbCeW+
         8fWsqRnEnn5+IuPWZbwoqBq6bp9tB3nXNML9w2tZo4F9zMqBDjFU0CVUJ1LdnvfwpVrA
         u1bG3FCWuRXLdozGWgAbH97GNBFBvXnIJe9bYgm2j13wlMHWefwH+GuRamIsyLOOSAxM
         42NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751804; x=1797356604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=gqJfbEcBzGhXuvE5R2xCKzzdyfhb8zeWEJlo9F3dp4rbAI2/Orc2WSWw4vQrg2kfZy
         KObtA8su/CYJRgTL+o7HBdeCrE2E+1BXAlpPdZPfe99FdRCiREXV6RlaympqAFOI8gU5
         6tHGYljvpfjsN2AexFKlt4Slvs8xYKnhK79gHhvih+JSnPgagjVOa6Mp5hlI5ygBwx/0
         a1YiEiYtoggSDf/vwAssjjf/xm9dlM3tur4nvmzOzIpWITt4HoCtv/uWA6hVB2SzfihA
         MdkYImZQHSoa4wPm5DcMYjX7lmV/PGrPCkpC5HZSMJxSgmi72XEwJcJDITJ1ksvBpiTI
         EBgA==
X-Forwarded-Encrypted: i=1; AL+hErG8vKTjoBZEZAQ8Rhfkw+ElaQ5y79B1g7vRL+reQTVYqQLPdW8LZD/MvBCBLaxZoTZ/sWZgQsuEKc2HRg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHzllkSzHm8K1DSZEUAJyxQzdehOJ1shFdLZv2Np45XWddn8aWq
	gwUnMFoiw0+BSSZy7Mg4eSAexiLRDZgsoHX5RZWtGF+7MneEg13bhPcUkKJI/HzxTXgX0DnQwH+
	jbuAa0gZZRjMaIvXl6WOlixjzqTAtHoda5MonE0ChkJojBtlvQr7AG7aoLnZkBeW9x1MzsDae/7
	Vdb9HsqBgDTF7dYcdiXDzfGZcXfkpo7CH7sGJYJyfE
X-Gm-Gg: AZFdTZd8uE7Q0ZAZsC8+pepPsA5PyHvYYPj3HgiZwzHhdnwGUSbRohs4RonCn1LLBqH
	cYNaHZ0/auR8AD7pnRLD1vxlJV3BQ8LW2SpVrh6GCZXn9dYyrCcjKnJ3uviY1dzpC+yl/gq5N+8
	ExFcEH20RuKMsULRUqzqQjssZHydeOwF+0dpIN739mh9zySRlsJD4zeEd8uQ==
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b86f527300mr299726a91.65.1796751804103;
        Tue, 08 Dec 2026 09:43:24 -0800 (PST)
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id
 98e67ed59e1d1-3b86f527300mr299695a91.65.1796751803529; Tue, 08 Dec 2026
 09:43:23 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com> <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
In-Reply-To: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:43:12 +0100
X-Gm-Features: Aa3M54oJ0wMzpA-B0hYC5WgDTxtnTmaHx_-ZNgCr4r6u-TLGS7a7W5dW15LN4eE
Message-ID: <CAPx+jO_ktCEunQsBNjMxEm17Up+upt983Fi-rgn+xQDL4afkag@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: Fix potential use-after-free for devs in
 deferred_sync list
To: Saravana Kannan <saravanak@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: qtJH3y5t85AiEza05M9YywUeeC2Veurn
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b1841bd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=fU2uJDA1RCCsL1ONBLcA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX8RtqivrtJsGu
 jz3Dc0p3J/bXGEDKCJ8hfWy9ckhO/NWG6Dx9fOwUZtcfzDJK0KJxiGP8FtQDtHYZdCmbly+ImBL
 vnOfh8kcY+5Mz2qBEo5u7Nmv1PADVSY=
X-Proofpoint-ORIG-GUID: qtJH3y5t85AiEza05M9YywUeeC2Veurn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX41cbM+R6iYCg
 WtGlCwZ9novIwCWU3/TR6RsnREnCxKwl5orBy5Wnsz99hk5vlmE/3HgKrOaEqmHgbQIUhQuCydq
 HXz0jQGv0V0aAKpxARNabWhtV8B9VnMyyyZxE3HbhBMx7qqgWRMGF2uykoJIi4Sz97dcIE/IJDw
 Iee8AO2j9SfUzpAoBVFNF82O2BBtN1mxX9sSBudrQR4JeGA9M8P6kgpHQkZqAbjEgqUoXNotg0B
 w1tGpvtEhg4QkqjZ6xn3NLICFsL/2s4PD+NDLnpoO6SLg6z4JwU/wgkvS6Zt3NKW94RMYWOJSDk
 yTsSn1uQndM4daM6MHz2QEzYHhhLMI36RCbkvG15d3TLOENsi1rII7MfEwgH7I8eCFNtujrg4Zx
 sfSRfZpryGSO7pHLJKe6rdpS1+ChrWCpekzlkAExRBaTapQtNWThe8VVISRLl8bs2d2JC/M9Yps
 dhvN/3Qvs8mMUiWiYeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080063

On Fri, Dec 4, 2026 at 8:46=E2=80=AFAM Saravana Kannan <saravanak@kernel.or=
g> wrote:
>
> On Thu, Dec 3, 2026 at 8:51=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualc=
omm.com> wrote:
> >
> > In case sync_state has been temporarily paused, a supplier device may b=
e put
> > on the deferred_sync list to be handled when sync_state is resumed. The
> > device could be removed before that happens, which would lead to a
> > use-after-free.
> >
> > Fix this by holding a reference to the device while it's on deferred_sy=
nc
> > list. Let's drop the reference when it's removed from the list in
> > device_links_supplier_sync_state_resume() or from
> > device_links_driver_cleanup().
> >
> > Now as dev->links.defer_sync is shared between deferred_sync and the
> > transient lists used to call sync_state, the two cases can't easily be
> > distinguished when deciding who owns the reference for the device. Let'=
s
> > therefore add a separate list node, links.sync_list, for the transient
> > lists, so each node and its reference have a single owner.
> >
> > Note that, the put_device() calls are done outside device_links_lock to
> > prevent a potential deadlock, in case it triggers the release path to r=
un
> > for the device.
> >
> > Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >         - Move the calls to put_device() outside of device_links_lock. =
Sashiko.
>
> Can't we just delete the device from the deferred_sync list in
> device_del()? Wouldn't that be a much simpler change?
>
> -Saravana

Thanks for the suggestion, let me have another closer look in this
regard to see if I can simplify things.

I think there are some related problems with the transient sync_list
as well, but in those cases I am more concerned about leaking device
references instead of use-after-free.

Kind regards
Uffe

>
> >
> > ---
> >  drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
> >  include/linux/device.h |  2 ++
> >  2 files changed, 31 insertions(+), 15 deletions(-)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index 44f79f427b6b..1c394714d6b1 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(str=
uct device *dev,
> >          */
> >         dev_set_state_synced(dev);
> >
> > -       if (WARN_ON(!list_empty(&dev->links.defer_sync)))
> > +       if (WARN_ON(!list_empty(&dev->links.sync_list)))
> >                 return;
> >
> >         get_device(dev);
> > -       list_add_tail(&dev->links.defer_sync, list);
> > +       list_add_tail(&dev->links.sync_list, list);
> >  }
> >
> >  /**
> > @@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct l=
ist_head *list,
> >  {
> >         struct device *dev, *tmp;
> >
> > -       list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
> > -               list_del_init(&dev->links.defer_sync);
> > +       list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
> > +               list_del_init(&dev->links.sync_list);
> >
> >                 if (dev !=3D dont_lock_dev)
> >                         device_lock(dev);
> > @@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
> >
> >  void device_links_supplier_sync_state_resume(void)
> >  {
> > -       struct device *dev, *tmp;
> > +       struct device *dev;
> >         LIST_HEAD(sync_list);
> >
> >         device_links_write_lock();
> > @@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(vo=
id)
> >                 goto out;
> >         }
> >         defer_sync_state_count--;
> > -       if (defer_sync_state_count)
> > -               goto out;
> >
> > -       list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_=
sync) {
> > -               /*
> > -                * Delete from deferred_sync list before queuing it to
> > -                * sync_list because defer_sync is used for both lists.
> > -                */
> > +        /* Stop if sync_state got paused while unlocked. */
> > +       while (!defer_sync_state_count) {
> > +               dev =3D list_first_entry_or_null(&deferred_sync, struct=
 device,
> > +                                              links.defer_sync);
> > +               if (!dev)
> > +                       break;
> > +
> >                 list_del_init(&dev->links.defer_sync);
> >                 __device_links_queue_sync_state(dev, &sync_list);
> > +
> > +               device_links_write_unlock();
> > +               put_device(dev);
> > +               device_links_write_lock();
> >         }
> >  out:
> >         device_links_write_unlock();
> > @@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
> >
> >  static void __device_links_supplier_defer_sync(struct device *sup)
> >  {
> > -       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p))
> > +       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p)) {
> > +               get_device(sup);
> >                 list_add_tail(&sup->links.defer_sync, &deferred_sync);
> > +       }
> >  }
> >
> >  static void device_link_drop_managed(struct device_link *link)
> > @@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
> >  void device_links_driver_cleanup(struct device *dev)
> >  {
> >         struct device_link *link, *ln;
> > +       bool put =3D false;
> >
> >         device_links_write_lock();
> >
> > @@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device =
*dev)
> >                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
> >         }
> >
> > -       list_del_init(&dev->links.defer_sync);
> > +       if (!list_empty(&dev->links.defer_sync)) {
> > +               list_del_init(&dev->links.defer_sync);
> > +               put =3D true;
> > +       }
> >         __device_links_no_driver(dev);
> >
> >         device_links_write_unlock();
> > +
> > +       if (put)
> > +               put_device(dev);
> >  }
> >
> >  /**
> > @@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct devic=
e *dev, void *data)
> >         dev_warn(sup, "Timed out. Forcing sync_state()\n");
> >         dev_set_state_synced(sup);
> >         get_device(sup);
> > -       list_add_tail(&sup->links.defer_sync, data);
> > +       list_add_tail(&sup->links.sync_list, data);
> >
> >         return 0;
> >  }
> > @@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
> >         INIT_LIST_HEAD(&dev->links.consumers);
> >         INIT_LIST_HEAD(&dev->links.suppliers);
> >         INIT_LIST_HEAD(&dev->links.defer_sync);
> > +       INIT_LIST_HEAD(&dev->links.sync_list);
> >         dev->links.status =3D DL_DEV_NO_DRIVER;
> >         dev_assign_dma_coherent(dev, dma_default_coherent);
> >         swiotlb_dev_init(dev);
> > diff --git a/include/linux/device.h b/include/linux/device.h
> > index 6b082c638d45..ba6879502b60 100644
> > --- a/include/linux/device.h
> > +++ b/include/linux/device.h
> > @@ -485,12 +485,14 @@ enum device_removable {
> >   * @suppliers: List of links to supplier devices.
> >   * @consumers: List of links to consumer devices.
> >   * @defer_sync: Hook to global list of devices that have deferred sync=
_state.
> > + * @sync_list: Hook to a transient list of devices queued for sync_sta=
te.
> >   * @status: Driver status information.
> >   */
> >  struct dev_links_info {
> >         struct list_head suppliers;
> >         struct list_head consumers;
> >         struct list_head defer_sync;
> > +       struct list_head sync_list;
> >         enum dl_dev_state status;
> >  };
> >
> > --
> > 2.43.0
> >
