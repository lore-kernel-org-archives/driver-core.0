Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797884046;
	b=qym/gQWkyZP2y/h4NZva/XsD68bqGnGPse2T/XhNJ/Y8rRNRSbOXhvDQqjnuJxAGVnNs
	 d/KX4TeGaqyvtuk6UJgzaDN1Ibf2SL5Dxk8+hICkOWsWs7hXyUfL7+h10q/biAdkmDqIS
	 f3yu5VnsENb3D3iJBZjvDaKvFIsaRHssI69R1GmFuqEUyQFK3i8nDjELYYXNQLoNOgaFw
	 pxbcHqX+54gMYQIrU1WUYqO2tk+hO78NDA2Veo+KCAaX6in1wCfnc0A7qXKVF+CqCg9Wn
	 LS+j7uchPbbr0v+IWmz4nRtehLwg0wADfF1FTFxrpZsmUKE9s+a/xjS+u3pVjcpRkYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884046;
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
	bh=k+QHRfzjCL9Iv9in20TzB8IGUMlenkk6hhjI21GOsao=;
	b=J8HZGsYKtdMILnPyWwWqhmXaBhdzIfiCDph3/uMOmw+6cikavzLN7ocNFtrYxz8xaUbS
	 qcNMZIWvBnDILjEXaGd5YWEDa6E917X4ytL+FX3ooj3/ilp14ZMK1KSTGo9LcLyPnz0Rf
	 GqqFUJcWbgwGIX6u1QKWZIj2PYX1ECghqdHO6/Ye7SGmxID30Td3b1WDh6ttSKXq7gSLW
	 3f6lrdrkbfPVDAn7my9/CBfc+AeUYeyrExIfEN43HvlVYBTWjDsQKQQTjRTBBseBIVEcP
	 7InMiP6tveH1nLba/i+YSX7lZLeWfe+DjecAZSSS8g8yCBZYkKFq8jz4+jgRw/7/wuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZK9JDENn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.10
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012010.outbound.protection.outlook.com [52.101.53.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B87A606A330
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 20:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B87A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZK9JDENn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yIIe3ibC93MAgRlpUIQHtHyQJzYLeiy8lc+JNC6d2ANAyKUEiLbB5F7u4KicmL38RWQ6mGWLHkAegpfFN8IdiZzfyX9L3X8NgZ6M5/bFNq/E21Da5fe88bfM0pGOpLgZanU/8pNq3WENB0qDx4TjH2Y+sQAdbwB5O97Gd+6O3ezFiIh0QkYQR+mn/krkglZvQNEKYE1DuSOKNh2DpO3jFVTAlrY/KjYcVfIZmYjGZ2VWS/+Rvj2OaObJu9OBshLPUfCLtF/FX7x/V5EfivPOJDSUSuvXopaf5pEYJpif4Y6QsUSjDok1ggQwFrUlv5kJBDMrRQbAIABc+k7SSHwbEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k+QHRfzjCL9Iv9in20TzB8IGUMlenkk6hhjI21GOsao=;
 b=t2oW6d3S4bopm6Cyead/4no1ApMSsDwfUzi57ER2037MkqZxVZm472Gj5Ack5iFw9JUdtBUYpTWeXl8uRfJCJ5GxoFmXFVMqm+kILIRLC9fB7IviJtok0DDPa+MPHQ+SyfDMqCkdq6Q7f+pbw8DIBs7YCAGgSNmsFeo8p2VguTrOFLq56vMZRZY5qFOB4JG7MIwbxY7Toh42IlVJoJre3NJctlyYf/sIu3yAfC1P3IpDGxCMIPLF7PA30Ozf+KfU2bCThkxtS6WqT+VZDWYjymIlwsCn9WinIMETY61DnUtBpQ9NF4xHUszVDrv7ndGyU8hGSOsqiqAfH+JRUNKjFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k+QHRfzjCL9Iv9in20TzB8IGUMlenkk6hhjI21GOsao=;
 b=ZK9JDENnMv9rjkiHY/4s70wVScow23M0gdISEbS3Daqt3MlC32n8l6tRvsXa87/fL0Iiq72MRu1gHDiy+avrG0vBpIrWzhUcPRNEaHtQDnhc66td/vou28Fr5m0xGeeP4NgjdZ1okbtvpbMQ4kc8rMCLAqUgUukb0yVb04fuGA7tPwsTDEvBlP10Ga2F4/eBao+EioJyCmbeF3dpRthAf27mVvX8BfWnCZ5CeFvl6oPKkTsyAGznzAkrXYeJOlGgiA1wPWIA4i1187ogj8jVkPPH1rAXwIbC+OboPuVunkADBB9dBHMNUdn8D86vaZndPaMF3Jsp06jnybRalIOqug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB6481.namprd12.prod.outlook.com
 (2603:10b6:208:3aa::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 20:14:02 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 20:14:01 +0000
Date: Mon, 21 Dec 2026 16:14:00 -0400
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
Message-ID: <20261221201400.GJ130723@nvidia.com>
References: <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
 <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
 <20261221145933.GB130723@nvidia.com>
 <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
 <20261221170923.GG130723@nvidia.com>
 <DNQO8TVHAMEL.3SRG5F7IZRXJQ@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNQO8TVHAMEL.3SRG5F7IZRXJQ@kernel.org>
X-ClientProxiedBy: YT1PR01CA0070.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2d::9) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB6481:EE_
X-MS-Office365-Filtering-Correlation-Id: 997bd2a4-f0ec-4812-48de-08df5f9ef440
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CMieG8hX0/8jfpmaMgSAq4L+0ZqffqJdOkbkuA/QEql/t2XgQGxncrcuMM7apw1+ud9E+uJmYusTsf7Ut6L2Px6B8QsHdlMcb91JYJZxGzUk/tFNNztVBBupE7MQ82wKGdTJ7/VE12EKUjLm7ngRE9AYd4cbt+wz7DH0eGrzIlF+V2now9v3jU+acjDYFfvKeptjfHJUPHgM404Rt0D3D4J5kdhYLpBl5u30EhyM5dsC0wFGZcv2kHZ9QYD40D1aePvd0e0iwvn6EmEEFobjBKFjdWGwf5B0fAeoMumJZrUsIUUlJ19CK1SuBKWYMwClbHy7dlX5JHoEIk2WrLHYy3FolPLwHRdhJy6dmjO/glnz27jVQ/kdQk1UEIYTy+4J/KoQS5MLFZGWs5D99sVElftF62m03Gf917Y2tdlx0m+B0nrRWLRP/6ZW3CDpD24KiIerldX9ao6aVCC1JtGVZCJxbTRPW54A/1QNeXrqsQFq+O5IzNcd4xZ3Y3NtlSel9JtB41GlkuZrurxszxS+bM/LdK9nxfciP5XevZM4wbAMV1GKDszSOxAIYys+Kykw8is2zEIb6YaYbd+XpcFb/MFSvAkCV/M1kt24K35hl3zD4M10G1Z9LLj1rKQksBaEbe0sSvK486EJTagDK1X7u/f0ObXs6Lg7ZA3ijnawTDU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Eg8Wo2B+JhfXLtdSN45FwOKXES7dvlMWuUp9oib5KLrthJzJtVCyojagHqdf?=
 =?us-ascii?Q?lUkBEzYQnmQ8M2bd1tu3+kT1paoCePU1Z8aMZUul98g6ZocCBCSywhiLcObL?=
 =?us-ascii?Q?VudENslo63zh1p36SftT/3G7+kJn7CYamasWRdV1Lf/bw2qvtFgcyyPSW4M2?=
 =?us-ascii?Q?+Q9+Up+X7KHrXnhYGyan+oeRZwGsx5mYGyX7w2iVnipv8NcfT/v+20+PYdr6?=
 =?us-ascii?Q?OFERsnVQpVVFakN5F6hBWwj9Sf1mdTZfp9KfPi7FknbZENGR+wh+MP1DbAE5?=
 =?us-ascii?Q?z30tnl0Z25QcvprqF/lsBQ8Z16dD9UHyLHYqpgjjKAySEjIVMoNgk6099udL?=
 =?us-ascii?Q?A9iOjaBXHIiAysIENuAinRaiS0N4eP+1MH/hk8VS5gSaaEZ2N2ndC8w7YTYh?=
 =?us-ascii?Q?uW81I83hiOX/gqhLhjrp+sg71DR/oo0o/iobzlFSbPw6/67XJu/byESP5S91?=
 =?us-ascii?Q?q7r8PaPKYygHnXPRbzHlgRrnQ/IIuFJxQoK3UXSs7SSEbjRRtp/5VrtB4vqm?=
 =?us-ascii?Q?tEK/VO0Rn0mt01flu+HIbSpsZ059rqI/7jAPoSkQ7xZIncCTqpscXcbPjXzL?=
 =?us-ascii?Q?EH/YMQDlo5pSXRVzce3b3qhuT28krEx1b4renSuUEuzLkRl6k61QU6p+y+9o?=
 =?us-ascii?Q?/h4z2UteQEU2MKnJZ0176HC19D3JHQNNkrGrU8f38NlTWQoOLh0o2nhBPDW7?=
 =?us-ascii?Q?fzMJUqLcd/ELhZJh+drVO6rGSqMUv54JN2ITNw1BugWBYz9pYUpM7iwOyJeI?=
 =?us-ascii?Q?syBzqtj+WW8nW8XLG68usYQ2jMp9kIMmocPDjv3cw605NM7y/2zHgtOZ/w9v?=
 =?us-ascii?Q?MBLesAV7smkJe0AnouMGupTK1pR+SA48WQpryqGRH8LMGKOKoVxQzb+089Nt?=
 =?us-ascii?Q?CkN96JyrFhKOPisNRl9DtVMghLQMLrqTbora6ieZyLV8ZRAiEGKTdSSG/eN/?=
 =?us-ascii?Q?Hcj8S7lGgB+RblbqGQR5bultSJTGjLq008qK4fMY5PIVc/b5a3ZWmTQM7FJb?=
 =?us-ascii?Q?YvmdNIEa6wp+EvI6kE++II5735NLoUJNKMmBTCA0ouK6WNkmC0Hsg+x1uIue?=
 =?us-ascii?Q?E5mh8roATZFGDk07kNKhWgKDdj67Ile9zTBidb8+3svBN8oN4BvGigp0MfjV?=
 =?us-ascii?Q?5zlTuuV91aa3cHpGgtdInjUNk5Qot0bi+9WCiozZJA4lhBDrYvSK9aYsJeip?=
 =?us-ascii?Q?ejlqgy/ih8EQV39nNg5csAM5KKpFF4bt9k1vAO1nrqxE05xBkJNLxnXQysJT?=
 =?us-ascii?Q?Fq5DufI4Xu/1QNLJYiwidVBOMZ0uPe6t8u+8D05ZyBXo1C2rlVlwjjo7Iucp?=
 =?us-ascii?Q?nKOMemYRaB459czXO51xPxY43TWgKTeeOS7/unoFmhNCMXq1FWCsiAJH0mbl?=
 =?us-ascii?Q?Wlu8ocXM0sKnNF1jU84llgZDVYyRXaZA5fdKF/+5ESyFr/mFcEl7QOYyhJ8P?=
 =?us-ascii?Q?A/9hwlnPCZvnORn2J13WAeKTb7DjMZ/FS3tsiTXRfgSFMAc5GqzremgPOwwK?=
 =?us-ascii?Q?czYddU+thBdQm8f1HClkErT4P6KiOsnwyYs8eUaMJ29JSgRS/SRUh4jxvkXk?=
 =?us-ascii?Q?lLDkDhCBaJq+fqkuqzuhvF4GwkPBuzZElsXhTczgjj1ULj5axjnWclyP1hXM?=
 =?us-ascii?Q?+7rE+rRRl2mQmtg2QiYkuz2uxyPyo36U5bJASDiKDm0X/cP+CapMy+90Uh2l?=
 =?us-ascii?Q?Q9niL4zM9ToUiKCvz1+5F4xsZpMvkUcu+mwYJXixWXB1PLxo?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 997bd2a4-f0ec-4812-48de-08df5f9ef440
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 20:14:01.8453
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NUuNo1NEMXgovYFTAxfK8EKdVuAvZ8bUUstbs8plHb43hYws+mRxc0OE6Wctqoc7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6481

On Mon, Dec 21, 2026 at 08:52:31PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 6:09 PM CET, Jason Gunthorpe wrote:
> > If you have narrowed the purpose to only be a helper to only fix fops,
> > I would call it exactly that (fops sync or something) and I'd look to
> > implement it using the negative atomic scheme kernfs uses and
> > generalize that existing code.
> 
> Maybe fops sync is a bit too specific, as there may also be subsystem callbacks
> that do not (directly) originate from fops. I'd rather name it after the
> synchronization point, which is unregister() of the class device.

Yes, but that's a broken subystem for not providing a 'sync'
unregister function. They exist surely, but do we want to encourage
the direction of drivers hacking around it vs having the subsystem do
unregister properly?

Jason
