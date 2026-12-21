Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797887312;
	b=5DQVyEGJPLEk1n+ICSCbvBFvQmrOPpwPYfjdt0PaGqwnFp1c48gYX9R8Voz7XCsd8cjl
	 7idUeDOMz+lyrC6nsqhkOxnV2adkLwUFxJmu8RAx85sa1YZOksDgWsptbW5aTkjttcYBH
	 T5s2xpIyM5u/wgkNP3T1aULglg/mfRruiiuYWxBOu/nKpyucZH4FqGlx6nny18q8hQoUb
	 AWPqQc9fFy5VeOJ9UTqMte2PALUXwBglAAGtMd2+wT1sxUcH6UjdRloxVM88186yp/gho
	 AcZzx+5tUwFP56qE3CgVh+smKbUWoOlsf/E+e1w5yO8mK0WkinMjy0SmD8WZ/YgXgEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887312;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FlXzHq/k1BxrIGJaAX4qVt76Hwcooly/3xzLu1aChVA=;
	b=Jb1+ANMOxplIg0ag/Oopg02MwR0ANA6rGOK+IESCOayh1/mZrV22ps7EiLQONN84HQhr
	 tcv55A4WWkSsZw72GxSeWK6fePBy9iS7rK2W7BgBd9lVsLSMKSxmHMN5HCSdV5nsxF7II
	 +iq9jPR+zL7iNQ9/ixRbAsaxmqTaW4zSkqlyrqs9nD/4bZQfA1Lw9y5aCDqvynllEdCmQ
	 mWVqz3Z2lYfOYyU4fQ4ZRI32QYHAJdR3SO5evfv78+YM+IvWwF4YPh9BoEVD0UCm7SMHf
	 ErFIF5Mt/qfqKjOApKJCtkCNl6MtiIpZ8/zYZT99qzKcrGfwQlNHKY96T68Nz25E5bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Lr7w8Rcn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.25
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010025.outbound.protection.outlook.com [52.101.56.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00478606A338
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 21:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00478606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Lr7w8Rcn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f8yFcxbPJ9tghh4P2UW3tOeq5HCNTV4zB4V/W2tWjSygHbF3PeDkVBrxxQC3hLD6VtKjtrbwMaLjhGn3hWtvcwTuy80Hy0aVxqgViN7pXbiaoSJnICyknHf1fbr6D0cMDdVlp/FIRGCgiDbR7qipFZZ7raenC7c/UXLGLq/AqINUixWQpJy2ZJxSZHBeUMX67/E1PKGQIVgS0p0opUr3jaRTVvsRyH1r6+k1uqZLodjBgP0+NggO5TJhYMVt4M4fznwJeSXqPnuZ+sphamp7uYJJLjh7nNOsxRcJpNlpZ3Xm7ZJ8cxi23oH+EQyPtUyAejwZou4GY3CtJJ0oabUWoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FlXzHq/k1BxrIGJaAX4qVt76Hwcooly/3xzLu1aChVA=;
 b=hMVjtV1S6tORWFu3QnblgeEtbJozVpnQneVY99/AfpV74ntPAHKDhGxge3ITW1PWi02WqQQyONJpobze10P7q/AMnuFUuSnjcOjYTaN5VYVFH2j5/pXQxozwigJg0cIVdMCxWvBoCckxZQVbCY7aA6iKSYKd5IjEkhhx8N1b57jQZlfNUsRnVhcVF3SzRkjXV4tixzRdBvJMzTkTRUXepxpuXmde4zMV5ra6iB65dSRDUZ0WPSL90RpKVBrkkKiTNVONBPp0luBjc+HJhjV/wgNkG6VmTEKM/S3J3Jp7TrUVMkhOiEZ63NVvFD4P7Mr+8Ld7Mx2prRKLIAS1+sxUFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FlXzHq/k1BxrIGJaAX4qVt76Hwcooly/3xzLu1aChVA=;
 b=Lr7w8RcntdMv9K+E7DjjwTVVVoom1BeVSXUQ9Nwp3rOFvimUQNS04TFK6FthW7VBufFFC2dGn6zSkFRr4qu1ZHDY6KGKJkJMPQUoCGjGp47lNrGg1VGtLwlJUoJdye/MgBZgW0PCEdAE84vPOeNW0LlMVXiZ+wa9Z/x49jFsaU4IqEziIX1QxKhdK8YeWCcNHYOEczHuy7xhBYYophJd5ORbWxnPVTpCpfm8EXPjbowHUoq8AkDtG6QtaLByVHn8jQ6wSzkp2SAi0+QdnqDHTGRKzVN3WYniOryG0yjJnQrloE9jmI0Tu7dJgkYch46Mvw2MOOEIv6D+43gNarRJtg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH7PR12MB7796.namprd12.prod.outlook.com
 (2603:10b6:510:275::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 21:08:24 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 21:08:24 +0000
Date: Mon, 21 Dec 2026 17:08:23 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH v17 0/4] drivers/base: Introduce revocable
Message-ID: <20261221210823.GA357007@nvidia.com>
References: <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
 <20261221145933.GB130723@nvidia.com>
 <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
 <20261221170923.GG130723@nvidia.com>
 <DNQO8TVHAMEL.3SRG5F7IZRXJQ@kernel.org>
 <20261221201400.GJ130723@nvidia.com>
 <DNQP4DCSG1V2.3JF2EBZ4Z9MNT@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNQP4DCSG1V2.3JF2EBZ4Z9MNT@kernel.org>
X-ClientProxiedBy: YT3PR01CA0100.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:85::33) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH7PR12MB7796:EE_
X-MS-Office365-Filtering-Correlation-Id: dafe803a-aa0e-43c2-ee00-08df5fa68ce6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|7416014|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DWcShXUa8sNxtw6s094q07ABe5mnnaSdqWZpGauSgOrov9IYha39H/tDCgsRHNYgKFsQQ03z5Z6CKem12KWwUrTNmTQBcOoRLNeL5UnOLlu4G8cM7cNL/VXs9qntCT6W1z771zaw4jLyhyzJ/Piyy4+RqEHYYwjoKTLpZ3kUnzKF8J2Luce4v3utN0C3o0nXKiSCzS/BwXKN9kdn2Q3pH/XBrSSGAxf1joF/OzD5EosqfSDGhzM6GwdpRYcZXdWMaPBU2OjwgdZytWsjXHcENUYOwUzcJlZnkMM9vFOG5Kt/82QLMEYwS5iY2Of2ktxNNQ+yoHd4cqrQykgxabD/HgANJbkNC6PVTeNtJHUJ0JsLyewZHQ8TqZHQCLCMRm8qOpNaSYgDTlUKrRNRZlc/lFrZX+0BFeoz8XP/L649dkKyqeg3XYd/sinWGLpg+8mjW1O9SbZBK2AuQ0Skrdr+TzRBuGooLxgwBEHl24zNLA79X3GbHxKaXTjsojMajL3egZmlqk83ok6tcheGQ23kIywGBNCp3NYk1jGgSTc9kWAqzIbRxzD54gd4ZUdetwEPeun1Gd1Of3P12m5HmM0DMqdXR2Zk8Ushro2lsvyFhSGAwug9xhj/hqXozT0vbmmucp6l+TaI515SIGf9HH1LD+Pt8G5Eb0lukIdF+wLK7o8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(7416014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261022115727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+hX4g8qf3afbcmlx9zW97hdsxa7bxC7g2GELQeB+94qyu4W9QKI38/KWL18d?=
 =?us-ascii?Q?WwAepMtw8lIo14PAYeZSWz8ZmBigoy7EIdIPZCV0xcs5DbmYVoYbVOgtUW02?=
 =?us-ascii?Q?60w9qc2k0Y92qo9xien0vNGZw0WYjFY8eVaMjO9nlCNssIyfrrZ7F+8Ilrzq?=
 =?us-ascii?Q?GUUsicV0wgtL7Y9JS7wjnoTDILT9QQRH2aKvPpgoUntPkmuctZM2m/92qJ5e?=
 =?us-ascii?Q?tgFWg8Llz89k7Gq87iRB2k3cohmovIm0srHqGUZDj4Pcmbx0H6vysF/25Izb?=
 =?us-ascii?Q?4ufm8LMOXGmJZvbQfaJUm1bCPp+qNJbtpnR1oG4YKETf8ZAtCn1LaJszqPPA?=
 =?us-ascii?Q?u2CaOMbN2O8ihqVYz8bV4IRt99dwWJOFsRIxXXgE4jSW/6OUcjk8dl2cp9km?=
 =?us-ascii?Q?CS3f3iF/YN4QUbvEfagGEwTxrDjEK/aqZ0ORudicfZUVQg/PRbunTWBsfM/W?=
 =?us-ascii?Q?+gmN6ColWn0RSznpaTrnNGJjufsiw8o+qxQKnW5fbelfFUkTFCMlN2FkoiCt?=
 =?us-ascii?Q?oZ1KhReIo8p7Z2bEMv/k9SjOgqzsrmI4q9BUEVfLdTdJqtXkwwWSuNif7lxk?=
 =?us-ascii?Q?VapySeOyw8jA4+70LUSOuriZij++HG12n7ofwkkc6OhfcBuJzCWgr30KPY7q?=
 =?us-ascii?Q?Fsm35RgVTu+G+/avpe4IeZQRzh0i9Wi/D3p6a4ZacMxVxa5no+UX+t5D+tn7?=
 =?us-ascii?Q?N/izFo6KxgjPj8kh11AekFnUXfMuUBzplD1TqEdNdewXwvenA58nsMQyW1te?=
 =?us-ascii?Q?a1AqxrT/gOh6OaJ3ae9dNegknKNAcbbqfgOovIjAg4yt+QkqB69mvk2jRry9?=
 =?us-ascii?Q?DdPxiAJndiFG7a2mcUGjT/FP2KANpahfudG5JifSMlRfZckmY+uoyeb1ste4?=
 =?us-ascii?Q?OGXJHWw+yGXvoFGJD2O6noLU+yx5OFKXv9LPLO6Fyi4n36TbTdS4I3AEpuug?=
 =?us-ascii?Q?0M+FczjRFoYc8oQ2S0QKwhWpwAXFjXcCytzryRCP0VvsCpTQ60FIfqVFPrV6?=
 =?us-ascii?Q?u2aUdwbziKo4ZRU5zC366GhRkIrlF7qMnTggYTjbRF7Tqt8K4PQTg5Htzpcr?=
 =?us-ascii?Q?dP+BJ0DJmCH5IcjcBlDcS8WZuQza+dO9bKXx5/PAG89Ne3iHPBQX8sT5xXBI?=
 =?us-ascii?Q?FWi4a6mUhUoODYXYhcuhkhVo7FZFP5SWAVFSyaVAEOlKZgCpvaCxmuYcjp2N?=
 =?us-ascii?Q?Ho/TlAR69EdCITsFKWZznKNOCnIdXUl8OJMKIocLODVgM2fAlkWfhpoaze34?=
 =?us-ascii?Q?XD9tNMA6npGQPgrgzAq+NGHEqKXMLnpp92DobAcVSAtrBPOOERGTBynbMKxM?=
 =?us-ascii?Q?KiGYLS8tHA4LNRuFRkRZABvusKX8sYXFZcfHk+vkCVKGZiYrcL3trnwPKnuO?=
 =?us-ascii?Q?ka0PnY109l7t88J8PbpTM9nRoQRjdxDnJxwMt8cLZIXWFMSeCup7tvYW2I2b?=
 =?us-ascii?Q?br0VjvrPCP3Z3yZhzfpmSMJ3wmBWppH0n2gciMOhiMgOQ/zZv2QmJn3gNERR?=
 =?us-ascii?Q?Z4uUmR3GZ0O+h3h/YMErwhIEmlKWeO33CPyOVyitf5TBwMTzmO2ZqCPDh717?=
 =?us-ascii?Q?onqCIraB+VxMHGXOqWHI6Uh/lMpoi5j3AryrXe+RZQZ0MdSMdfrjTsZ3D6Vq?=
 =?us-ascii?Q?IZH46gLaaSmlultE+8QdH12Wsapy6PdmEQ2xrL1Ti6ghks9+2l/56o1zpchL?=
 =?us-ascii?Q?BFLDPVp+i+4MkXqvLdw5e0wOeI1rbEvhVR4Ob2ctzWvn1jV0?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dafe803a-aa0e-43c2-ee00-08df5fa68ce6
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 21:08:24.4258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FsANWmiT+YMaKDy6k1C6aYe4CecPUWtiVAHvrRYioUjgGsiTLo11pA8jQHV5NMb8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7796

On Mon, Dec 21, 2026 at 09:33:43PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 9:14 PM CET, Jason Gunthorpe wrote:
> > On Mon, Dec 21, 2026 at 08:52:31PM +0100, Danilo Krummrich wrote:
> >> On Mon Dec 21, 2026 at 6:09 PM CET, Jason Gunthorpe wrote:
> >> > If you have narrowed the purpose to only be a helper to only fix fops,
> >> > I would call it exactly that (fops sync or something) and I'd look to
> >> > implement it using the negative atomic scheme kernfs uses and
> >> > generalize that existing code.
> >> 
> >> Maybe fops sync is a bit too specific, as there may also be subsystem callbacks
> >> that do not (directly) originate from fops. I'd rather name it after the
> >> synchronization point, which is unregister() of the class device.
> >
> > Yes, but that's a broken subystem for not providing a 'sync'
> > unregister function. They exist surely, but do we want to encourage
> > the direction of drivers hacking around it vs having the subsystem do
> > unregister properly?
> 
> Yes, that'd be a broken subsystem, and no drivers should not hack around this.
> 
> There seems to be some misunderstanding here.  What I'm saying is that the
> *subsystem* is responsible to synchronize all its driver callbacks within
> unregister().  This includes fops, but it could also include callbacks that are
> not directly called from fops.

Okay, but what callbacks do you imagine exist in the kernel that don't
have a sync unregister callback operation *AND* that we shouldn't be
fixing to have such a thing? So far we only have talked about cdev,
and largely because cdev is so performance sensitive it is hard to
fix.

irq, timers, workqueues, notifier blocks and many others all have sync
unregister options already.

> Imagine a subsystem has some asynchronous worker that regularly calls into
> drivers via some callback for some reason. In this case the *subsystem* also has
> to ensure that the asynchronous worker won't reach into the corresponding driver
> anymore after unregister().

Of course, it is the subsystem's job to call cancel_work_sync() or
similar inside its unregistration function. We already have functions
to deal with this, I don't think layering yet another synchronizer on
top and then not using work queues built in mechanism is a good idea.

There are usually secondary considerations, like freeing the work
memory, that make this mandatory anyhow.

So some nebulous 'asynchronous worker' has to have already been
created with one of the primitives we have that already has sync
unregister option.

Again this goes back to the original thesis, almost everything runs in
a driver bound context. Creating/using non-driver bound contexts
should be discouraged. cdev is an exception, is there something more
than cdev that is widely used?

If you tailor the API to fops you can make it much more compact and
simpler.

int fop_read(..)
{
   struct driver_private *priv = fops_get_sync_priv(flip, struct driver_private, sync_member);

   if (!priv) return -EXDEV;

It seems like it would be simplifying and severely reduce the options
for creative mis-use.

Jason
