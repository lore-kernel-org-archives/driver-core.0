Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858421;
	b=lSypICC5jQQrZGiP0tqYzNwgJLIJi3Jhwf3ITqshtW17LY0qtXasPR2rtsGPhG51hBfB
	 4tf5S9F0D9n8ZTc476Auqx5ZN5r+WhTdF8axlruVgqrIzd3k1hKqSZgFyD1msdAnrsoRG
	 RYMqkimqsDhVynNeBukl01smz58h5VK3fq98Qay2mu2yO2UYwzG6wWxu/BloWtxnrgtyU
	 6/EI0gEr7kzvpQmQJvbLU0qhF9O61ZkjjngybJlLpI/mg1hU/dZbMXEHIgO1vfMtTmBE6
	 JQdcHipxQw+uVXb6MDuzBZVUZC2Gdhb2aaPsvsNqeGVDQ1G5aFHMsTclxvHOJF+Uhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858421;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:X-MBO-RS-META:X-MBO-RS-ID;
	bh=ZmHE2xOlP/oUE1IVTW8ru1CH2qy6s38DW9Ge+OC9Esw=;
	b=pC5C4d+kxD53ANmpqwY6NBK3sHOQIxotWQGptj62APdmnnJQu3FXHHhF2PXMzputhVs8
	 jt41UI9QQ1GFuRkF0ow+qfh3D5tSo9+xhmcMfmtz/aXqjzgqExsCfdcDvUcX5hLCXz/7G
	 hG6HSaRh6+TDz73GaBd9RsIDVxM3GDEiqnDO/bOLfIwoXLxFEa4/WltCOW3vMM611Uy2j
	 DbKebPPIzfDNzgWQrWSfp9c7EwccsOkql0AjfCz7a7dsmb/a2SlL9dH5J01DA7qwLxx57
	 TPbVvYBc8JjH48JdoUfFgjQjeJoJpsqZeaR0f+OlNVStYY9UE3RtYNms4tZ0Urc5xLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=O8DfsTG3;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BA3606A333
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 13:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BA3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=O8DfsTG3
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jtJS95yLtzKmLg;
	Mon, 21 Dec 2026 14:06:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797858409;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZmHE2xOlP/oUE1IVTW8ru1CH2qy6s38DW9Ge+OC9Esw=;
	b=O8DfsTG3EbG637i/McOOAfYJnSg8GTY3gwWlnSq5MuPqhyBSGbkMdCsBfDNtj52o+fgHQr
	oR8yokg1F0rx9wGn6ihszYLKjEPZaQne+OklO5s50aTkJVWV9ywLpKqZQWevDxAGrTTBX8
	rLoGzXGYprdDpIyIHIrbZM0YtLZNWqgatc7PnUHDp04/mYRp0IlVSRSgQ1BVidKw6iiFLo
	fvZtAt3TKt4IqNl2Fi9z1VDvJcNLABb+noE1/PslSzBxD8HMaxUrV6xCP9mrE3MWaB+gpP
	AhJqzg5senZf/ZxGsBcRW/KHlduEZ5tRnP7xEPamdZLjCsIQkahLdmgwrsmqaA==
Content-Type: multipart/mixed; boundary="------------4i2aKPl0I7250qvRHG276CW5"
Message-ID: <05c13b2a-32f7-4534-8c50-4157af441880@mailbox.org>
Date: Mon, 21 Dec 2026 14:06:43 +0100
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic
 cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>, Matt Turner
 <mattst88@gmail.com>, Christian Zigotzky <chzigotzky@xenosoft.de>,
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
 blum@kernel.org, venkat88@linux.ibm.com, samir@linux.ibm.com
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
 <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
 <6b2e84f1-bda4-4e20-9cee-47eefb16f025@mailbox.org>
 <6e71dd95-fe47-479f-844c-f51cfc35ae2a@linux.ibm.com>
Content-Language: en-US, de-DE
From: Erhard Furtner <erhard_f@mailbox.org>
In-Reply-To: <6e71dd95-fe47-479f-844c-f51cfc35ae2a@linux.ibm.com>
X-MBO-RS-META: 34ws7p4dt1zqjed6yyd1br3k47gxw5ox
X-MBO-RS-ID: f14964a603b4c28ebc7

