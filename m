Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797960195;
	b=keJeOApbpJqBX/Y3iQAqCZcIjwiAmoFZgBwnA3lDE9WYcJ8LZRT1Gbu2qlDtgSm141eD
	 SaCU+xMTgSdZ0a/T5kDg1LZ8gtWVHpIwWVmm7ytWhesNKlu+7tTO6tBfUsMabAPENuNVf
	 LXMSkAyK4ey4DhXyKeOYJor3cPQ3BP1hdaa4wHMrMHg3uhIN/Gpn3uAYY4wsP4k3D/Ylz
	 xZ4PjbF3Kr5ae6kl0KIPu9R3yjrsMIWZqCcfuA2BogrMmXrrGiEmyzx1umHY0HoVHyzJu
	 Sb7pYt1lDBbKlONLdSYBeczDuOCvw3V9JCi4NPGXryQ8odzo/1LnH5ibvz7fLTsEfmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960195;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Subject:To:Cc:References:From:Organization:Message-ID:Date:
	 X-Mailer:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tm7EOpjFeo3g1s8MYWeInxLDoATWgyIU3TdQ9PXvgHA=;
	b=Ms+74vKfEkIr5Xbov2bTxOfpMDXyFZ+U6KFBCXxXs/xTIZDCTsOqUpTGlogid73TuJw/
	 sbMMXM33p4iKGUs5PdnSdylQv1k72A5WaWNc/FaSoSnuermafQlDw+9ptRiGig3gNs4P6
	 Qt5Z1zUSar22izPAgHuBNJBbiYtNW8C0pVUIJgda2r25S4cgfmEs84IeblXcj9jMv//eN
	 esZRx1Y+zXEiiwMxiWcnSo2WQFUTuAkOWqeJ6ypChok3E29PSezyeOXj5oh1ravJLwK5q
	 C42n0kS9rdvtOoJ3YFis/Fl5wbKMZRfXRv1PKolm0DGhNmM7OpmtZ0UY9wgOR30JvNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenosoft.de;
	spf=none smtp.mailfrom=xenosoft.de;
	dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XNz7CS9j;
	dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lC93uUya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.84
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD42606A336
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 17:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD42606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xenosoft.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=xenosoft.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=xenosoft.de header.i=@xenosoft.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XNz7CS9j;
	dkim=pass header.d=xenosoft.de header.i=@xenosoft.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=lC93uUya
ARC-Seal: i=1; a=rsa-sha256; t=1797960125; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=JcypIgusQdqbKO8uO57vSiXnjs8Zuaaw3haITa2uSxFTQWx9uv/dNq5RCE2jQVU2DO
    2SyBiOvkvUFDOI/4WunZGuqTNuB3o6xOF+xkUY4gSTfu8l0W1XM7+jF2LR0qjXFn9tGE
    w6MAHqxbVuB56yOxW8E2a3/+m5bfTXyMTlXqwesXHkVSxGuQ41GksBR9x1GFuXAuFqi6
    ScuoOoLbPlPulDjZ2fKfJepO5uKB5okx4vXdViyfy+jl2pWvHNPv05Tw3TVdBXR+gRto
    rhvW59aQkP7hL3Pd+Ofzj1FkgiD/u0JVFDaLuvUtJ6rd4AMKifSPLAfQDNea4nFKZlnQ
    6YRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797960125;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=tm7EOpjFeo3g1s8MYWeInxLDoATWgyIU3TdQ9PXvgHA=;
    b=YBvS5XtLfyn5qqm9HYfOB9WvvOLr1/cZf6qVO5hjA8OzbZoO5z2f8XJ7CiVZH4BtJx
    7wx6J9XVzPK43Y6CQrbdw4sPFPWPelaot4Wkn6U4uhEtwwzHHCDQpLi/XImbkNz98eGL
    +Tx5UHPdwHSqtSv2pbApj8sL3vDeIlIKiSVWm9qzux0RpFrG9jLH/qC4ovmNW4PxlC0R
    uaHLwR9qib9nrwJrfjMr8vEF4UIaGsUUKVf84jR+GvhgjzITbq7yIVkQhxxf4V+YH4XU
    7Tax+LW050M+U6SsvAwKi0XpbiCI6SKxxSdB1gHecQTA2n0bnBydUIp33IqQAY5F9NHh
    miLQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797960125;
    s=strato-dkim-0002; d=xenosoft.de;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=tm7EOpjFeo3g1s8MYWeInxLDoATWgyIU3TdQ9PXvgHA=;
    b=XNz7CS9jymaYRWKBpotDZgKP5UE0q1/CE6ZIsdf0Q9L5/PXBuMrVqBEtC3qnKwYgOR
    XynpGch63EfzAn9/KAKH2OwsXg9S+9Ypz89qKT+NIR5lPh77lA3Xas8v0HgNHIfDhb9c
    BcsF75LuKH70IAdxCTt9Ft0HjYGSgWHhuvYuEO18ZSdwdDvqkz4IAMhsQp4tNSb9C8X2
    v0wpnvubi64ecc0wCLK55gUXHyQQQfkahtCDdj9aajBGpHmYbFppBCs4BBkDTgzoGGSF
    sg47hlDiGwKVfMfjTet0/Ef8AmbOjQ58A6W8AlIgASZGnmzjDzmE4zVUVKvdkfvCdAVv
    +xpQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797960125;
    s=strato-dkim-0003; d=xenosoft.de;
    h=In-Reply-To:Date:Message-ID:From:References:Cc:To:Subject:Cc:Date:
    From:Subject:Sender;
    bh=tm7EOpjFeo3g1s8MYWeInxLDoATWgyIU3TdQ9PXvgHA=;
    b=lC93uUya+5d3yAnPVMXrQ5tVwJYUpABQa/uBn1T7qbAtZw4kK5vwk5NPSmLxcLN4KC
    4cdMkGuel1WbMv1SW5CQ==
