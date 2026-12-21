Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797896899;
	b=UXcHTCHr8gyYlCYkDoCD1OJFvt42gp0yRAFYLIjKLykhVBm3ZWA5c+DpnTFtk/qgOs1G
	 XGFGb9gPPtdBESg0/IR4RnaT9xfSSt0wXTAUQXhr3VPHsjAv9MdJxEYxYb5EWUGLYRBkp
	 HM3pGq+21xNkmAeejZh8i5eBE3OYGOMqEn/hjmBlgN2Hx/uB6fcnEHpAfQ92E0C0PJU5T
	 99KJRYQlnzNPPJ3mm8RaQP/nUWXL15Pq3ROFUzXRf16SYV/Ptfp6Mz4b+SuHh/bSY6m1a
	 RWFCo6BGImSIlSRJMcdR3YpTw1rrXunU1KsK1qbp+CxVDX1lcSezvXdEHR947tsFuhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896899;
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
	bh=9vrvrb0/Tw8qrlk1QQ4ZBWODIl3SB+IKgXwHBpVkx7Y=;
	b=gztwN1oIroqNJsva0taQJcGuNCnGIbjsYVpHPmfbkme9QOdAIi5ADN65uOA6E3XPaHYr
	 gVngqhj0Ns/HlddyNZ756uLeZkYHLwioLTk9SJoP0X8dnNUifw6mZDgfoQ4DP/5tr16pM
	 T9MmmVaz50KdchqZ9M1MFXtZAiJv3/UxZVrRphqfdK9rkty40oI7zIk9iSXciua+lE35p
	 lWM78W4PoXgSsaKfv+sjlus5OtS+8P89gr8KbJfmJ9BVCfo7Wv0lM3dKCt7JPkH0Jxn/8
	 TjpCWMo66dljgsQCuj1UQAkzfPb21Q7e8NIYxPT7hCUb5kycw3EdrsOKg0S854XzQEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GE3O4Jc3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012030.outbound.protection.outlook.com [52.101.48.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2F4606A33B
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 23:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2F4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GE3O4Jc3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CiXO5ch+4Sz1//pFaXzB/Y6ZiMXwa+Lb5zx3lnh5avBB6EuOnIzPsgpu/z7IS9Sil0utLwRYoDpjgEZ33UMkMgPLxdfEvCbRgyEp6UQHqdMLD95qXq846bnkbOeAad+R5OXSeglM07VVd8G+26ADYnBxspC5IEvGrADpUTrv0tBzGAfYN0b4QOxLM8VPdgfUv9EpMU8xJHa2oWBcD9zv9KEYtA1gMt9dbxvASG3p0v/FcKdlON2aznHSgsC1GrvIriYdLTiYg0EUHIweizkq3wcqkVmdWtw9e1A943DXvnhL3mliiHtuBftfRPnlzSX56D6/DwrThRBDS8yBMR9aAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9vrvrb0/Tw8qrlk1QQ4ZBWODIl3SB+IKgXwHBpVkx7Y=;
 b=SM4ho7wWEsq+P+C9+j8vXUdC47LewZSCPCSIcTSwl/mTIWnRWZAyitakPKEiZo41mRpEeeS3U3+0AEWJYPRcIZE/c2T0C6KxvYr+VRAcdFgiFCBOEWcS/h3uxEV4ywXtg8nV8wXk2CzqGf8/Ppo9O+sZRhAldFMEJ58OEEZ53bI/urdHTtrKo44azGxYDHDSNYSo06roAKgH/1HsBb1EjBqh5Q6DQJx7b8zrQAAfSjaoSsNlHB0lzEgk677lyA8Zkm2x/tzveEV/LgNymXKyjkd8lFrpnZGVrE5k8MsRfmdwv25PHZdikwpsA0mlPj2pnCvHAxblTqQTYW4JakMGVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9vrvrb0/Tw8qrlk1QQ4ZBWODIl3SB+IKgXwHBpVkx7Y=;
 b=GE3O4Jc3diPEiRZSqUpi48fV9+5u0YQakQfip3SDA8nypZNDgvkIWaxVPUX4h2GvXVM+72IewSlQx6ZevKmLuKPwx2rFTAnzKw6o8LtVPya5/YQ3+mZ8HZYNvxTlvKg8nh7L2KUHZFTJoJVBXqHM3E7BH5U8skzvzOlgyW+pm5XMMWc1b65tM6uEFnUlBh1pT77HJK4LTGQJ5vUucdZyW5XH5b2jnEBRVhk0U6S1HsKVOu5r+pNfLJn88w9TFbiSWzhTS7CuDa4Pr9G80dkfB/TcuoQ9Fq6uCFzxkB3hbTZdiHxMrBMCdRgZSWM6M18FkWU+bh6WRIf41yl9rk42SA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA1PR12MB7224.namprd12.prod.outlook.com
 (2603:10b6:806:2bb::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:48:14 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:48:14 +0000
Date: Mon, 21 Dec 2026 19:48:13 -0400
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
Message-ID: <20261221234813.GD357007@nvidia.com>
References: <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
 <20261221145933.GB130723@nvidia.com>
 <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
 <20261221170923.GG130723@nvidia.com>
 <DNQO8TVHAMEL.3SRG5F7IZRXJQ@kernel.org>
 <20261221201400.GJ130723@nvidia.com>
 <DNQP4DCSG1V2.3JF2EBZ4Z9MNT@kernel.org>
 <20261221210823.GA357007@nvidia.com>
 <DNQSWAB88P54.1RLA9YZ98198R@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNQSWAB88P54.1RLA9YZ98198R@kernel.org>
X-ClientProxiedBy: YT3PR01CA0073.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::7) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SA1PR12MB7224:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b54d618-32bc-4395-3b5f-08df5fbce132
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261102130727099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261022115727099003|261021135927099003|261021123027099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dK4fZJ9/0Jg+0sdKpRLMIXI6DRpWz3XGs5wtMAoGDmUXOCcBPVR99hkHFsudUpXoNDKsgvVBkCBJtSb6fnIuwaljQWmyUeriMxoaPJl5hagv/BQem8V/dTm6AdO0YCXPB6vAuoiHdq0IvuBUWruuTtVzZnkjN+YR5Qi3nKCpmzj6BpdpKlmdeweaD7glJomXoWfhEKl+11brnteBIsvxxoQOQBQ761AoWBgmqcgzDZRSNtC/hQZf6uc82stR9qWKdtknC8i5dQUsvZQYKd05aSqO0xbm5JKvwXmTlBOHTi73ER+6u6o0qmOCym86+ERECbrPT5EjkuN+THKV6edTXPmQ/0W9iv1vFi0cTQ60d4sYEdQaZUKf8Xw0QcCj/BMjGZrmZG4sQPivTVgeiA4yZcmKTu65x6HQ32b86zM5onH++nfP9x7StgyOTWcKB3JsQeTq8RQUJZqpuho/HhH6p+7ytzswnG5xc0fKczEW2em7kd3/ntqqdETyL5GE/TapNlKPbpIm71qvRRhDFEmUTYn3kWu9C9s91VA7QQS5FfIwpTJJIqL/2vsK+5s9pXAxz2vrkITHwEJGC9fxNccWVPfFjJupRnsPwPjltR8yYWG83VkPT3MOThXp5VtfsfoyPS/XC8l+yz8G7UP/Ss5jisdpWFG0EMR8ugGR5+8Xi+Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261102130727099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022115727099003)(261021135927099003)(261021123027099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eoAzRS7NGgBbZtOqcSNhlzgN7sr/62wW5kFerPqceQfSKagoz3STa8AG9GWp?=
 =?us-ascii?Q?ruw5IObFND7XaQpovYZ6wjmXyHBj5FZBj4v8IS5h3JHwl9E29xsE1m2zeLPW?=
 =?us-ascii?Q?rTMOmu8TSjFL6/v44Ykp3G+QEamzHvEnyHt9QFL7Ud5t1PSP9f8k8z4jMeJF?=
 =?us-ascii?Q?FqBkNizDQvF8Cb9x05C0dOUHWG0yQMqKD06ma9AvvXpRtXn/VaiFHHfem9Xk?=
 =?us-ascii?Q?rlsQt0zMgwPGH7C3o+XYml4CdTTeNtjyRvBkb1ozVs6FfBDlEQX4lYhJVtJO?=
 =?us-ascii?Q?XiMvzkI7zxYX2q5KlD3FkMd6nK3QmuNgEZ29Yb3rzE5j4XGWuCjOwFbCn0m3?=
 =?us-ascii?Q?KReAukyEKZveTr/qeqCmChnIepjC6ZJBQub1dCLh/PsLrD/fpo6nQ5GW6ANe?=
 =?us-ascii?Q?sgh92dvipHIk00mFuvu5Y5RPkMD+RgUa/dIo4fSZ3fiDL9cctpg4uR+vGItE?=
 =?us-ascii?Q?DpSo6DqX7IaFgRd2Z/RWM8OyoaNOn/2w5jVssYRkqqQ3P8AAhemV/nWwwdWB?=
 =?us-ascii?Q?3Hrr3CD4Pbrqxvnh4hI8A26QwoZjif0YTZXIOT1H8z4lE7qjpbHD8AHxb4Q4?=
 =?us-ascii?Q?hUCkmczvXkNUQ2mpEqS0ZEw71QwJLsdvcGaCA7aVaOocQbkaFTadh+QP3p9I?=
 =?us-ascii?Q?NcyDUPMXaYBKozdl31nej2Cinft2RZTZdMWdDP5kv6Hg03LrJYteh0vzPW3p?=
 =?us-ascii?Q?WUcANN0pR7J92hMZxQTN2ZiBLoN7rWgMsp2uOQ9MmPux3KlDEiUoFEYR5sGp?=
 =?us-ascii?Q?J1UzCvC5XN7zOx5gpIBe+MLwS0VcnTe6t8KB6MtoFjwwQQCTZmADmpE8MqwE?=
 =?us-ascii?Q?FgfAmSysS32XAJSK8TN1trmlec6goAExBrsChdPDNlaCesJhUIEcCLV3/O1o?=
 =?us-ascii?Q?SZ3wAZHey8ZF9RR7TuYdGAAyq1LQMCZU69AN3Ds9XXm2wZW76EJkutVOx2Da?=
 =?us-ascii?Q?BvI/veVLJSrM21/w5WONuyjhsqt0rr7KMEVF7kbS6crxT6OLeVBuEDIB4gXK?=
 =?us-ascii?Q?EArhtNaScwyi8XsoQHHJmAOzmLq5Fwy29v41wqTFxjOKNWbjlfFfFAH46LIM?=
 =?us-ascii?Q?1FcsjkggWpSsA6Vs8H+ND0sR6inlYa7hLz8TkxuibvsQgdFyA7vnFzoE/es3?=
 =?us-ascii?Q?HhqPsBgDHzlIyuCpVl19TXJ8lmazm5Jzmjk7LJvduYLbcmfeamjOOoH9ZHWV?=
 =?us-ascii?Q?qxEX/Vt0fHYtftGk9ToG1ervaq9Nli18gFwbncg0eUt/z2Q/u9gXmW8rSmRR?=
 =?us-ascii?Q?PeRK3I8rxEqt89/WGMLPBLDSkX8bXX5yQ248k3625Rod7AUhSj2ZPyhlXC58?=
 =?us-ascii?Q?XLsvcohZNPY5W11/HNnl3Ymqk8Zv25AKYTcBq7l6EZAZ3C/Uv6MMWsULwxcC?=
 =?us-ascii?Q?iCDXGQ5tMzlo9RLEPGatxgrtQg1h0azK6IuWLwVSWbEqOQj190O2x+tUPnBK?=
 =?us-ascii?Q?81Hgl6LoEuBZttaqPbyRHcOROVxGL/B6/LSyX0ad8v1bozIZ/EVm+GNMFCmf?=
 =?us-ascii?Q?azmkWQPIWUqSkqVoRtd+zv+ArwwsvkKmgBECe6XfcjWaSZJdlRoJtzD+oCzp?=
 =?us-ascii?Q?nbbcp5De9XH7F+ND6RyDqJdBJEsmzcpJnUgj/sAyPIDkfu2FGElCamBZUXjP?=
 =?us-ascii?Q?fMe5eqtSRLym95eW132jI8e1BGN430NnI2w8iQxmuaBEsL5fgUodzI76XMBt?=
 =?us-ascii?Q?8HdLk9OLqZKeOPtbsujWPSYrFVSfYO2VuiIZn9zsMgYW6r2a?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b54d618-32bc-4395-3b5f-08df5fbce132
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:48:14.7257
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ad8581XKTXUKuEKPu3ZxqDcbvHf2cT7Ikio1qEGuJN+lDxuX+JJ4ZiG4J8+ycmzs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7224

On Tue, Dec 22, 2026 at 12:31:14AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 10:08 PM CET, Jason Gunthorpe wrote:
> > Okay, but what callbacks do you imagine exist in the kernel that don't
> > have a sync unregister callback operation *AND* that we shouldn't be
> > fixing to have such a thing? So far we only have talked about cdev,
> > and largely because cdev is so performance sensitive it is hard to
> > fix.
> >
> > irq, timers, workqueues, notifier blocks and many others all have sync
> > unregister options already.
> 
> Of course, if the underlying primitives already have the corresponding
> synchronization, then it should be used.
> 
> I was thinking of struct vm_operations_struct operations and some more niche
> things like RTC receiving NTB callbacks.

Handling vm_operations for drivers gets tricky, but in most cases if
you have an op you need to have an address space and a zap scheme,
then some way to synchronize that and allow it to have the right
lifecycle model beyond the driver bind. Usually this means there is
already locking and the other required stuff. I don't know if this
primitive would help at all.

> Another thing I thought of is dma-buf, although I don't see a reason why dma-buf
> couldn't implement synchronization to a certain degree on its end.

dma-buf has to be revoked, and again this tends to naturally fall into
the exporter locking that dma-buf already has.

The importing side is already sync, once you destroy the attachment
thats it, and an unbind of an importing driver should do that
synchronously.

> Interestingly, in IB a dma-buf release() can reach drivers via
> uverbs_destroy_uobject() and is synchronized via hw_destroy_rwsem, which is also
> used for fops.

That locking is used to ensure only one thing is destroying the HW
object at a time. Either we are forcibly unplugging the driver so it
is destroying things and destroying the dmabuf, or the dmabuf gets to
destroy things through revoke. It isn't "used for fops" in the sense
of managing per-ioctl calls.

> But as mentioned, I think there's no reason from a dma-buf point to view to
> reach into exporters for "the last dma-buf reference was dropped.  Instead the
> callback should probably fire when an exporter explicitly disconnects from the
> dma-buf, i.e. something like dma_buf_unexport() handling the synchronization.

I think we once proposed some common dmabuf code to provide a 'sync
unregister' primitive for the exporting side but it didn't go
far. dmabuf perfers to open code things in every driver. So, like vfio
and mlx5 both have locking and a revoke scheme as exporters to
guarentee that importer calls get NOPd. But there is a logical place
in the dmabuf flow to put this and it requires calling the invalidate
mapping attachment op in a certain sequence.

Which is kind of my point, all these cases you point at have specific
needs how they should be used correctly that is more than just chuck a
SRCU someplace. If we are going to really help people then the entire
work flow should be bundled up as a data structure specific helper and
tailored documentation so people implement it right.

Adding a revocable SRCU to an vm_ops and forgetting to do the address
space and unmap mapping range is still a bug.

Jason