This is a multi-part message in MIME format.
--------------4i2aKPl0I7250qvRHG276CW5
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 06:27, Shrikanth Hegde wrote:
> Hi Erhard. Thanks for testing.

Now tested also on my Talos II (Gentoo Linux, ppc64):

  # lscpu
Architecture:                ppc64
   CPU op-mode(s):            32-bit, 64-bit
   Byte Order:                Big Endian
CPU(s):                      128
   On-line CPU(s) list:       0-127
Model name:                  POWER9, altivec supported
   Model:                     2.2 (pvr 004e 1202)
   Thread(s) per core:        4
   Core(s) per socket:        16
   Socket(s):                 2
   Frequency boost:           disabled
   CPU(s) scaling MHz:        87%
   CPU max MHz:               2503.0000
   CPU min MHz:               2154.0000
Caches (sum of all):
   L1d:                       1 MiB (32 instances)
   L1i:                       1 MiB (32 instances)
   L2:                        8 MiB (16 instances)
   L3:                        160 MiB (16 instances)
NUMA:
   NUMA node(s):              2
   NUMA node0 CPU(s):         0-63
   NUMA node8 CPU(s):         64-127

Most of the scripts tests were fine, but lscpu-extended.txt differed to 
a greater extent, so I thought better to report it.

Both lscpu-extended.txt attached.

> Script was written for powerVM. It may need more modification for
> PowerNV. As jirka mentioned ways_of_associativity might be populated
> as 0 in addition.

As on this machine:

[...]
@@ -3576,9 +3830,11 @@
  127	index2	shared_cpu_map	ff000000,00000000,00000000,00000000
  127	index2	size	512K
  127	index2	type	Unified
+127	index2	ways_of_associativity	0
  127	index3	level	3
  127	index3	number_of_sets	8
  127	index3	shared_cpu_list	120-127
  127	index3	shared_cpu_map	ff000000,00000000,00000000,00000000
  127	index3	size	10240K
  127	index3	type	Unified
+127	index3	ways_of_associativity	0
cache sysfs values excluding id and uevent: FAILED


Happy Holidays!
Erhard
--------------4i2aKPl0I7250qvRHG276CW5
Content-Type: text/plain; charset=UTF-8; name="lscpu-extended_before.txt"
Content-Disposition: attachment; filename="lscpu-extended_before.txt"
Content-Transfer-Encoding: base64