X-RZG-AUTH: ":L2QefEenb+UdBJSdRCXu93KJ1bmSGnhMdmOod1DhGN0rBVhd9dFr4thIFiqT9BURIS+l7B7g"
Received: from void-ppc.a-eon.tld
    by smtp.strato.de (RZmta 55.6.3 DYNA|AUTH)
    with ESMTPSA id e825d92BMHM3SLE
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 22 Dec 2026 18:22:03 +0100 (CET)
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic
 cacheinfo
To: Erhard Furtner <erhard_f@mailbox.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Matt Turner <mattst88@gmail.com>,
 Anatolij Gustschin <agust@denx.de>, oss@buserror.net,
 Geoff Levand <geoff@infradead.org>, glaubitz@physik.fu-berlin.de,
 chris.packham@alliedtelesis.co.nz, joakim.tjernlund@infinera.com
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org,
 dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev,
 mingo@kernel.org, peterz@infradead.org, tglx@kernel.org,
 sudeep.holla@kernel.org, christophe.leroy@csgroup.eu,
 kprateek.nayak@amd.com, srikar@linux.ibm.com, tim.c.chen@linux.intel.com,
 yu.c.chen@intel.com, ritesh.list@gmail.com, jhladky@redhat.com,
 blum@kernel.org, venkat88@linux.ibm.com, samir@linux.ibm.com,
 "R.T.Dickinson" <rtd2@xtra.co.nz>, mad skateman <madskateman@gmail.com>,
 Damien Stewart <hypexed@yahoo.com.au>, Christian Zigotzky <info@xenosoft.de>
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
 <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
 <6b2e84f1-bda4-4e20-9cee-47eefb16f025@mailbox.org>
 <6e71dd95-fe47-479f-844c-f51cfc35ae2a@linux.ibm.com>
 <05c13b2a-32f7-4534-8c50-4157af441880@mailbox.org>
From: Christian Zigotzky <chzigotzky@xenosoft.de>
Organization: A-EON Open Source
Message-ID: <ad446914-9ada-d053-f54b-6e88bec43740@xenosoft.de>
Date: Tue, 22 Dec 2026 18:22:03 +0100
X-Mailer: Warpzilla/35.0.3
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <05c13b2a-32f7-4534-8c50-4157af441880@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Tested on an AmigaOne X5000/40 (P5040/e5500):

Architecture:                ppc64
   CPU op-mode(s):            32-bit, 64-bit
   Byte Order:                Big Endian
CPU(s):                      4
   On-line CPU(s) list:       0-3
Model name:                  e5500
   Model:                     1.2 (pvr 8024 0012)
   Thread(s) per core:        1
   Core(s) per socket:        4
   Socket(s):                 1
Caches (sum of all):
   L1d:                       128 KiB (4 instances)
   L1i:                       128 KiB (4 instances)
   L2:                        2 MiB (4 instances)
   L3:                        2 MiB (1 instance)
Vulnerabilities:
   Gather data sampling:      Not affected
   Ghostwrite:                Not affected
   Indirect target selection: Not affected
   Itlb multihit:             Not affected
   L1tf:                      Not affected
   Mds:                       Not affected
   Meltdown:                  Not affected
   Mmio stale data:           Not affected
   Old microcode:             Not affected
   Reg file data sampling:    Not affected
   Retbleed:                  Not affected
   Spec rstack overflow:      Not affected
   Spec store bypass:         Not affected
   Spectre v1:                Mitigation; __user pointer sanitization
   Spectre v2:                Mitigation; Branch predictor state flush
   Srbds:                     Not affected
   Tsa:                       Not affected
   Tsx async abort:           Not affected
   Vmscape:                   Not affected
