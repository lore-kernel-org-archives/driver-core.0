Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797472749;
	b=w+lqF7ExaJLO5jVoShcODD9atkgHLbcTAJmfifExpvXmVi/IQin9bY5h/ZB1oA4+OTzY
	 SltshkgwDg3gXRMyEKqqryjj10rUVtGsKwnZxhEZFj1PYHlxblUd/JDSktOsIwiJqwgCU
	 NHlF7ReZPhv0SSj8npWZhlf8kex8wYS7plYxp2+KXZCTUwj4ypzE/SPyp2hVl6GH5F9xz
	 1075xWNxd4W4hfFRSQwFc78dknudHCeRGulBqbWm8rvXn/v9SCjpRwgRBvbxzlzYMJtXE
	 dw2+DxtRv3vt0NsOT+HUXBnMTPgLr5JRrfojO7Ter8EuBhnLm3UJDVgWFK0qY8eqKTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472749;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=oHp5WHyMzUQIueiTjMWglW5liaLd2XY8NLXNxMih+5M=;
	b=c6aAK+vgW+qNHgeVdNS39CZzjE/eOP2SG9syfjc7Pj5N8ftQNj9wgWkarf6nPf/NLYw6
	 doNqrFehbcKH/wvknQP7XgvJ7nJ8PNKFqfIABFFUplVaPvZxZR5yPg4+/bT00uYyD1XQ5
	 Q9mvvzid1Te0KqYHE+Lt9ra0V5rrGY9fxAtH5MA9CtWSJr31HNtlCVTrtJfdMC45wDUSf
	 AOoGmsRv5/q0WzkbOUNhVD3JO7AybPbBrOlUaefYOtVIoxyQq+z+heSARCo7jThG3O1RW
	 RGvtkvnlxxqBwUnMTBg4Ch6+DXUkYHLP0JZW7F2Dee+CQBiJQAW7v3OapNKqxRyRmlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=u+CKvNuM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.24
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013024.outbound.protection.outlook.com [40.107.162.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96110606A326
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96110606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=u+CKvNuM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hThhR9gTuU2d5oEMOz0tA1hMX+XmmEQ75aMi++1oJD/kfSxetvWNqvEmEDyvkACe4t2CqtPWVa8ueMcfXBj7w5FMY9iz/vr7c0L0OidjonQIdy0ArhfisZj2o7qrLZKev9lT9e0vbPYvbDh+9lU66Xh1MdSCICEb0PmbFQFybINAfsKK7sG1kTwApuU4jitgsPRn60xTlUX1p/ELDetITN8D54EKrpIwQfnrvVtyWoc2+TR1mLS9t0+6F/CN1X9D+F9PLOb9MrKavEVShH1J0AAzWZt8z8+DoFKBbN8t0DhYMJlCtAf2wDm1+/Q1lQFVk+yfHdj6mr+Efu62ReObGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oHp5WHyMzUQIueiTjMWglW5liaLd2XY8NLXNxMih+5M=;
 b=Z/B5ldTaJRS5+V/wNcBewhWfM/51+TTkSvu114veXqLdzytgNxWYJHXyDgblyxbzCgcwpcgwz43Sfgr8VpmSUiFAhAYhBAH2WM+QSs5Mq2mKlYxm5ipfDIAifrLr3DanZpG/kE8MggkRroCJslcDOwfSFVc8c5BA53obWOkUPd3NSNTIdjiymThfB+yTF+Wf89gPIQzqZpqV91BcwM6Z2+3D6hrPYqoatmT29KiaaL+sEYw/KgQDOkReWOFBRl46W8ZWP0x6A9dtPDxFVqtvRBb5VQyBenO1ZYTUvy+J+sDMtqXVM2vzdKuDzlrbgj0wTBch3jk/3jpIjldEG6gOIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oHp5WHyMzUQIueiTjMWglW5liaLd2XY8NLXNxMih+5M=;
 b=u+CKvNuMBC8SkQtAcaZo7QOENYih/4gVIMlUG2QsZ8wsghrjaIxEJLRoIiS6di+hZFrfDpUvkHxo8Fs2SljR8aXIpMEkHsP8fqPAVEd4jjnBBOWVXRhKLzsDk1K4GlJNF0B3Z6RmhD8TXIASIsJ3L+GyV24Rlk7+hxOWADQGe8pSMB/lkiDMZdFizaVTQq3a52Y6VZs40PEsUR/w0+SnEAf/y9FYgz3SYpv/SKHH70dHxZO5ceg5YgY2DDFhNqBwF9pg0m6aeKW+/WOBvj6R1o2iWCkEcaSbaAqMC1reEfAJA26cAcnQM4ZvyhTq3XoQeASwsJbTNdHDccOBtcDlTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AMBPR04MB12568.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 01:59:05 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 01:59:05 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Thu, 17 Dec 2026 09:55:13 +0800
Subject: [PATCH 1/4] regmap: mmio: use cleanup API to simplify code
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-regmap-misc-v1-1-ed065201eee7@nxp.com>
References: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
In-Reply-To: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI3PR01CA0011.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::6) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AMBPR04MB12568:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4c1b515b-cc58-451c-b9e1-766e6ea6df8c
request-id: 6fb9a9eb-51d2-4fd5-bd2e-08df5be15462
X-MS-Office365-Filtering-Correlation-Id: 6fb9a9eb-51d2-4fd5-bd2e-08df5be15462
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|22082099003|18002099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qPuOgHMDCvZs5Z5NUeBsK4ikCy5JvDCtI6cvHyDnjH1r3tC1kSSOPrxnXj+Ts6w3bjn8q1CjVFXYuQy0ei3R2iDO9vrstgYkH9rxoANRbvgLdMGunr9EdiOOYodGKGNZ3xpIJCfjix+CvLyhwBWnOguLk2adxLAkXLeWdajVEx0zpPjnwVSzuIxxM6ygooNNbi/3HlpiB78s7SBoYGgwBH1PrfxVFg+SRC/3pjVuizffoZE32O/vCTnuVuQVK2iIifxEVgevkOPgNA3fnirdT2J7CR5PxbaSwXUF1mQSYQ8ptOmRiaf/0QjSvuo7tSvrwYMaTiHVDa+xTKb+sKlEUavx2c724raDAm7qIuf3lnCXUexaKQ4dwPGlweqoJ+M2IVvD8r9kN86bOLeapYv5uJrJXIBXIJiCJl9kqZYwcidt/KFqRLvlAHg7vp+f3dH+nZTDymtp3aeeABD+EEQqpvcRxMUHruid4Rip53pKu+yC/Irxxcy3hexfG8fUWuz040COB7CRa6ZX1qO/8MqjDsGz3Rn2VO3tdc1w3AZ7hwzgmRvjD/2fX2gibXx1kYZJ9YE6OxndZoe7qO1cM615siLma2d/dNi9YT0zScj1faqwvvftjUh2DOiGQn7a5OksHdJkjYn43pmi1ZKMCHqpBF+b60Cs2/3FbVa/F+tnln4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y1ZmTlZTUFhqSGxWNlNhdWp2U1ZSaWMramVrejI5T2dUM0JhdEFEak5INTZF?=
 =?utf-8?B?N0p1TmE5ZE9MTVh5NDR3T21JQXdxNnhDUE1ialFPVmNzcS9nSjU5Y1R1d29U?=
 =?utf-8?B?NlVIMWJQRTJNUDJWVWJwalR0OFdXSlVUS1BIZS9rU0xtRHdCMFBNRkZNd0Fr?=
 =?utf-8?B?dnRtZmFZL1p1SXo1aS9YSGNLWFN1RHhEWkpWdndQb1pXYUJvTWY0bW00dE44?=
 =?utf-8?B?WXZKbS9LejdSZFFzOW84OGh4dHZZTmREOGQ2eklFd3NaZFBMVnJJUUZPdTcy?=
 =?utf-8?B?YXh2cjNqQkVPR1k2c29vV0Y3SmRiTEdBUDhQaER2T01hMGZ1dTB6SFlQa0Nl?=
 =?utf-8?B?N1gwR1FZZW45MXVCbkhETXNzZ25HQjJQRFpIbUdLZ2FoVXdsSEo0WDFyQ3Br?=
 =?utf-8?B?Snk0NmtvL2FHMmhzRU5FZXYyV21MSUxLc3VGV2tXa3pyOHZYeDRyRkp4WEpi?=
 =?utf-8?B?eVI5VmplR1pRWWhaa09yTzJGNzMzVk95YTFCQmhvZ0hiUXl3S2lSTDcrL0h1?=
 =?utf-8?B?Qmk3TVJabHdxZlk5Z2V0V0hnb0tMV2YwZjR6cGhYT3NLNzZ3RUFyNEFZV2JJ?=
 =?utf-8?B?dHlEdm56RDJUL2UyTzZYM21JS3lVOG5FZy80SzJnNTJBZWxqMTlnRHprTDNo?=
 =?utf-8?B?b1h0QkJzWFVvdWdVWWxTZTRmNWdvOG5seE1uTkxLbGdvd2liNVlxejhpTW0r?=
 =?utf-8?B?amtXc296TDNnQmh1ckFGRkN1Rkh6R1A2dkYxQWFRbGl3NVBiME1XMndaR1RW?=
 =?utf-8?B?QVh1UHd4b2ZESnE0RlR6am1pYXQ5Z0VFdjluSUcyL0pNSW9lQ2dMQWo4bkZI?=
 =?utf-8?B?U3lQZFRHWlRaU2FXbW1NR096VnFvbHhyWm0ydUttUmJYdC9xdEZSeWJVL0tY?=
 =?utf-8?B?enJEWjdEL2lDcFQ5TWNhSmJVVUU4elorZGxOUUZJM0tQRWRMOTBJQnhXVHQ5?=
 =?utf-8?B?czg0YWpRQjd2cmg0YTVPVExYYnF3Qk9CQkQyYnF2aGxDVTUyc0RCYmFHZHlP?=
 =?utf-8?B?cXIyTlJRNFpiTkJZWTRjaEFxRnpob3lvZXhsNU1TWW0vK1MybmRxTUZqRng4?=
 =?utf-8?B?NVZjZHhjRkUvbTkrS0pxaEdHb0t0WnJiNmxXakxNOVNOWDNrWnZjMm1nbm1i?=
 =?utf-8?B?SkFZS3dUVmpNY0hFZkdMUmExWnJyMEZZdDBDVllWOHRqVDg1NDBTWXhhblF0?=
 =?utf-8?B?T1k2ZlZiWjkrYnQyVmhFR2wwUnRydmRjSm1pd1NFUm9Cb3RNS1o3eGEzNEVQ?=
 =?utf-8?B?V1JOMjQ0L0Vpa09zaDhnTEprZnhTemppK25UbW5DOVpYbS9aK0g5aFFVMEtD?=
 =?utf-8?B?UFlzZjRRUHdWL2FIK2tKaW5uOXA3OFl2RG9EcGllbGIrZVRyNU1aNDJ0d0pj?=
 =?utf-8?B?amlJRXhnRVRrTHhIejBJZ0lhQTNRcy9xYVV1MTZXT2tDWVBjUlZnNEpMZHpu?=
 =?utf-8?B?Z29wS251MlBOWlo3NDJlV3V1K01US2tYUmU3YkZGWWhVNzF4K1FLVWxzR1Nm?=
 =?utf-8?B?ZlJGQUZzTTBwdmhSNzRkYlpDNzF3MWIvZjhTTUZwa2ZOYUd6RHk3MlkyVEdB?=
 =?utf-8?B?ZlJQaFc5N2xPdXVmRUNSMkJWRWN0bWFMdHNpcjcwanlPSXZ2Y1VNc3I1SDk1?=
 =?utf-8?B?VzVaTjdWTUhxakxjODYxUDBHSkNTQ2Y1QVZlODgzcU5UVDVsdTExc2QxVnpP?=
 =?utf-8?B?bGlxMCtsc1Y2SVVOQTEvZUhHK1VaMENrY2U4VTBYQXAvTllsSWZnMUtNSlU2?=
 =?utf-8?B?d01RTWtNK1JtQUlOdGhYM2R6am5seWNqdWxGUFd6Tm9KNzJybEx1TEthR0NM?=
 =?utf-8?B?VEQvOHludUlxWVNJRGtwQmJCdWEwbHhaUXBsaVJyb1FYZ3hvRVp1Q3VRdE1i?=
 =?utf-8?B?ZDFpMVByTzZqVEtxNWY0ZTkraUFZdDkzTGh2Z1JtbGpncmRTSnZUZFdveHFx?=
 =?utf-8?B?MitiTXgwZjVGRkcxbDhKQUVTc1kvRE1vR1FOM0tCWEt2NmdqdDJBdmhscFRC?=
 =?utf-8?B?WS8ycW5kZnl2ZHUrSlZKcjVqcjVDRnlscHRweWtBVURYdDhJYlJtNmYwU0FR?=
 =?utf-8?B?TVdIT0xpOCtVZWlvb1NIRlo4NVl3SzBBV3RhcEhZN3oyV1RKRDNRS0VINDNk?=
 =?utf-8?B?VlczbVQyRmEzSitOaXNRRitDM29MaEZhek9RSGVuM2NRUkxnQmRVZ0JmbmZJ?=
 =?utf-8?B?bzRXY1o1UDBJM3BnaFpESnlMNHZMcU4xRDRrZzE1M2x1UzhGakJrNWFvS0Nl?=
 =?utf-8?B?N2ZuQ3BMZk8rNWFUWkQzbzJ2aGtuVkpLc0xWOVd4T1c5SmZmWjl3Zk4xVklQ?=
 =?utf-8?B?akgwdFRISDUySnRrREJPSXJ3bWJ1aW9ITmdsaGxXaFIwaU1rem9vWEtRVnc4?=
 =?utf-8?Q?dF8CmNMXWa3zvkpjXE+7WlJmT/duDZAY8F+Pq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fb9a9eb-51d2-4fd5-bd2e-08df5be15462
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:59:05.4164
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5UD6ef3rssLl7F+KU8BSZZWMoucSbGwy/XuSWgN854YbB1RnoAGF6ASZqBj0TUkAJshKafOXk2DxNxCKarZIewyDV6+W45B37WeUntWYrWu52neLA68o2XzlZIdTiTlu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12568