Q1BVIENPUkUgU09DS0VUIE5PREUgTDFkOkwxaTpMMjpMMwogIDAgICAgMCAgICAgIDAgICAg
MCAwOjA6MDowCiAgMSAgICAwICAgICAgMCAgICAwIDA6MDowOjAKICAyICAgIDAgICAgICAw
ICAgIDAgMDowOjA6MAogIDMgICAgMCAgICAgIDAgICAgMCAwOjA6MDowCiAgNCAgICAxICAg
ICAgMCAgICAwIDE6MTowOjAKICA1ICAgIDEgICAgICAwICAgIDAgMToxOjA6MAogIDYgICAg
MSAgICAgIDAgICAgMCAxOjE6MDowCiAgNyAgICAxICAgICAgMCAgICAwIDE6MTowOjAKICA4
ICAgIDIgICAgICAwICAgIDAgMjoyOjE6MQogIDkgICAgMiAgICAgIDAgICAgMCAyOjI6MTox
CiAxMCAgICAyICAgICAgMCAgICAwIDI6MjoxOjEKIDExICAgIDIgICAgICAwICAgIDAgMjoy
OjE6MQogMTIgICAgMyAgICAgIDAgICAgMCAzOjM6MToxCiAxMyAgICAzICAgICAgMCAgICAw
IDM6MzoxOjEKIDE0ICAgIDMgICAgICAwICAgIDAgMzozOjE6MQogMTUgICAgMyAgICAgIDAg
ICAgMCAzOjM6MToxCiAxNiAgICA0ICAgICAgMCAgICAwIDQ6NDoyOjIKIDE3ICAgIDQgICAg
ICAwICAgIDAgNDo0OjI6MgogMTggICAgNCAgICAgIDAgICAgMCA0OjQ6MjoyCiAxOSAgICA0
ICAgICAgMCAgICAwIDQ6NDoyOjIKIDIwICAgIDUgICAgICAwICAgIDAgNTo1OjI6MgogMjEg
ICAgNSAgICAgIDAgICAgMCA1OjU6MjoyCiAyMiAgICA1ICAgICAgMCAgICAwIDU6NToyOjIK
IDIzICAgIDUgICAgICAwICAgIDAgNTo1OjI6MgogMjQgICAgNiAgICAgIDAgICAgMCA2OjY6
MzozCiAyNSAgICA2ICAgICAgMCAgICAwIDY6NjozOjMKIDI2ICAgIDYgICAgICAwICAgIDAg
Njo2OjM6MwogMjcgICAgNiAgICAgIDAgICAgMCA2OjY6MzozCiAyOCAgICA3ICAgICAgMCAg
ICAwIDc6NzozOjMKIDI5ICAgIDcgICAgICAwICAgIDAgNzo3OjM6MwogMzAgICAgNyAgICAg
IDAgICAgMCA3Ojc6MzozCiAzMSAgICA3ICAgICAgMCAgICAwIDc6NzozOjMKIDMyICAgIDgg
ICAgICAwICAgIDAgODo4OjQ6NAogMzMgICAgOCAgICAgIDAgICAgMCA4Ojg6NDo0CiAzNCAg
ICA4ICAgICAgMCAgICAwIDg6ODo0OjQKIDM1ICAgIDggICAgICAwICAgIDAgODo4OjQ6NAog
MzYgICAgOSAgICAgIDAgICAgMCA5Ojk6NDo0CiAzNyAgICA5ICAgICAgMCAgICAwIDk6OTo0
OjQKIDM4ICAgIDkgICAgICAwICAgIDAgOTo5OjQ6NAogMzkgICAgOSAgICAgIDAgICAgMCA5
Ojk6NDo0CiA0MCAgIDEwICAgICAgMCAgICAwIDEwOjEwOjU6NQogNDEgICAxMCAgICAgIDAg
ICAgMCAxMDoxMDo1OjUKIDQyICAgMTAgICAgICAwICAgIDAgMTA6MTA6NTo1CiA0MyAgIDEw
ICAgICAgMCAgICAwIDEwOjEwOjU6NQogNDQgICAxMSAgICAgIDAgICAgMCAxMToxMTo1OjUK
IDQ1ICAgMTEgICAgICAwICAgIDAgMTE6MTE6NTo1CiA0NiAgIDExICAgICAgMCAgICAwIDEx
OjExOjU6NQogNDcgICAxMSAgICAgIDAgICAgMCAxMToxMTo1OjUKIDQ4ICAgMTIgICAgICAw
ICAgIDAgMTI6MTI6Njo2CiA0OSAgIDEyICAgICAgMCAgICAwIDEyOjEyOjY6NgogNTAgICAx
MiAgICAgIDAgICAgMCAxMjoxMjo2OjYKIDUxICAgMTIgICAgICAwICAgIDAgMTI6MTI6Njo2
CiA1MiAgIDEzICAgICAgMCAgICAwIDEzOjEzOjY6NgogNTMgICAxMyAgICAgIDAgICAgMCAx
MzoxMzo2OjYKIDU0ICAgMTMgICAgICAwICAgIDAgMTM6MTM6Njo2CiA1NSAgIDEzICAgICAg
MCAgICAwIDEzOjEzOjY6NgogNTYgICAxNCAgICAgIDAgICAgMCAxNDoxNDo3OjcKIDU3ICAg
MTQgICAgICAwICAgIDAgMTQ6MTQ6Nzo3CiA1OCAgIDE0ICAgICAgMCAgICAwIDE0OjE0Ojc6
NwogNTkgICAxNCAgICAgIDAgICAgMCAxNDoxNDo3OjcKIDYwICAgMTUgICAgICAwICAgIDAg
MTU6MTU6Nzo3CiA2MSAgIDE1ICAgICAgMCAgICAwIDE1OjE1Ojc6NwogNjIgICAxNSAgICAg
IDAgICAgMCAxNToxNTo3OjcKIDYzICAgMTUgICAgICAwICAgIDAgMTU6MTU6Nzo3CiA2NCAg
IDE2ICAgICAgMSAgICA4IDE2OjE2Ojg6OAogNjUgICAxNiAgICAgIDEgICAgOCAxNjoxNjo4
OjgKIDY2ICAgMTYgICAgICAxICAgIDggMTY6MTY6ODo4CiA2NyAgIDE2ICAgICAgMSAgICA4
IDE2OjE2Ojg6OAogNjggICAxNyAgICAgIDEgICAgOCAxNzoxNzo4OjgKIDY5ICAgMTcgICAg
ICAxICAgIDggMTc6MTc6ODo4CiA3MCAgIDE3ICAgICAgMSAgICA4IDE3OjE3Ojg6OAogNzEg
ICAxNyAgICAgIDEgICAgOCAxNzoxNzo4OjgKIDcyICAgMTggICAgICAxICAgIDggMTg6MTg6
OTo5CiA3MyAgIDE4ICAgICAgMSAgICA4IDE4OjE4Ojk6OQogNzQgICAxOCAgICAgIDEgICAg
OCAxODoxODo5OjkKIDc1ICAgMTggICAgICAxICAgIDggMTg6MTg6OTo5CiA3NiAgIDE5ICAg
ICAgMSAgICA4IDE5OjE5Ojk6OQogNzcgICAxOSAgICAgIDEgICAgOCAxOToxOTo5OjkKIDc4
ICAgMTkgICAgICAxICAgIDggMTk6MTk6OTo5CiA3OSAgIDE5ICAgICAgMSAgICA4IDE5OjE5
Ojk6OQogODAgICAyMCAgICAgIDEgICAgOCAyMDoyMDoxMDoxMAogODEgICAyMCAgICAgIDEg
ICAgOCAyMDoyMDoxMDoxMAogODIgICAyMCAgICAgIDEgICAgOCAyMDoyMDoxMDoxMAogODMg
ICAyMCAgICAgIDEgICAgOCAyMDoyMDoxMDoxMAogODQgICAyMSAgICAgIDEgICAgOCAyMToy
MToxMDoxMAogODUgICAyMSAgICAgIDEgICAgOCAyMToyMToxMDoxMAogODYgICAyMSAgICAg
IDEgICAgOCAyMToyMToxMDoxMAogODcgICAyMSAgICAgIDEgICAgOCAyMToyMToxMDoxMAog
ODggICAyMiAgICAgIDEgICAgOCAyMjoyMjoxMToxMQogODkgICAyMiAgICAgIDEgICAgOCAy
MjoyMjoxMToxMQogOTAgICAyMiAgICAgIDEgICAgOCAyMjoyMjoxMToxMQogOTEgICAyMiAg
ICAgIDEgICAgOCAyMjoyMjoxMToxMQogOTIgICAyMyAgICAgIDEgICAgOCAyMzoyMzoxMTox
MQogOTMgICAyMyAgICAgIDEgICAgOCAyMzoyMzoxMToxMQogOTQgICAyMyAgICAgIDEgICAg
OCAyMzoyMzoxMToxMQogOTUgICAyMyAgICAgIDEgICAgOCAyMzoyMzoxMToxMQogOTYgICAy
NCAgICAgIDEgICAgOCAyNDoyNDoxMjoxMgogOTcgICAyNCAgICAgIDEgICAgOCAyNDoyNDox
MjoxMgogOTggICAyNCAgICAgIDEgICAgOCAyNDoyNDoxMjoxMgogOTkgICAyNCAgICAgIDEg
ICAgOCAyNDoyNDoxMjoxMgoxMDAgICAyNSAgICAgIDEgICAgOCAyNToyNToxMjoxMgoxMDEg
ICAyNSAgICAgIDEgICAgOCAyNToyNToxMjoxMgoxMDIgICAyNSAgICAgIDEgICAgOCAyNToy
NToxMjoxMgoxMDMgICAyNSAgICAgIDEgICAgOCAyNToyNToxMjoxMgoxMDQgICAyNiAgICAg
IDEgICAgOCAyNjoyNjoxMzoxMwoxMDUgICAyNiAgICAgIDEgICAgOCAyNjoyNjoxMzoxMwox
MDYgICAyNiAgICAgIDEgICAgOCAyNjoyNjoxMzoxMwoxMDcgICAyNiAgICAgIDEgICAgOCAy
NjoyNjoxMzoxMwoxMDggICAyNyAgICAgIDEgICAgOCAyNzoyNzoxMzoxMwoxMDkgICAyNyAg
ICAgIDEgICAgOCAyNzoyNzoxMzoxMwoxMTAgICAyNyAgICAgIDEgICAgOCAyNzoyNzoxMzox
MwoxMTEgICAyNyAgICAgIDEgICAgOCAyNzoyNzoxMzoxMwoxMTIgICAyOCAgICAgIDEgICAg
OCAyODoyODoxNDoxNAoxMTMgICAyOCAgICAgIDEgICAgOCAyODoyODoxNDoxNAoxMTQgICAy
OCAgICAgIDEgICAgOCAyODoyODoxNDoxNAoxMTUgICAyOCAgICAgIDEgICAgOCAyODoyODox
NDoxNAoxMTYgICAyOSAgICAgIDEgICAgOCAyOToyOToxNDoxNAoxMTcgICAyOSAgICAgIDEg
ICAgOCAyOToyOToxNDoxNAoxMTggICAyOSAgICAgIDEgICAgOCAyOToyOToxNDoxNAoxMTkg
ICAyOSAgICAgIDEgICAgOCAyOToyOToxNDoxNAoxMjAgICAzMCAgICAgIDEgICAgOCAzMDoz
MDoxNToxNQoxMjEgICAzMCAgICAgIDEgICAgOCAzMDozMDoxNToxNQoxMjIgICAzMCAgICAg
IDEgICAgOCAzMDozMDoxNToxNQoxMjMgICAzMCAgICAgIDEgICAgOCAzMDozMDoxNToxNQox
MjQgICAzMSAgICAgIDEgICAgOCAzMTozMToxNToxNQoxMjUgICAzMSAgICAgIDEgICAgOCAz
MTozMToxNToxNQoxMjYgICAzMSAgICAgIDEgICAgOCAzMTozMToxNToxNQoxMjcgICAzMSAg
ICAgIDEgICAgOCAzMTozMToxNToxNQo=
--------------4i2aKPl0I7250qvRHG276CW5
Content-Type: text/plain; charset=UTF-8; name="lscpu-extended_after.txt"
Content-Disposition: attachment; filename="lscpu-extended_after.txt"
Content-Transfer-Encoding: base64

