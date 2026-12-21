Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797872968;
	b=F1HcOYLrZEkIb7PkB+KmTZBliox7NbaMA7fyip1JsCJ/2D6VTJrae8G0HqXWMoSHF9xM
	 tzUJwtDWo+1M65RFjBg8ORpYeZCCXkGy8zsJVGBiLHTmsq+Ga9P5bWi4NMh1Ay6Q0jSWZ
	 Epel1EJcsVgIr3dhFztny+0YWiXcZym2kOLeGHxG1JwJwFs8C7L/ZErpKwTzwkDXSvTwZ
	 PGBrIy5IaHEkTeoHOmgVWBu3DUepi7guzWCs63BhboozVvaPLy4trVi1L+MKt4tFvxIDH
	 HaS922EslYZfFvgAIU+PgW817MI6P7pvVCoXQWzRMUjhV1Qt0OmKWVlErdMI9aTU86w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872968;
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
	bh=3GJDsKJWnihcUnvC+HjhkE5GrxlxEkIvdR8SLg/QOC0=;
	b=bPc+iKDzUtMuEWYzULWVmFPy3XBRGHrXaHXEO/+mqIGHfVqp4sUhl8+NYNA7JMvdg026
	 jjgoIl6aG6/Qeeg91DzfYGFJabj9UYzpMI9Y59z63YrT2PBO1OkQAdyiFvWy6CizE0bK3
	 r4wN1aHYiIZdWRe70iOzNjk6D9UHtA1WrjywaARy85t0BoWQ9T/0bEms4c37QiYc8GSQM
	 ncaHFGMc/hLPbU7g2BzA1owc76UEUx1qfr5JZ7X+4MHx8pVHAw/yEMT60t7XSM0EBQ/3S
	 KVP7ZVteZfmUR1rhzwYFDc56cNq00oJPbEYn6MYI8NWlQFyQiPyOTSIoMH0CzaGN0ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FEGL3xQM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.23
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010023.outbound.protection.outlook.com [52.101.201.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C706606A330
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 17:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C706606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FEGL3xQM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MG0Fjq/QrpCMxhpaDa/5dbnmtlhASfW6BLCLhAbJ3gN8rGhTt52chCDLn0EsEWHDm4UcXjtMI/93joiSHm5zvI1h+NjojZNuy7PIlpjhofDZk29+TlvYe+lvUy8JfSPXJNY439HpPp6gwl+iCsMLp+9wOMMnpyRhES5jnJjPingSlHir2nksDlBqmGFbaGKOKNHmnAz9sYUnSXTQYgd6I51ekDj6Pv3ngoBgOXCf4qeRd6+tDVeFnYBzC+y1Eu6odN6Pp95+xIp9hxosb/Arj7RqKpBNiW9OmuGZvvpTcA/d2l9u+IjI582AlSzkcC+iiytZfKN90bC6mGFu2DJZAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3GJDsKJWnihcUnvC+HjhkE5GrxlxEkIvdR8SLg/QOC0=;
 b=HobCgZpLcyvNJnOcwkJrg/p8OKU2lqsD20cHmcYjDWm5IgxCZIlkFd5QiT/MoFdjQzMxppP93WLR7FiUnZnOubBFAzbgSxp7R4UlAMC3V7MGWIUKfkz8tEaRcDgAOqlEiF8LLW/ttUoAJFLnfVxvTB0D4X2sIvZB+1SkXGvy2x4qkMD2R5Ojy0n0O5wsd4Q4GOW5wkIBCSbncRXVGCV/EPiZo3pHFV35ABo/8p1orxLgCLVQGNbeg56sI/FaAWrMLkWSYb7XXD4UTz1PEAPH3VMzCedwwC4tqw/dgIIv+jFK1raB9JmYjYe50qhQk3BPTsGmRmazkJrmDQRDhMPnAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3GJDsKJWnihcUnvC+HjhkE5GrxlxEkIvdR8SLg/QOC0=;
 b=FEGL3xQMhm1R+8MGbHEe8YzEUUXLf6A8oPTLi7SU3R1Qm6rlHlKDPaQf0RLHXeehSATo9rzXtSFnkpUSgsIf8p+QcGUlMauxdbwqhSbqBVjFmA1D9NbrBsoKMXjkbD6JLW4/4wH8uRCeBObZMIpwcf/vqttJHxtOaOnOU9zCVIdjXgTqnn3BKP3UqIOENUXEU4WCPZ6oi+nzHY7VESi1RneOnHIuxPXGuUZoRTg/F3M7N5tQO0JzCWoDSNHGBLU5UhtpfbwrlBpOE5tHuYSI4i7W/nw2oGg+jmwsqrF10AMgBZ90bzvhVGFTABV3fUPJeQWhh7iwW3U0Isq+CEXG9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SA3PR12MB7784.namprd12.prod.outlook.com
 (2603:10b6:806:317::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 17:09:24 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:09:24 +0000
Date: Mon, 21 Dec 2026 13:09:23 -0400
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
Message-ID: <20261221170923.GG130723@nvidia.com>
References: <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
 <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
 <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
 <20261221145933.GB130723@nvidia.com>
 <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNQKLZW0FEC0.1PDDR4AUKJDUQ@kernel.org>
X-ClientProxiedBy: YT4PR01CA0123.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d5::26) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SA3PR12MB7784:EE_
X-MS-Office365-Filtering-Correlation-Id: 988f9a0b-4e21-4880-df6a-08df5f852970
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|5023799004|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1+8nBUSHB7En1HgXdQ8gf5wmIeOXh5PHrRx8+9CeWichQHzBrL267qK0RB7grCEjS1IqiMZqgSscvt7eRRGf8dkL5KlCmr3p7iVe3Gvs0xglACWiALsf5BHUglJm0OGGjBWufljK+yc/hNCUkLTZc9gJ6Vyc/osfmPrqd07vsI5XMTEUr3WwYhVMY9yR1jUxyg1nn4fi3rqWjARxn0TskCFavn8luWWjsctbJHuJmS71P4iBVBvblKXDhuT0Svuscl+gLINZtBXwCEpt6xqIe8ErKiXcc/FfpVpxg1s5zICy4DgevYwZ0PxG2VtjjvdiSxUAXO7hCSjINukHdj5tEp3MLLASQ8X+4YeYCIs9VPoUVrKFeWDKwWJKg7AXKKPztrNJmDX7oZJKFCp1lEJd9nuteNBvP2UXjuzjYuXt6iF3vCewFnkHSfkf88JzGTjC6XI36F8bMhU09Ksh22/3JOrFf6Pe6VH8RIEyqy3B4j2YCLX4zl76RbvBZ85+9XzUN0Wtq8SLxCAPsE60YsQbxE9U58HkImXHWxG4ouNFYth72m5uT5mcA9YtsL59/vSg14M16qqq6LvJw3CDGUyF4PG1QZhQVLZ+7mwu1sSWO2Ba/MN0YMMK1QRyVfYUd01Mv4zHcBXaSGTxOT7Xf0rHHb8ZkLBPy03IbG/TilrKAQk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?T714iLJtD3DVMvdLdobk0bZEk1QnvRY9YFbzadX4YpNsn090R2xczbrKrIw6?=
 =?us-ascii?Q?3epvTp3tInYPyLW1SxIcN6Ixy4XVGnDkPs0XusCtPBrz382IrHyWqcvmmbKt?=
 =?us-ascii?Q?yN2Hkt8/4K/x/FW7OefnjkjkklTJDwqNdQbHTNcV4sFaIWZAk3+SIQCsS3Hi?=
 =?us-ascii?Q?VAa0KtHkbTp8BZobHvhKSxwYax15FWfgZjfmdoCDiN1CZo4t8lAAVnZpi6GQ?=
 =?us-ascii?Q?EVXeUbeglBVeOH2i4opFf+G8ddIDwJbZUgDDtDulhIrHhg2lyfYyO4HphthC?=
 =?us-ascii?Q?gKB0via67M4F0NndMdC/hp7mjDnIeegiKq30TilzO+dWikwvySV8IRnWO6BL?=
 =?us-ascii?Q?Hht5pOAN4pJ77hMZfYxdRsQVnRwiHVSyE6B0MyIHSOAm/heoxc9QEACpaTj3?=
 =?us-ascii?Q?myc9VTAc5bJ3F88ucZK38ZIcVfXOcqxKXuLZJqPY2ZTfcmEBr5ZMoTH2hdEz?=
 =?us-ascii?Q?s7wVpNbja3OsYOHbPmLIYelxIGZr6Ujau+3kn+oHTP5g62T1MODM1ecJNSxd?=
 =?us-ascii?Q?dD7hKKQepVhsQ75XNKDzaaRkwZ7PY5sjYMRX5kn8799PliL9LthgQuT4nEri?=
 =?us-ascii?Q?rtn8/+3VYZgJnEuXwmp93RkZki/E86PgO0LJ40EN6jxRiLpEph5oyxHi5njW?=
 =?us-ascii?Q?yqTSTANuoPmB1b95JzrGC/5FVZaMtAIzPtmJUFIfogBVs33VV5gluDfxV5eK?=
 =?us-ascii?Q?H1rAD1TPV1Fo5uUC+0Cxc4GY2qn1oBy7wxQmEHbd/c3di0bO0iTrU4C3Vnso?=
 =?us-ascii?Q?LlN+MXYzc8DcWOElNTU6472D9ADJBaFnTddtnw9d6QbxDh8i7Lb6JVSU30Jz?=
 =?us-ascii?Q?UDB4kRbMTTXOsTRX2vfAC6ub2q4Pgyrj70vbc4TjIPJEGaNvMJLM2x7Sa733?=
 =?us-ascii?Q?HXAfSqp86+QUUH0bBbzVXZGrXA9Xk1pUByCqwfR0qnUMvjxSU6r0sRnPu5Ii?=
 =?us-ascii?Q?grv7VByPuCheiWrr3jTYslRQEwNE/jsfrYtOqOVV+THmYgXaifKj7NUApzEO?=
 =?us-ascii?Q?t0VwBT6Ad2rP/RgeYieiD2EMzQQtEOSRciQGNFWbs4qhx+RCBvB5ea8ReagX?=
 =?us-ascii?Q?a18OYwLdBrxnF5DcE9p+5Hz6J7OiL163r/2coqGe5I0q8uG2j1JKsdxMcVZZ?=
 =?us-ascii?Q?r8tZMvHFYX9OsLAeH4A9bkHK7gR5auPL8iVGqqLNelaHO5Mn54uoymnz9fzL?=
 =?us-ascii?Q?aGhA8YNIHf7VzDa9J7MNu3sABFhmc8+1yMXjv0NQfLjnahklTjsg/Vpgph4H?=
 =?us-ascii?Q?UfdQM6q19GIKxOgpAsdzzn/LMWbV/wRfoktIg3l30cNeRyZMMmGMgsZP2gb4?=
 =?us-ascii?Q?EELHc+8QGxCrAcm2Ghcm3bOHveIUS3GJEuFJq0OXXHKITca7szOVLhns4QmN?=
 =?us-ascii?Q?R9VsHIul6PJQcL2taj0Tbx/+V1YoBtVc8jEXucbNCc5hDaYNozdzcapXNMJi?=
 =?us-ascii?Q?eG7i4g4VJG6zzhAXxqFWf95H/Fj2wxtJ4kcfIeRw+XOm6g5auK3ILxAuovYp?=
 =?us-ascii?Q?7yCWOaeNdZaagdv9qH7JZcjZLTj+6A3RMDbREw/s8z5uawb+HFZtiVKrX1Zx?=
 =?us-ascii?Q?4EbNKaXjf9a0USJD3scz9oHRJTl2PIxTvXVyn1Rh1gAQTYWnLKltGFZJp0nU?=
 =?us-ascii?Q?k5uvsxHR4dl1gUjhFCbKh6alosnkjAvbNw1HPOi18M2w3npnevXPzqdiybom?=
 =?us-ascii?Q?jKB+kqcRZucDdJj+Tm5QZwSy/G6vsckEDOchJuMD+hrfuJTJ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 988f9a0b-4e21-4880-df6a-08df5f852970
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 17:09:24.1526
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wRK9QENXhlHhYrgZTCQSfvp/E665POe8N63/oCOUZtgJ/uCnrs2Ah6eyQ176U/Dg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7784

On Mon, Dec 21, 2026 at 06:01:38PM +0100, Danilo Krummrich wrote:
> > This is my fear, the mechanism and marketing encourage people to just
> > use this *everywhere* without any thought to what they are even
> > doing.
> 
> I also said that if we are concerned about the name calling for abuse for
> individual resources, we can rename it to something that more specifically
> points at synchronizing cdev fops in class device implementations.

If you have narrowed the purpose to only be a helper to only fix fops,
I would call it exactly that (fops sync or something) and I'd look to
implement it using the negative atomic scheme kernfs uses and
generalize that existing code.

The few places that need SRCU for performance can open code it, it
isn't difficult..

Jason
