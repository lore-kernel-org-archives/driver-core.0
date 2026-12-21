Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852212;
	b=NRb80hcoVKId/0Yb2bLXM/3MnXY/VCzaAZFIq/ZzxZFaxbGKHzEl2UTpMS2vjr35MYLB
	 HuI/ZZLZaarxVcI7mDoRAv25nA9ZzI5Rp1IZczbzVQMpmtjgedqdmmkEviQYhxCNA7xkJ
	 l2qIdrjiBL/AAbjwkG0GDhq5guqUsPqU+xcRz1B2CDqYW/gzNp2XBQ2njUzAU9cFExpqO
	 BD+1Jn1WpcrBi2DKmysBI+5IIyU4xBfapCIunfHoc/IeAbE+PZK2qX7c/PJo8+RMY28mF
	 Zr6OfIcmnVCqtc5SviY6/JoXjTiQtLxpvpWFm0ZL2qLqpHpkGaPOs0+pFuvx8FE+tMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852212;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
	b=pqb6oTEkJsXR1jj+5ip7bXJlXMwUtxXyQ8+dXBRZgfS/71lSNLdkfcumSnYkT0vBkrpr
	 xpaDcg3mRKT1SDt1QAu2vFTaKSewd2jKA344x8aPDAJBHfQOfo6bL/yb3bUWSDaOImr/1
	 9461fezYCy+3XJzw8xvwvSk9aqDt7ndsO7+MedlakQDySOnQ8jxi4ZRDRdaYaR6peksT3
	 BSedBd/JUWLWzFwq7hMv8pRrI/no8IZ8BOQFpkekg12PrPMWbytH+46tZ/u2RH4i2MBmW
	 YnVYoweEGufiLS0PdTabeSA5WlKHzo8AmTbn4LZFQBNcXcoOXXrU439mNGB2i/1HqVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HysbmJzv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55141606A31A
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 11:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55141606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HysbmJzv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797852211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
	b=HysbmJzvrOB4nKw+oxwv7IkbOlPPDJu2CvaWdmFDbs/K8ptgUjiV7p6LbLbMrlj3JyJskl
	1mJGXQRTeXtnh6s/vErwQ42pGB3tMiWs9MDFgJGE6xXz5WRATjb5xzO37NZgoskii5Cm4X
	Rn72ThMGhuAGiIMjJ8KdyBk+0fkm4tE=
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-391-Xo8xW4l1NV6AZ-0rDQpCiQ-1; Mon, 21 Dec 2026 11:23:29 +0000
X-MC-Unique: Xo8xW4l1NV6AZ-0rDQpCiQ-1
X-Mimecast-MFC-AGG-ID: Xo8xW4l1NV6AZ-0rDQpCiQ_1797852209
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1dabc0cceso1880710e0c.3
        for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 03:23:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852209; x=1798457009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
        b=gKOiclZca2EGjlSq81tN/pzSj96L9A4/IJm9CbCozkHkr06h21oXcV8FWPr2sAQzmS
         ZmkrHa9FTvvsSWrEYm0xW9fsDllWQXG+HEIqT87ldglY3gtTDXf5Ltuim22V+pDuiqK7
         5yEU4vGPsLzUMBNQNwzzoE3/6jhb4smITMZcSYuY21jLYb2wKRhG/+Dhe2Tb13swkyXB
         Y7/SGTUoDUo7Gmyj2PpqMBDP0fz8T/EUIF6oCtBFui9aB6JA8gZFO6nc3U8mr0eO8vyE
         mRBaoVwGrGovNZ0ivWFhFXjWOmtoMvU1SpjnO8edq7X0T5VVQjPhfI1PXSTdBjf2cCFv
         35rg==
X-Forwarded-Encrypted: i=1; AL+hErHFk88A15vX+D8DeqXk0fvRi5EIvL9DSvcqhtcqoaG0oMyPRGU673V6hjeEIXvWPrUY4mks4+BwiMeFWw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHdhQ5meVUTflhBzDE2r1NVW8cpw8VA05o/8JRT0Z5/7cyjoHW1
	m50ehsJk0L6d28v4lCUZTtA7B6DpBKR37d4kx99LBpLLSzR28L3czuZ5w7PA2/yUT8bfjgLTSd7
	P6nR9d+DPLaMtbSaaRIzdximk15Q6ltcGe/8fI/lnnVpj10vS37GQFaosgtig4hE2Cjjww3wwIw
	O57ZIWjLhjPkO7jJE+dlUPP4Je3Ce9lvmbgg78mWU=
X-Gm-Gg: AZFdTZdxPeuOrBnx/gjinlWB04rwZ0VzK/Jb2yVst9wjykMTMCbleiixuBu40mRSgdx
	TMbD2j7TlMUZbFtUpR1xIc0EiVOSrFVB7OfgjWdYGhAaeR4p84zsKYfUMCk/WZPcv8qQd9/FlZk
	9kC5YHsZ0CZHdXYt6ZggOaV4DXKQMbs1G8O9jzRueLTrG+j0KktsfYSTKwQJW/zUHws4A=
X-Received: by 2002:a05:6122:330e:b0:5f1:a6df:44a6 with SMTP id 71dfb90a1353d-5f1d896c7admr2124274e0c.17.1797852209042;
        Mon, 21 Dec 2026 03:23:29 -0800 (PST)
X-Received: by 2002:a05:6122:330e:b0:5f1:a6df:44a6 with SMTP id
 71dfb90a1353d-5f1d896c7admr2124258e0c.17.1797852208634; Mon, 21 Dec 2026
 03:23:28 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAE4VaGD_J1Dqkg-Z4B7mko1yB9GsPmSN+GemKxvOHPwmNBqfmA@mail.gmail.com> <def64c7d-2dfd-4d06-a952-e0537355b46b@linux.ibm.com>
In-Reply-To: <def64c7d-2dfd-4d06-a952-e0537355b46b@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 21 Dec 2026 12:23:16 +0100
X-Gm-Features: Aa3M54pGc-VP-iCsphSubGy7M3oDp0TEttSlFe7hcsthRGpwTeulmJpRxNNQepo
Message-ID: <CAE4VaGDCkEzvQP5FqUcRjDt+fbJtgVe6SKZD5OR83ZO4gEN3Kg@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, blum@kernel.org, mattst88@gmail.com, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1bzhOhnP1b3o3abYSgjsBlsLgqNrdJdzX5Jft3kR1Gg_1797852209
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shrikanth,

On Mon, Dec 21, 2026 at 5:58=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> It could skiboot missing the corresponding entry or it is absent HW wise.
>
> will look into it post the series.
A data point for when you get to it: on the IC922 the device tree has
no line or block size for L2 and L3. The cache nodes
(l2-cache@20000000, l3-cache@30000000) carry only cache-unified,
d/i-cache-size (512 KiB and 10 MiB) and d/i-cache-sets (8), while the
CPU node has d-cache-block-size =3D 128 for L1. So the associativity
cannot be derived for L2/L3: the old powerpc code did not create the
file in that case, the generic code shows 0.

Collected with skiboot v6.5.3-35-g1851b2a06-p6584b0f on two identical
IC922s: the device tree and the generic-cacheinfo sysfs on a RHEL 9
kernel (5.14.0-774) with your v4 series backported, the old sysfs on a
stock RHEL 9 kernel (5.14.0-780.el9).

Happy holidays!

Jirka