Q1BVIENPUkUgU09DS0VUIE5PREUgTDFkOkwxaTpMMjpMMwogIDAgICAgMCAgICAgIDAgICAg
MCAwOjA6ODo4CiAgMSAgICAwICAgICAgMCAgICAwIDA6MDo4OjgKICAyICAgIDAgICAgICAw
ICAgIDAgMDowOjg6OAogIDMgICAgMCAgICAgIDAgICAgMCAwOjA6ODo4CiAgNCAgICAxICAg
ICAgMCAgICAwIDE6MTo4OjgKICA1ICAgIDEgICAgICAwICAgIDAgMToxOjg6OAogIDYgICAg
MSAgICAgIDAgICAgMCAxOjE6ODo4CiAgNyAgICAxICAgICAgMCAgICAwIDE6MTo4OjgKICA4
ICAgIDIgICAgICAwICAgIDAgMjoyOjE2OjE2CiAgOSAgICAyICAgICAgMCAgICAwIDI6Mjox
NjoxNgogMTAgICAgMiAgICAgIDAgICAgMCAyOjI6MTY6MTYKIDExICAgIDIgICAgICAwICAg
IDAgMjoyOjE2OjE2CiAxMiAgICAzICAgICAgMCAgICAwIDM6MzoxNjoxNgogMTMgICAgMyAg
ICAgIDAgICAgMCAzOjM6MTY6MTYKIDE0ICAgIDMgICAgICAwICAgIDAgMzozOjE2OjE2CiAx
NSAgICAzICAgICAgMCAgICAwIDM6MzoxNjoxNgogMTYgICAgNCAgICAgIDAgICAgMCA0OjQ6
MjQ6MjQKIDE3ICAgIDQgICAgICAwICAgIDAgNDo0OjI0OjI0CiAxOCAgICA0ICAgICAgMCAg
ICAwIDQ6NDoyNDoyNAogMTkgICAgNCAgICAgIDAgICAgMCA0OjQ6MjQ6MjQKIDIwICAgIDUg
ICAgICAwICAgIDAgNTo1OjI0OjI0CiAyMSAgICA1ICAgICAgMCAgICAwIDU6NToyNDoyNAog
MjIgICAgNSAgICAgIDAgICAgMCA1OjU6MjQ6MjQKIDIzICAgIDUgICAgICAwICAgIDAgNTo1
OjI0OjI0CiAyNCAgICA2ICAgICAgMCAgICAwIDY6Njo0MDo0MAogMjUgICAgNiAgICAgIDAg
ICAgMCA2OjY6NDA6NDAKIDI2ICAgIDYgICAgICAwICAgIDAgNjo2OjQwOjQwCiAyNyAgICA2
ICAgICAgMCAgICAwIDY6Njo0MDo0MAogMjggICAgNyAgICAgIDAgICAgMCA3Ojc6NDA6NDAK
IDI5ICAgIDcgICAgICAwICAgIDAgNzo3OjQwOjQwCiAzMCAgICA3ICAgICAgMCAgICAwIDc6
Nzo0MDo0MAogMzEgICAgNyAgICAgIDAgICAgMCA3Ojc6NDA6NDAKIDMyICAgIDggICAgICAw
ICAgIDAgODo4OjQ4OjQ4CiAzMyAgICA4ICAgICAgMCAgICAwIDg6ODo0ODo0OAogMzQgICAg
OCAgICAgIDAgICAgMCA4Ojg6NDg6NDgKIDM1ICAgIDggICAgICAwICAgIDAgODo4OjQ4OjQ4
CiAzNiAgICA5ICAgICAgMCAgICAwIDk6OTo0ODo0OAogMzcgICAgOSAgICAgIDAgICAgMCA5
Ojk6NDg6NDgKIDM4ICAgIDkgICAgICAwICAgIDAgOTo5OjQ4OjQ4CiAzOSAgICA5ICAgICAg
MCAgICAwIDk6OTo0ODo0OAogNDAgICAxMCAgICAgIDAgICAgMCAxMDoxMDo1Njo1NgogNDEg
ICAxMCAgICAgIDAgICAgMCAxMDoxMDo1Njo1NgogNDIgICAxMCAgICAgIDAgICAgMCAxMDox
MDo1Njo1NgogNDMgICAxMCAgICAgIDAgICAgMCAxMDoxMDo1Njo1NgogNDQgICAxMSAgICAg
IDAgICAgMCAxMToxMTo1Njo1NgogNDUgICAxMSAgICAgIDAgICAgMCAxMToxMTo1Njo1Ngog
NDYgICAxMSAgICAgIDAgICAgMCAxMToxMTo1Njo1NgogNDcgICAxMSAgICAgIDAgICAgMCAx
MToxMTo1Njo1NgogNDggICAxMiAgICAgIDAgICAgMCAxMjoxMjo3Mjo3MgogNDkgICAxMiAg
ICAgIDAgICAgMCAxMjoxMjo3Mjo3MgogNTAgICAxMiAgICAgIDAgICAgMCAxMjoxMjo3Mjo3
MgogNTEgICAxMiAgICAgIDAgICAgMCAxMjoxMjo3Mjo3MgogNTIgICAxMyAgICAgIDAgICAg
MCAxMzoxMzo3Mjo3MgogNTMgICAxMyAgICAgIDAgICAgMCAxMzoxMzo3Mjo3MgogNTQgICAx
MyAgICAgIDAgICAgMCAxMzoxMzo3Mjo3MgogNTUgICAxMyAgICAgIDAgICAgMCAxMzoxMzo3
Mjo3MgogNTYgICAxNCAgICAgIDAgICAgMCAxNDoxNDo4MDo4MAogNTcgICAxNCAgICAgIDAg
ICAgMCAxNDoxNDo4MDo4MAogNTggICAxNCAgICAgIDAgICAgMCAxNDoxNDo4MDo4MAogNTkg
ICAxNCAgICAgIDAgICAgMCAxNDoxNDo4MDo4MAogNjAgICAxNSAgICAgIDAgICAgMCAxNTox
NTo4MDo4MAogNjEgICAxNSAgICAgIDAgICAgMCAxNToxNTo4MDo4MAogNjIgICAxNSAgICAg
IDAgICAgMCAxNToxNTo4MDo4MAogNjMgICAxNSAgICAgIDAgICAgMCAxNToxNTo4MDo4MAog
NjQgICAxNiAgICAgIDEgICAgOCAxNjoxNjoyMDQ4OjIwNDgKIDY1ICAgMTYgICAgICAxICAg
IDggMTY6MTY6MjA0ODoyMDQ4CiA2NiAgIDE2ICAgICAgMSAgICA4IDE2OjE2OjIwNDg6MjA0
OAogNjcgICAxNiAgICAgIDEgICAgOCAxNjoxNjoyMDQ4OjIwNDgKIDY4ICAgMTcgICAgICAx
ICAgIDggMTc6MTc6MjA0ODoyMDQ4CiA2OSAgIDE3ICAgICAgMSAgICA4IDE3OjE3OjIwNDg6
MjA0OAogNzAgICAxNyAgICAgIDEgICAgOCAxNzoxNzoyMDQ4OjIwNDgKIDcxICAgMTcgICAg
ICAxICAgIDggMTc6MTc6MjA0ODoyMDQ4CiA3MiAgIDE4ICAgICAgMSAgICA4IDE4OjE4OjIw
NjQ6MjA2NAogNzMgICAxOCAgICAgIDEgICAgOCAxODoxODoyMDY0OjIwNjQKIDc0ICAgMTgg
ICAgICAxICAgIDggMTg6MTg6MjA2NDoyMDY0CiA3NSAgIDE4ICAgICAgMSAgICA4IDE4OjE4
OjIwNjQ6MjA2NAogNzYgICAxOSAgICAgIDEgICAgOCAxOToxOToyMDY0OjIwNjQKIDc3ICAg
MTkgICAgICAxICAgIDggMTk6MTk6MjA2NDoyMDY0CiA3OCAgIDE5ICAgICAgMSAgICA4IDE5
OjE5OjIwNjQ6MjA2NAogNzkgICAxOSAgICAgIDEgICAgOCAxOToxOToyMDY0OjIwNjQKIDgw
ICAgMjAgICAgICAxICAgIDggMjA6MjA6MjA3MjoyMDcyCiA4MSAgIDIwICAgICAgMSAgICA4
IDIwOjIwOjIwNzI6MjA3MgogODIgICAyMCAgICAgIDEgICAgOCAyMDoyMDoyMDcyOjIwNzIK
IDgzICAgMjAgICAgICAxICAgIDggMjA6MjA6MjA3MjoyMDcyCiA4NCAgIDIxICAgICAgMSAg
ICA4IDIxOjIxOjIwNzI6MjA3MgogODUgICAyMSAgICAgIDEgICAgOCAyMToyMToyMDcyOjIw
NzIKIDg2ICAgMjEgICAgICAxICAgIDggMjE6MjE6MjA3MjoyMDcyCiA4NyAgIDIxICAgICAg
MSAgICA4IDIxOjIxOjIwNzI6MjA3MgogODggICAyMiAgICAgIDEgICAgOCAyMjoyMjoyMDg4
OjIwODgKIDg5ICAgMjIgICAgICAxICAgIDggMjI6MjI6MjA4ODoyMDg4CiA5MCAgIDIyICAg
ICAgMSAgICA4IDIyOjIyOjIwODg6MjA4OAogOTEgICAyMiAgICAgIDEgICAgOCAyMjoyMjoy
MDg4OjIwODgKIDkyICAgMjMgICAgICAxICAgIDggMjM6MjM6MjA4ODoyMDg4CiA5MyAgIDIz
ICAgICAgMSAgICA4IDIzOjIzOjIwODg6MjA4OAogOTQgICAyMyAgICAgIDEgICAgOCAyMzoy
MzoyMDg4OjIwODgKIDk1ICAgMjMgICAgICAxICAgIDggMjM6MjM6MjA4ODoyMDg4CiA5NiAg
IDI0ICAgICAgMSAgICA4IDI0OjI0OjIwOTY6MjA5NgogOTcgICAyNCAgICAgIDEgICAgOCAy
NDoyNDoyMDk2OjIwOTYKIDk4ICAgMjQgICAgICAxICAgIDggMjQ6MjQ6MjA5NjoyMDk2CiA5
OSAgIDI0ICAgICAgMSAgICA4IDI0OjI0OjIwOTY6MjA5NgoxMDAgICAyNSAgICAgIDEgICAg
OCAyNToyNToyMDk2OjIwOTYKMTAxICAgMjUgICAgICAxICAgIDggMjU6MjU6MjA5NjoyMDk2
CjEwMiAgIDI1ICAgICAgMSAgICA4IDI1OjI1OjIwOTY6MjA5NgoxMDMgICAyNSAgICAgIDEg
ICAgOCAyNToyNToyMDk2OjIwOTYKMTA0ICAgMjYgICAgICAxICAgIDggMjY6MjY6MjEwNDoy
MTA0CjEwNSAgIDI2ICAgICAgMSAgICA4IDI2OjI2OjIxMDQ6MjEwNAoxMDYgICAyNiAgICAg
IDEgICAgOCAyNjoyNjoyMTA0OjIxMDQKMTA3ICAgMjYgICAgICAxICAgIDggMjY6MjY6MjEw
NDoyMTA0CjEwOCAgIDI3ICAgICAgMSAgICA4IDI3OjI3OjIxMDQ6MjEwNAoxMDkgICAyNyAg
ICAgIDEgICAgOCAyNzoyNzoyMTA0OjIxMDQKMTEwICAgMjcgICAgICAxICAgIDggMjc6Mjc6
MjEwNDoyMTA0CjExMSAgIDI3ICAgICAgMSAgICA4IDI3OjI3OjIxMDQ6MjEwNAoxMTIgICAy
OCAgICAgIDEgICAgOCAyODoyODoyMTEyOjIxMTIKMTEzICAgMjggICAgICAxICAgIDggMjg6
Mjg6MjExMjoyMTEyCjExNCAgIDI4ICAgICAgMSAgICA4IDI4OjI4OjIxMTI6MjExMgoxMTUg
ICAyOCAgICAgIDEgICAgOCAyODoyODoyMTEyOjIxMTIKMTE2ICAgMjkgICAgICAxICAgIDgg
Mjk6Mjk6MjExMjoyMTEyCjExNyAgIDI5ICAgICAgMSAgICA4IDI5OjI5OjIxMTI6MjExMgox
MTggICAyOSAgICAgIDEgICAgOCAyOToyOToyMTEyOjIxMTIKMTE5ICAgMjkgICAgICAxICAg
IDggMjk6Mjk6MjExMjoyMTEyCjEyMCAgIDMwICAgICAgMSAgICA4IDMwOjMwOjIxMjg6MjEy
OAoxMjEgICAzMCAgICAgIDEgICAgOCAzMDozMDoyMTI4OjIxMjgKMTIyICAgMzAgICAgICAx
ICAgIDggMzA6MzA6MjEyODoyMTI4CjEyMyAgIDMwICAgICAgMSAgICA4IDMwOjMwOjIxMjg6
MjEyOAoxMjQgICAzMSAgICAgIDEgICAgOCAzMTozMToyMTI4OjIxMjgKMTI1ICAgMzEgICAg
ICAxICAgIDggMzE6MzE6MjEyODoyMTI4CjEyNiAgIDMxICAgICAgMSAgICA4IDMxOjMxOjIx
Mjg6MjEyOAoxMjcgICAzMSAgICAgIDEgICAgOCAzMTozMToyMTI4OjIxMjgK

--------------4i2aKPl0I7250qvRHG276CW5--
