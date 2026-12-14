Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276799;
	b=wp4RZViZvFstDU/Fb+VaTQSeCT1FOPnxl+q0kmLKMuF/y5mdWhIgDfamROAPsZVlHymx
	 ilATQ7yvGoy8DJRX2RMYed8g1F/R23ZqjchMsEEM7Da61BZR6DxafROs1uB0GBaHzbQTw
	 hjWqlFuYsHIKD8FU+lAkYLI0/aE+8ROx83FGe+WHWEu50lS2A0YZBl87dzUrVCbmwULdK
	 mw++TyyoXye+cr2PfQHaivQkbna2vMaCMSxScHQmUTVYu7mFs6rkTD8zVEAlBs7eZGhRa
	 0+AxXIv+QfV09fQQK+bhTXne00NzZFSgCIFvxENbvyHm/33QG/2+ekB/z0qFFGzlbtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
	b=R3RoJXrolt1F58EUjvOcs6oT4LF3GSCFnb5SX/E5SZRikeMM6lNoiC9WzY2KKFy912b7
	 bderu9U0HBSQrV85HcYKAEZJBOytm0izl47a0AYt7i68wb06lGR8uMIt1bFFEspl80TYs
	 FDwVmnMWk/HLNHkR4s/ueEE6ycolY5DXZy90O9oITw0vyRLV4wwmhd4ibkYLTOpzSrCsh
	 fwpZD3yaiCIYopEw2Z5CNzIqEw/AcMpf/gPTprHEvdXiYfnfwDYOBDMTsanYNOX+W0vDN
	 tFcEJgyd/zhHAoCl6y6HjA5dczLToifzppuo+fVsfjycuySeYwL8uhrxprX+2Yejdjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbCHI3nf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF5D606A31F
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 19:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbCHI3nf
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c344258d79so424113e87.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 11:33:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276797; cv=none;
        d=google.com; s=arc-20260327;
        b=dj87KiHEg3X3jWH07PtGLBhGjrO0g0lvmVIUKONJB33vYeqbLRxU03HagFataC01rH
         me3FDt1935WQY0gk8wZe7oKHKmwF3x2h8ervyBq29meBR87RTn3laYPP+EN75egjO9Bu
         0ylSU9tXIi/nWoPL5e1xY83z6AmjLZmXzYT6RGpcMnXHo658wGIT+DPIwD8ZLzbN9tXW
         if5RKzO6AH7TzgZ9OdPjVVVFIL2HB2tENIFK90k4Ij2mkcdp4gFfu3EhHcLU0/ge/X7n
         xf5IYAMhJthJ/Lfec57Rp8Y1tVsZ978oG+/HXKwqPQENXCgpu8dwXaA/2s0HZFKkzkkS
         bLkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        fh=OBTxXUfj6rhWMkJtHb35G96SMKBDea75fNQakjMUDsE=;
        b=qIPn5wR3TZ4yaLaZThPW7UBWHUuRgyuafijZtBdYCU/Naaxv/e2yLjM9wRr90bx/Ip
         Ns5NKwjryA3C0chemR3MBxkUx63AkfZRYuPUZ7GnDTES7STNEwsvjhcuZD/nRuPv9Y10
         XwVbgFRiVryBvY62rRCxfCU2IURigPIwtLZ36eLqCIEMksANwRNqyCXx9wJJx1rSivoQ
         vsFmTPqY2njF4IL1waKV+UTNqC7LicacN+O97A5asJ5kgWtoitMjI5ZlM15thUj3U3cU
         3lV4pmzMgL/I5SdlJOKuI1MFThtVNHbW+rtAIucSO8WH/5GDCrhk++fHr2/3TPHwTAF9
         dLXg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276797; x=1797881597; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        b=vbCHI3nfHnpNrZsVPBoC3VLCvWm3H/XEWpfqcP71IWz93Jy5qErUc/0+jLuTLiC4yw
         /qkeO/Xh6DGFZbASAYA2jmiZxFzi7ReM7IslsRNoeuNVlA13qtUKLcXDQ40r/uxTXlhr
         tYX+T8gtKhfkrbbOdU4IUXvcW9k8+Yliul3jJZcpysQGweIKHwZi68WIIAqKtazXCuoE
         bJtzFXcQUXC8NillptiKvYipty0jjiewFB6tbbV3bXze8y2kHq02OpIoPxyxuoGsIU9V
         KE5jEWv3Qqhh+/q29jGMxYMN+SubSvMgTT+76foRVmwi+vtCd3QQgKRaDYE6GT0W46CX
         JXLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276797; x=1797881597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        b=sQ46uhZa1gQiqHC5XmKiIXaTukIDZtk0W8geibhEn+hSW53olsJD8/R1eUKJ0WrmP7
         h8UHaL5XUXO5efOKfbLs8Pggx1BKxWmFUHNkzKrQT5DBtGcijP3VDVjkIZEMyvz3X1iK
         W11Vnk0COGWrTKxrjy3FvivOi9cQ8EIZcJA1na3kySwLnNZwaGNDZ05COvkLiR55vTta
         At53l1i779N7/uwAl18txkCpUq/LE9GPNM15gDysjqPa1/6q9kgtOr2hsTIUhdxf+dlP
         ygtRNeUOY0iw8lxxoL7mMBHyeyhy8BmBoi11ry1vtP2pdjIV5OlRmrtXQ5nCBS4FKURw
         XHVw==