From: Peng Fan <peng.fan@nxp.com>

The regmap_mmio_context is allocated with a __free(kfree) scope so it
is freed automatically on every error path. Remove the err_free label
and its explicit kfree() call.

return_ptr() transfers ownership of the context to the caller on
success.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/base/regmap/regmap-mmio.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/drivers/base/regmap/regmap-mmio.c b/drivers/base/regmap/regmap-mmio.c
index a7eeb9498cd2..774bf3f1cc5b 100644
--- a/drivers/base/regmap/regmap-mmio.c
+++ b/drivers/base/regmap/regmap-mmio.c
@@ -409,7 +409,6 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 					void __iomem *regs,
 					const struct regmap_config *config)
 {
-	struct regmap_mmio_context *ctx;
 	int min_stride;
 	int ret;
 
@@ -430,7 +429,7 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 	if (config->use_relaxed_mmio && config->io_port)
 		return ERR_PTR(-EINVAL);
 
-	ctx = kzalloc_obj(*ctx);
+	struct regmap_mmio_context *ctx __free(kfree) = kzalloc_obj(*ctx);
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
@@ -482,8 +481,7 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 			}
 			break;
 		default:
-			ret = -EINVAL;
-			goto err_free;
+			return ERR_PTR(-EINVAL);
 		}
 		break;
 	case REGMAP_ENDIAN_BIG:
@@ -520,13 +518,11 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 			}
 			break;
 		default:
-			ret = -EINVAL;
-			goto err_free;
+			return ERR_PTR(-EINVAL);
 		}
 		break;
 	default:
-		ret = -EINVAL;
-		goto err_free;
+		return ERR_PTR(-EINVAL);
 	}
 
 	if (clk_id == NULL)
@@ -535,21 +531,16 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 	ctx->clk = clk_get(dev, clk_id);
 	if (IS_ERR(ctx->clk)) {
 		ret = PTR_ERR(ctx->clk);
-		goto err_free;
+		return ERR_PTR(ret);
 	}
 
 	ret = clk_prepare(ctx->clk);
 	if (ret < 0) {
 		clk_put(ctx->clk);
-		goto err_free;
+		return ERR_PTR(ret);
 	}
 
-	return ctx;
-
-err_free:
-	kfree(ctx);
-
-	return ERR_PTR(ret);
+	return_ptr(ctx);
 }
 
 struct regmap *__regmap_init_mmio_clk(struct device *dev, const char *clk_id,

-- 
2.51.0

