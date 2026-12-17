Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797472744;
	b=5ohp2y3ftvZchFgbx3BaPTgvHjfKUc6okIqPYqkdkIvG25jI2S+IetawYMCtNAau83/4
	 sFXSZOCNAcj7+rdSZh2Eud08VU3a4bLCcsyqOV4eVmYHh31YgZGXecfYLAdqevTvlxey8
	 LJWwzau36DLW2AtRPZT5oXkX236FvbzbX/SLUh1jWtxQ7/mxW7Rv6FAvH+EYiwxmx5wBN
	 xAiQFpcwYa/kc/sDTYR74IoDTNUSDsxTRO6T4J1HRIiIEwKZV/qKg9TByWlNWdqtFIXGw
	 1j0e2HHHmNMXwj9B/QRGeFvNQvy/XRRVtlAZMwqr2QnngrIdCmJwpB3YXh3ZyDTAYzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472744;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=5VgNupP/RC9FBrqfNDVyOMBXudpxDLttuy5LFJ26pac=;
	b=VJC+XvW34OVsiiVq+kDN6LS3/qsevkIr76rV4nBnZ4MbU07xJN/NNKRqekveduts1JHI
	 Sq43iLEC6jYp5zKgakhCOIFpxwJZeE+sJ3cZB1cbMatQ8d3RwH+djNoSnhdwunHxNtlLb
	 2GBzaHtCGGzCHW0JuwPbEjASj76GJPkiDgxopTpEh1XrLzijtaaxWtBAzIRnJWwgghtSh
	 +FrhIrMgatqnYBbhY0dTV+U1dM2kXFQ6JCwNQm4kyb8RhhdfPEggoB4ABtj1MBSbMcK2I
	 6i+BXueQaFpAuAcemn583pkqhdIi49148+pglbsnpeD+zxqNMIKlXXJ+VzPtzKWqmQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KXDAya7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013019.outbound.protection.outlook.com [40.107.159.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E58D606A320
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E58D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KXDAya7U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QQDb0CFsMfhYGVxyntaqkCZ518jLtznAKztJ+DKxUgDwcCrBGhYXre5rViqT2iKQqFEk5t1WAfvrNTxnj3ErTVzgEkA7p2mH3B39AsxuFlt8zn84DsoCVo41s0ZDtecg+FqCNWOCyo8AaJkM+c+yo3C1T0s/X03DJAqz2JcxUZ1DqJhqPOuYgAPzDHXQ8xR6Rx+sva066i5evl37Rv8vL0iLSLtr4/BNmUYvC/yA+h79HWdv1kJEKYcVO9EnH6hbUrX0dd1kUXtDgI+K5D/Qd9rCpTAEd1wPyTeA+RQ6bqdmW/GHvy6vlsi9FAyG1wcSbr4v+tkMcYQVYXBAdAvcvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5VgNupP/RC9FBrqfNDVyOMBXudpxDLttuy5LFJ26pac=;
 b=XtABDLR9WT3+xYicBQUagmE+xEVRunAYwr7/I002sRh87D/ZFmUizk0/JQfSNKL6snVY2p/dmNrvPXE30hY88rh98w68BjnqV8B3n3+2hFZGFF5+h7NaGiRVNO4PFXGAWMX5tDuTJifQRDCK8BmlSb+AK7jxbMfykivE2aq6rWd4AcqJNuAPIGAgN8PsOtox5Vv2Zh6Th41eTiIiRU/ycNUR0rqcvsb034lL2NGI0unKGYgVz/RfmYY65K3x3uXA5nDLO8FIXv5L1MQhiTa9NENsx/cFhzbo/190JVqf2aM2fDPbYIulShD2odbJFjffvzMUDdCHckej1/znGLGl1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5VgNupP/RC9FBrqfNDVyOMBXudpxDLttuy5LFJ26pac=;
 b=KXDAya7UVYGme8ZTD2uMm+AT2sUcMpapBV3JpEujTuPF8qDjOpaJqtifxyX7rVgU8rvwhrPOYxOZdSGdh735fZQJAm1DTX5U0Hbc/wLM+FkqmmWOuHP8JXbzmar6t/XUk1/Xju8hyjC4DGqwVCAI2XvvWFgefmJfqAu1cS5kwq4zhJaZkHTPzp3dYI6bP0vHaJTI2vecM11xDIvweft4B2i70MMw40gUEo37N5ODEPJ5tqYt9IfYk4YaMmfmP1t72bnDjp1/biUR+Gc5QNMV5QDAvefqQgygzXP7v9OVTXnb/hV4KUmUwJ8Rcnmclpf+c/zwg4rSbvP9xPaKkPkDEQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DBBPR04MB7723.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 01:59:00 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 01:58:59 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Subject: [PATCH 0/4] regmap: simplify error handling and add a reviewer
Date: Thu, 17 Dec 2026 09:55:12 +0800
Message-Id: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAFBI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3aLU9NzEAt3czOJk3dQ0M+NkEyNDM0OTVCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBzLR+SbwAAAA==
X-Change-ID: 20261217-regmap-misc-ef63c421614e
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2PR02CA0124.apcprd02.prod.outlook.com
 (2603:1096:4:188::9) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DBBPR04MB7723:EE_
X-MS-PublicTrafficType: Email
client-request-id: d715422a-e057-4680-96ba-2922d97b270f
request-id: 5ee57a04-f133-4439-9074-08df5be15128
X-MS-Office365-Filtering-Correlation-Id: 5ee57a04-f133-4439-9074-08df5be15128
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|376014|1800799024|366016|18002099003|10067099003|261028144727099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	sT1ALrf9B1EZ8V1MCjZqHs3TUHTJOUuZxBcFcbnqgNhhZGOi5ycdx0T8TyrXzxAlI5aNbswOc2LXuHofDU7E5NjWnW5HZIls0ohWRJIbJ0+UBt+kWbOwH6/kr1E/M9dlR7CSW+9PVGhRPW85SLYXF/g72Xf5dHorIyJ8aFp6BDtGOTrDE6e5qj1P/wjZv0MoXwzHDwLUo//q4/85NxMWLRjDvOhAhy1h6yQZHTZhrTb7xn+eq5e1uXgyoJ24Dox4iCTIUOQQmX9/yNbkwDcm28znyf6Ym6ELgPxVNfk9MXkDUickBiFl8cYtUP7nBKkPifhV/QxlsRjMPkWOFVwOFTN7wafcUsvUiDD5wPN64WvYvHU90m3lPccijGKfWYWqhHuXyRF/oVqXj4FaMInfsf8Z49Xovd515likjB+Y+3ndxbUtN08p3TUiR+X4QLVITQQxkt2HZ4mGPY9ONC8yDf0O50lATlP9QARffWLUgztP6lq3SamYyfdSwCORQVtWTdVdKBn03UqML0IyE4JbPIHjyG2AnB68ejVHXpgYYDsCEeo1IieM2a4LRbQDHX016WlfwZJlxkoXxozgNxNt5wvNOCTWtNJR0RpxHhFzh6A1ZBXkBQiCsicP6g8UH2GS7ItQddkH9mdtELnVHQGrGLnRLWvzMP7ejFGeM0Mzl7M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(376014)(1800799024)(366016)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R3BYYUxtaGZEOUQ5K01pMFl6TVYyeU4xMnRkT20wY2tCRGZZRHhIWmlBa2c3?=
 =?utf-8?B?MmZGUVlLZlhWNk9ZNTYyM1MrbnNiK2JBZFVTc1YxVHA4TlVKRG1sUTZsU2N6?=
 =?utf-8?B?RUhDVWlxRmJNYi84SG10ajMvY2hZc3lmTjJKRGxoYlNWdWkzNGR3VFM5WXpt?=
 =?utf-8?B?VVU3NC9yc3R2UGJXQjRoWHdjbnd4SGNSeHg1UDBBdEQvOTRkVnJYZkxWKzlB?=
 =?utf-8?B?RjdRY2hZbzJoaW9BWlloUU9EVVROb0tVRkhPU1J0bTg1ZUxzUlBoUlZnMEcw?=
 =?utf-8?B?UFJESE9KRkFrMDhuamJML290Mk5ybVVHWUhyZHIwZGdnYVkxYXZRTUZIQlli?=
 =?utf-8?B?ZVk2UWNlUWNsdUtWL1NQVXpNN1p0dzg0QkJzNy80NTg0Y3FJQXdCUDREbHlh?=
 =?utf-8?B?cEduenFBZDI3dnUwdlRIb1h5TTRzUldoLzFmeFZTTUxXVzZNQW05c3d1UFAz?=
 =?utf-8?B?bzl6M2g1bVVXWFhrekZkaXdHVFpjMG5zYkxRTnFlK1VueTdzWnJSdG5uOTlI?=
 =?utf-8?B?WERaU1orTXRSZ3hwL1c2NysrVGtPVFdJN3BVdy9VYXNiL0Z6dnl3VzJpQVhS?=
 =?utf-8?B?bmZaK3NmM3hqUzFzU3BBRnZ6MTcwWXRTNXRqSnlESGg5eXZOcWR1VTh0KzBD?=
 =?utf-8?B?enI3UGpmK2ZsU0dWQ3dCN1ZjeklYREZiSFRSRTI4bVFLL3VIOFFHazM0Tmxh?=
 =?utf-8?B?ZjcrSlFDU0RtWnVzMFRObFdPUHQ1eThiVlpnRzdFTnRvN2FaUjRGdlhPZENy?=
 =?utf-8?B?enNoRXhpckpDWkZVbmxyYXJMR1JPdVFTZDZmNVNmMHNHenJDaXhmWUhGWmQy?=
 =?utf-8?B?NFNSUi81Wlg4VFdCcjJDVmV4Z3BZbkxKVno1WStGMTV1T1NWTDZXTnZBL3k4?=
 =?utf-8?B?N09sRVRoYWwzNHdZWEVxbFRGRmhVTW9wRWR5aGZtaWdOakRyZkdqZ0dIZnNw?=
 =?utf-8?B?dmkwWFI5Z0RGdFpKUnlQc01keURHdS8yaFNvcWI2VkxLVzUrWlp0RnRZVERV?=
 =?utf-8?B?N0dCRE5Ddm5yVVNObGJQNmNCYzR1REJVYjlMZExtSVAwUkdqbkxnUjBUb0My?=
 =?utf-8?B?UU5leVZUNm5CQzhvWEZZeElNbVlUTGRBc0REeGhjVkdJTmUya21YK09ieTJT?=
 =?utf-8?B?dG5INWR0U2t0YU4vUlQrOXRNd01BUGU3TXI5cjNHWDdubWwxYVNIckoxWG5s?=
 =?utf-8?B?SnZTZXRXT1hma0VITmFBeUVabDc0M2xURXdndnpjVVY0cVRmTzNFZEZGUjJp?=
 =?utf-8?B?d21mWUdHbXJISldRc0lwSTBSbGRqNHNkei8rNmhZT09iRURMQ3M1R1FPaUNm?=
 =?utf-8?B?ZGY4cCs3bjMvNUdxVG5sRmNUQjVBZUJJOTZFNVE1QXpZZFNQMEtTc1Vzekpz?=
 =?utf-8?B?cjBzM2JaRC8ycWNJMGtjOEY3SjRCSlNSeDZyeFQ5Szdjb1dKeVdHM3BwZUFI?=
 =?utf-8?B?ZWR5cm1WUjNTVHhwdEY4dm84dXplVmdRQW1sd3J3SFBUeHhpU0FQcVBiRWdX?=
 =?utf-8?B?Ry9SOEJNY0ZUMGZ6UHhjWFpRZjBsRkZLdkRNOW9pWW0zVlJaNDZEdG1oOE5T?=
 =?utf-8?B?RTZqVTUvL0wxc0dxK0ZST25oSStYaGlUcXZyZXh1WXcra2RJUEdhVkF0ZFRh?=
 =?utf-8?B?WG1IOWN1RnZXbkxCUFRUK1U0Nk5WRTQzbG9qaTMrVmRDc0txOGM1YXYySmJT?=
 =?utf-8?B?bXhJcnJReEY2SXRsanpaL1JkVllhNDdOOWNtbWNXRE00elB1aHFWY2ZrZ09C?=
 =?utf-8?B?Q3VjRUJNMC8rY3dwdHZGQlRWV1lzVlc4SDBobnVqaUtzL2lqTEdCWDFSaStl?=
 =?utf-8?B?dWo5VDBFNHNkcy9vZ2dGREdqU3BiS3FBakI0dWo0N3ZtRUNYU0pEZVlEWW5p?=
 =?utf-8?B?OTVnOTJXUVhnOW9vM2NkazNKTXo5QVErWHl1SDlFZnF6ZVN0cmQvMEwxT0o0?=
 =?utf-8?B?K2hXa3E4ckxYdWVvK3VqUnpja1crQ3ZPQ29ya2J1eUdHRDRWMEJXejFKR3lU?=
 =?utf-8?B?QkxTMkNuVkM2TjYyWVFEcDM3R1FxL01SZVpmc0J1UUNqNldDQm9qeUZQTmlG?=
 =?utf-8?B?aTNORG1kR3F0K280b3ZMZll1V0NKZ0JmbjRIN2I1T2xHb0VJeWtrbzRRK0w4?=
 =?utf-8?B?MnFwVkZqWFdKZ2hRZFgvYm1sM2JkVTRMWVZ2WHpxb2NjeWFZS2h4UWtqbWlV?=
 =?utf-8?B?NTBrYVdENENzL21BN21vRkpyUG92dzZpeVZZSmgwYzJyTmpoaHY5bjA2akk3?=
 =?utf-8?B?RFBHa2k3TG9JZnZ5TWFTbm5qZHlEVlhOdHNxakdMK3VMK2pyOEVCNWdTaTRp?=
 =?utf-8?B?S0JwY1o0UktqUXc5K1IrMWVaM3BKdWQyQjQzVFVTd2sxZS9qbzMyYklvQ2t6?=
 =?utf-8?Q?z1Q/in6o7aPHhY50PGE41qQ+xcAA5zBeoVd6w?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ee57a04-f133-4439-9074-08df5be15128
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:58:59.8645
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ndz/U+GwBfEPXxF6ijviLhJYC4AeQDHKrXMbXWf9LpPAwlZBMabO7l6xRagV+RgJdeED01IvGgrtJO2U6f2zHsUDM+JApjxeCiiZ6lPiuPb+9wbZAt+br0Y/GkQm7tqO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7723

The first three patches simplify error handling without changing
behavior. Use scope-based cleanup for the MMIO context and share the
IRQ chip data release helper between setup failure and teardown.
Return SPMI transfer errors directly instead of jumping to a common
return label.

The last patch adds me as a regmap reviewer so I can continue reviewing
patches to the core and its bus backends.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Peng Fan (4):
      regmap: mmio: use cleanup API to simplify code
      regmap: spmi: drop unnecessary goto
      regmap: irq: use cleanup API to simplify error handling
      MAINTAINERS: add myself as a regmap reviewer

 MAINTAINERS                       |   1 +
 drivers/base/regmap/regmap-irq.c  | 152 +++++++++++++++++++-------------------
 drivers/base/regmap/regmap-mmio.c |  23 ++----
 drivers/base/regmap/regmap-spmi.c |  27 +++----
 4 files changed, 94 insertions(+), 109 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261217-regmap-misc-ef63c421614e

Best regards,
--  
Peng Fan <peng.fan@nxp.com>