X-Forwarded-Encrypted: i=1; AL+hErF4GYO6/C08dzbCS5wMPcLSCPEi3fx0ZELu4LfraOifQ55BJi+l4MF8hwgwtRas4ApJAvtT095mQx0GZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFw3GXq5thX3efRer4D9d1grwieWxffJwGmFzv4LOOL+iGO9i7d
	FNrIJYYXK9VwXu+KEo7NJTgBY855b4xpBWAo+RIuLsfb3UESSqQmd4uus8pX2u6G69xLBNOQDzl
	Qsugdkw8sHI1V2kJqX6Q1IH0HkYNL13U=
X-Gm-Gg: AZFdTZdBMK+M6Cti9EDAl/l8XJHPTn566bcj1Sf1KYC/nkF6ZasgzvxQT20yLAtMVD5
	gEHk/QppXVPt9Xsp6X2BwEf9JJXynnzQSluKU6s8Nzn18kKU9Jwy4cKpfUpmBWfKnJFADcSRiCW
	mEV/Lks16wifey8oL3a6Xj20qrvFgpeunfCcf5HhJVADeTtcfbiWomRMCRku0ws9b2EY37NGfVZ
	2mlXrCkyRHzSF8Pey6GU713rv9ixPTeB/VzC1xRI27kXmEh1VKnfYTjjBEybsx9jX0L93eRqanZ
	anMoAXxLoQmRuQu5NV0W7ZHD6tA0LfxnkxPdlQF8WHc6ubqizNxVHfqCYOdvfcaj0hHJJzP0htR
	LOD1IP5BO0rZgW5N3ZZecFMd4CvMJvoxRgoSATFtQZWQ+X/frQZYZkmXx0gi/PsZqGz2zCZpyCl
	ns0bVlEjLidMdobsAwGqdEvtGmHk17LF4kHKZPw1gGbGSCBl4QUIQ/3f3xSdgyn2TRaKSf
X-Received: by 2002:a05:6512:ac1:b0:5c3:a4f0:a70f with SMTP id
 2adb3069b0e04-5c53e8bee14mr6623e87.8.1797276796705; Mon, 14 Dec 2026 11:33:16
 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-9-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-9-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:33:04 -0500
X-Gm-Features: Aa3M54oLIwqXpxFXLXud_jHduqYUPtvXPEP3MtsecIvneUd-HHQYn1QE-WCYtKg
Message-ID: <CAEdQ38E0=UcSrYWYeAOGqNZzFnMmNCp85zvc3sowpeBxZVs1_g@mail.gmail.com>
Subject: Re: [PATCH v4 8/9] powerpc/cacheinfo: Move to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:45=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> @@ -6,10 +6,11 @@
>   * Copyright (C) 2010 IBM Corporation
>   */
>
> -
>  #define pr_fmt(fmt) "mobility: " fmt
>
> +#include <linux/cacheinfo.h>
>  #include <linux/cpu.h>
> +#include <linux/cpuhplock.h>

<linux/cpu.h> already includes <linux/cpuhplock.h>. The removed blank
line above pr_fmt is unrelated to this patch.

> @@ -367,20 +367,20 @@ void post_mobility_fixup(void)
>        * We don't want CPUs to go online/offline while the device
>        * tree is being updated.
>        */
> -     cpus_read_lock();
>
> +     cpus_read_lock();
>       /*
>        * It's common for the destination firmware to replace cache

This separates the comment from the cpus_read_lock() call it
describes. I think the original layout should stay.
