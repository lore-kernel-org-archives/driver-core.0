Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797865180;
	b=Vf1oXWRC+p5XoJQ5ZTe4/JPk60RcJIfJ7yh2WWhQpDHVYIhlhKIr9sG2pc7GnjoJ9Fv2
	 3Yu1CZ6VeT8LJMxht7bWZyo/dElNyp87t2QtWRQ19XjXBoiHP997DuRZTUXHgAQ/+GZfI
	 17DhuLrPPfwrz8XZlbabIeusCuIMId+mo2MAabjAMgSoAIbd77v0c/5Bb+tjafIkMjuQj
	 LqoqbQstliJH2YTfWHdjMCRbn0WcMj9ahtns41kAfjepUhYgUvmty+JJ9WWoDEoHqXfSY
	 55OCXXcXPXp2uR7MqRHT+o/T60CadIF/q6upW4VNc/ucTBCEE1cSERJVjIjBiXYupNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865180;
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
	bh=WlOzOG5WbUL4ISkyu+/12qw+wl2bT5ed7LP0OHP7yNM=;
	b=IJS/5G6BSiW5+TjDeSTwKNOt1Hmbnib9x77iNsXOsZp92zqHe0ie4Ok2yOmtReAtt2DI
	 sc/ykH0JJjfKRkr0521cvFPYAokWCVGhvFhxUaI0gO0IdQC7MMl5aK7aiSApCfc0kJuf8
	 9eHnshmpI6fHVVYtA3bSwKdCy7NjxcYz+1Q1mWFbeSyPQRrKgV6Dg7H59e8aGWVrldr6l
	 rM1EiFh7QW4Qcu1ofZuOd29f4DnXawZNczQraH1j3uwSNhEzQFdkGi6IOfmiHkVbhoMeO
	 3bsQvKgF8M/k1ZgeZroOEp7e12Hv30Ao6fABYfdd9RlNvz81Cgy0y9nEaMLz5vIQK5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DoT5MR8H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013032.outbound.protection.outlook.com [40.93.196.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A622606A336
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 14:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A622606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DoT5MR8H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jKXLmHRrEsA0FQ9DjHSMERakUmabxiEkauhpMRTjAAHg0Uap1V59fknHOMv8Jh77aq9GIIgQVPRzo5jJepad2otaQKu2tZuuZSqMbdQj/QT35hrVSVotxDoaslxNuAkeYOYXKNXKwOn98OIuPHWe4dE18eqJzHjCiS/ntuXoNv/UM7xfDgPk1ZGmtLNHWSOfJeOBZabsOiyEXDPNxrk96eA8YYwongud3tiJA65Nr5irTc1Lrv5N3rByylqTLJJspz7khUi4I8dQJ/Gj4ioGsYQ07rbMnDiufHNOMvMjzhgoxqJmzk0Xy/BB5B9xWYnRKRJaC7MbUcnn6srDdl+RtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WlOzOG5WbUL4ISkyu+/12qw+wl2bT5ed7LP0OHP7yNM=;
 b=W16NPZqCREYrKqvWstOFj2k6X1bFBmTeiFIM/C8IJ6BlSqAgtxNZgsUHGm9TtVd99pkUxJyq2t5NY1Nc5KHoB2bqcE/4XT9C72XUHsiHWd3GPIW/FZZOXtxzuDAdzkE0wUsNg26R4xaRtW+P8ERbgrPNr2LFBCxbYdbtC3FF3YsJJF+cr6S+nM63zaCSC3vzNClNXzRcm96QskReqSjkIXo0TlpZd7fJ7jL3k8sysCrBvLbIW4MbAoWNu//Fd7IJJAgsOEkYfABrzxrVw/vBsBmzswo2m6O33KDVRPAdKUZh9cMtBAHtMiUnTabwCdYkHaJ43XOcHXKYHsc3ikpELw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WlOzOG5WbUL4ISkyu+/12qw+wl2bT5ed7LP0OHP7yNM=;
 b=DoT5MR8HCYUfv86Jgey9j5KLTXRYB6bLRJPVDztqlsV28hCkDSRuTz/Q+xpZQ48UQZCtAA7Q+1sf1mLt3goxzFSGAbxo4BBX2ceWiU4RxdsJxigYURdvRQCEiwQK1Udz7DTDi/7pqSu/NsDy7/UO5zR2Tv+KRu6tuInj4o4zR8cbkUIAFI8aBDuuVcxTOfjzmJ5tklcq7wd5wAXZbPfrGJSWXTWNtjxSmCkVxNP+mybj8mdOlRPfZ7Dgyl8/WG0OEoDvY3menGDRoF+Lo9jRnHgDUhlr9oBiKynEcWDLYAfXS+L5ObW7u4SAmdV90Vzm4vfKBu/Mu9L8oUachbmjww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB7711.namprd12.prod.outlook.com
 (2603:10b6:208:421::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:59:34 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:59:34 +0000
Date: Mon, 21 Dec 2026 10:59:33 -0400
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
Message-ID: <20261221145933.GB130723@nvidia.com>
References: <ayKqpChUiPuq5_1e@tzungbi-laptop>
 <DNM9S9NYFSBN.2ALO7TK2649QK@kernel.org>
 <ayK4mBvTmt5VJJNs@hovoldconsulting.com>
 <DNMBHA09SS7T.1X578I917BUGP@kernel.org>
 <ayOc2m3w74jJvnFE@hovoldconsulting.com>
 <DNN07AYM4ISL.2ME3GHN3LGTOC@kernel.org>
 <ayVBwFveJMcD--Ws@hovoldconsulting.com>
 <DNNYGXWNF2Z9.37L3UHLZ3NIUC@kernel.org>
 <ayVXqi8FBOhq6OvB@hovoldconsulting.com>
 <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNO0J0IX2G5W.186F5CEEXNFS7@kernel.org>
X-ClientProxiedBy: YT4PR01CA0408.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:108::13) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB7711:EE_
X-MS-Office365-Filtering-Correlation-Id: ed5e2110-48ec-4464-4684-08df5f730689
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|5023799004|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vgP/lIhCknGn/Gdaxu9SvjcOErf534mvXU1CLOH76MNSYvenuxIbztPUgifYwnvYCu9OR0NTDmqOGmuot/eiVO5yCd4U0IiRf3d9NhEfF8PehyzGECXFSPQHSEKYE2Isk+9IE6pApfCepscZoELCca8KArBFTR7z2QUfufmdabBA9BFH7XJowhN93bW6EwvEFuJO8HBTvr5G7iXW9mHEcA6s1TE0vBX0cS1Z5k5Qsqa5ummJ1ZFn88kQ4tZttUPkv/Lz5kNARAKP3YGYnVW0wTTSnkN0YB9BbGhJ45dAc2ZmPg4ghWh3VGvgxn1zk54KSTv3yIDIfBWg6EmkK2TZNzRvKLPn0VrVNbJXaPpT4NA6KvrfQ44IS+OwzMAtf2mwhb/EQ7buSH3UKnVNipu4XWO6SbwEs9euZFN0g0TIp4KHheQkX6M2Q6ay6QwKEiQ5HlCAjm9ISxSCJ62ePGL0sECg+JOZJYm02MvhFSOiivCLdLS6PR+cQBcOgYJBkhcZTzxGol5QLld4b9uTefBzDEwxT31U06k7+nPD7V74UqGRzp1XcyGwtUB5Nm2qnt8IGzDJti8Xx793kaaFZYDvcsxcVQ9K1C81c5QTBpOQBBElciw9Am/79EZfXzaiLDHqg8BrKTNEMHmLXjammzclI8SaNePJyEkS64QRM8zWOUI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?45iC27WJSx+2/GrvyYK2ecwsyaOjJKtMTfJgzI/OqTD6vNVJkTRw8KqExpCP?=
 =?us-ascii?Q?si9Cs7LpAbhxkPdASnr57Wg/9ZaDB+/QxSrl5UQt/5sKANoknwY5zu/KWaeY?=
 =?us-ascii?Q?RGRfY/CyG+8c2Ww1TjC2uUio4rL4E2BSJUPxfdfhxtV0CW7JiiQKVSww4dl3?=
 =?us-ascii?Q?+GbuhrejzLjas5sftTJKRut9nerQyrxjXMjIXpfxr4843cmjIiXr+JhZjgga?=
 =?us-ascii?Q?ITtJ2igewrRl0OECGjtYAlF7As9Qs8W11TZrspuLO2fqs8j4AUIrpuWiQu3S?=
 =?us-ascii?Q?dB5er3ErV8nGoy+7TEnIQQyhyTuJqHmOFSPzj4vjF64ijkkBh8puHOGSXE6H?=
 =?us-ascii?Q?dlqPkxfMgF6w+74NwoQV75g0Xd4sKpMUiDB1ns/PHrKsz/0l8KB1GlWGzg7R?=
 =?us-ascii?Q?Q68wE4UCOD9iL7Gya1kOSXct6/oMmBB/bOK8DngPRhO2/Quh0E37uxjogis6?=
 =?us-ascii?Q?0U27/lirNGbGQNdrWjRZRjKRhGHyEhylF8Ji55eYpHRDEEcBvI6QkM/4Wjao?=
 =?us-ascii?Q?mQIiNfy9cktoOgnLWA7DvJyG5bLU5UebGp20+/3Secfg7XA1jQenvugJVXWY?=
 =?us-ascii?Q?+I8wR9wJ7bAqk25YAiu8yV8Zajs5VwFeDUGX0li2k7LOQMes0Yev0ImYeJ1A?=
 =?us-ascii?Q?dHN1AgN3pEyfdFUF6INukI+sWqSvr/u/5c5i0Es6Zhj8Lmd3oSEJOz4Ttl9X?=
 =?us-ascii?Q?21ErYaM0oZGi5WkWTw7Y8eU7GVKbH11lcKCHWm4+CgjkCrLYEqD7N6nAEp+Q?=
 =?us-ascii?Q?tsUErsRVteewulWqcEKCCI0/8nFH3yEtADBdVjj2P45scRJR7pfv8v7IZt7k?=
 =?us-ascii?Q?d5TKbYlbR2MbBSs5e7RBCmSUL1WAa+tOjIYXKuvEvmU6o8UXLbIwsYtNqvsi?=
 =?us-ascii?Q?WevQ0rWWjKI1/8GJMcc4xbZqrynyOPFdM2erTJDkP9ETUes8bvOrscezmb38?=
 =?us-ascii?Q?RrDZx6R1ebJltQvMNhtVgprTnRwVkCDuVhLbZtnXHuUTG5kJBI9kFi4hYIhr?=
 =?us-ascii?Q?akCv+W3BO67SrBf2jps2H+uYYGB5gA4MWAvEp0UJxU635xvglbdG+WzhcnA4?=
 =?us-ascii?Q?yZxcJhuCYE9cxHjmY/9LNw4qK/N2amabjzISMwZIDljrI0kO2Ek15HqzEu+R?=
 =?us-ascii?Q?48vp7BvUjtJlkOTzW0W0Wj4eY0dZtljTZcui9a4PqaTVQCChiaNQtNdYcbfn?=
 =?us-ascii?Q?USWX7Ozet0euBoAaSpE4lJGtjDtKGjljUliLjJcwwkyg+migsdSElCg2tJcg?=
 =?us-ascii?Q?KVH/QT2SoNDgqSu4WqvhkRhSNv5h83ABZoIOAaRzWqC7lLRhNPp461bX6vrB?=
 =?us-ascii?Q?xmd4iUDlh47HbCQm7sjSJlxl651j2PLTtwaIeYiH6R45QZxWkpQi1t/jCn2C?=
 =?us-ascii?Q?ZtipAcgIjbBYXpmueO0Hi++T8uKkByJ1pY43lxRH13TfoV//efboGba8EKhm?=
 =?us-ascii?Q?0jpxmEZ1vAt7usMeqJ54bnkCJSseBaMa4hIL+j/SufAWMLrrvrojK1H4Sf4d?=
 =?us-ascii?Q?Af9WFNKNQ0CILbRak5IZGOPbPJbxbolyFd+BEnwR9Y4P900kPl3PUGXPBQnA?=
 =?us-ascii?Q?bJ8bGpFde0pKRcbLuSkFGA2/mRqxlXmcuf1S4rU9u2ejdXcqgEThANlFz86l?=
 =?us-ascii?Q?DIft2tveUVImVEpoeOeDDjS15KTJgHPv0qyy5XwZTziz0L/Vt1HElqPVrl8T?=
 =?us-ascii?Q?tppeLOWIQjKrHQsg6pCBOxWnjvES88j6VYmjnbZh11p1rTU9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed5e2110-48ec-4464-4684-08df5f730689
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:59:34.6568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zjqE5Zw98FojOSBlF7seH+CInsOIUfCkq+dp0h7fN4RMJK/BNiolZlVrVckNEdw2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7711

On Fri, Dec 18, 2026 at 05:52:03PM +0100, Danilo Krummrich wrote:
> > It sure seems to have been driven by that (gpio, reset) even if
> > revocable started out as a way to solve the chardev issue (for misc
> > devices because of an implementation detail with those).
> 
> I don't see how you get to this conclusion.  Anyway, my point is,
> the fact that subsystems need to implement this kind of
> synchronization doesn't go away regardless and is completely
> independent of sysfs unbind.

FWIW I still largely dislike this, we already have locks, and
cleanup.h even makes the locks basically as easy to use. I don't see
much positive value in wrappering locks like this.

Every series so far I looked at has included abuses of this mechanism.
Using it in places where driver bound is already guaranteed, or trying
to use it to make a spaghetti mess.

This is my fear, the mechanism and marketing encourage people to just
use this *everywhere* without any thought to what they are even
doing.

The cdev issue is not hard to deal with. The primary issue is people
are not aware of it. This is because 90% of a world a driver lives in
is guarenteed driver bound contexts already. That has been our locking
model for ever. The fs ops has always been a gap, people who know
about it correct it at right at the fops. sysfs, debugfs, etc all do
this for their users. So driver authors naturally just assume every
API they use is safe to work that way.

Creating a new abstraction isn't going to solve the awareness
issue. To really solve this we need a 'unregister sync' for cdevs and
other fops that the driver can use to establish a driver bound region
for their fops, like everything else a driver typically uses. Lacking
that it has to be open coded, but it is handful of lines and really
not a burden.

For the basic concept of data-bound revocable, I think you broadly
discovered with Rust that in a properly designed environment almost
everything is already in a driver-bound context already. The places
that aren't point to some other misdesign, like missing cdev locking
:(

Making the driver bound contexts clear in C, with assertions/etc would
be a nicer thing to work on than ignoring the concept and trying to
push data-bound revocable, then taking SRCU in places we already know
are drvier bound just to follow some idiomatic 'safe' pattern.

I also don't see any reason to rush this, nobody should be waiting for
it. Just code a lock in your cdevs like we have always done the past
20 years :(

Jason
