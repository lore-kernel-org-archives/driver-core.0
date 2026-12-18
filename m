Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579639;
	b=aEVKG8UdQ5zmPvGVnRy5Umsew1PhZyxmryMQxNPHG/T/b9SjHdwT2sW+wh8DqOdrzBJg
	 h8768YcSWCQB9h27L1brFo6JQxIyrUsaPc0KpnK+nLpJsz5xgEKM9/DXEvxm1bQbnPnlV
	 QRiPvQ1T+VeMELTbvvmgjBbqj3x9BHgFfJ3yOlv4m2kTrZtbK7A6UodgB5kNesxGWp9eZ
	 6OrT9RDoekZdNOluV9v50U+HYoSWJeQfHl7sExRcCLVZ+9fCLe+xWRb4rNB1WZPINrl0F
	 wPzA82YR6JMIvdVuwMZtr/tjqtJOo2fh0r50ue4hTFvY+NTvRSkW2nXRSVgzPnJGCuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579639;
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
	bh=VR8dv6MFrO91sOtluxU1XwmNfdjx837Nut0D57ourB0=;
	b=rTQi1BaN3q0ZYeq+LniB8s/Frzz2+YFydaKzfR/QNaWfc9cMOStO2oFyNY0tUVT68QRW
	 T5eLctaTQr5I1JUO/uUuQ+6hxJaR8/DNlbf7DtD1Sgdta6VYG7t78nP9E0f+cJ3NYSitD
	 WKf+5NI1QeLpFbSbTRRTiy7Aysf6puJ8f59I9s43k//8XzkE1W49IUNhEyDnWXtnMo51U
	 oJ8SsJIM8Kw5oMys+ER2/iaR0WszlT8r1p5ABHifsCBDNw11Dg3pBEDdTkCf0oRJvqzTl
	 Ql/v1WXdDWs3VFjaPjMsHiXYEyZ5ElVpFBhNoOyZEEYs5UpuKPOM3Ihsyd7LL1G0E0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jL7Xz1Wv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.30
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013030.outbound.protection.outlook.com [52.101.72.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B208F606A32E
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 07:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B208F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jL7Xz1Wv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fV6w8VQ47QaXACmIBENSDQPBoHUS2DZ7hHyUDjnPJsZYv39+FzxTtyBvfhx7EPtXuFZjV8J/ljnE3yjMBeBZeY5Px+E+KeZpsbxtQChJ40nN0uvhIg6YkNzmo1+8nnWRwin4oIFD3rhNWdPvsBNXERPIipeGKAQZyiEtWV4HK5uyvPE3qrFIE+JGgvdXVg7tR3hrLtgs51P9ujzGtJhbnrmtTWvA5SIV0hxXximJO7lM2q6Lu+0n7h3XYEqSLnxaEwhEZKLppN2mLdUgY1fsVTqSZ2hBYGYrp5mTteSOsrK+SGTuxip8nbg18yK0JXCIyx/Rzt8l3oFEh4Tqkf1LFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VR8dv6MFrO91sOtluxU1XwmNfdjx837Nut0D57ourB0=;
 b=pEnDlX0WjML6+ARN40HVbgTEeM6sNBj/6xKCkc5lYnpA9vzXsQoHF986QxqiYuy8bngkRGPYMssaCNm2ykIbFhym7DecsDh+ESpjOPEeskHz5xyl4KvDsz6J4W7n6tzyLdMvhXUUgSSZ40S3j7mYsG90iMIP4dWX5h74lSsgFeCA9VRO6P+sT/Tkn0onG6y8HZfnt3fetlDqxFO+Ry15QHHnVuCWfBSjCIiH8JnKcgvCnC9QuzLJbeeS7jFKn6HL5g3d7q2wqAGIlVcLzYLqOspaLLiUb5Ig65Nigpqka1m0U4qW9BO6DXdZD0dULiXx6fjKFg31LT3ky4qF1TEIQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VR8dv6MFrO91sOtluxU1XwmNfdjx837Nut0D57ourB0=;
 b=jL7Xz1WvjVIBrtdEZ4KpG+f7vyOWhCWofJKmu2AmDufnFmmoretiEY9fe+R8Mm3pirb6aN21eZQA+qYiYNQfxjPXfsHDzeBE0W1WyN7EGZx6MF22m57SrjZXKRqosvE/7P0oUXNtBoYcZ4QBJSZ3ES3McWGYaox3Gh7cPJ258hCFzRsyu0q1fKxNUT+47kt/u0SmJHfU9n5VOQs8pyVe+fAkG2mxKpLt5UK/H44D2btSvxv3LYypQl9K9n28HauJ6/CgPx1nxTRiZaa8MOsAevKCRNkha92IbT2K3Su3EE+OnSTvm2y4enf2mGzJdI/HAnyT+q779lbZ+UDUSq8EQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by VI0PR04MB12261.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:40:35 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:40:35 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Subject: [PATCH v2 0/4] regmap: simplify error handling and add a reviewer
Date: Fri, 18 Dec 2026 15:36:00 +0800
Message-Id: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGDiJGsC/22Nyw6CMBBFf4XM2ppOxZK48j8MCywXGBMeaZFgS
 P/dgluXJzn33I0CvCDQLdvIY5Eg45DAnDJyXTW0UFInJqONZcOF8mj7alK9BKfQ2IvLDVvOQWk
 xeTSyHrVH+ePwfr7g5j2xG52EefSf427h3ftfXlhphVrbq9EMoLgP63R2Y09ljPELYT746rYAA
 AA=
X-Change-ID: 20261217-regmap-misc-ef63c421614e
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2PR02CA0130.apcprd02.prod.outlook.com
 (2603:1096:4:188::8) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|VI0PR04MB12261:EE_
X-MS-PublicTrafficType: Email
client-request-id: 106a7337-0a78-4802-99ab-874cb907e4ec
request-id: 67c04785-6631-45c1-c8ee-08df5cda3414
X-MS-Office365-Filtering-Correlation-Id: 67c04785-6631-45c1-c8ee-08df5cda3414
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|18002099003|261026121527099003|261022105027099003|261026140227099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	6rPoKJoux1RSc/vXd4E5U74TzRcoVScETDanv30RQzlZaHRFmi2zo5J7FBd/9bzJunnPjLgQzISy61Lz/tNYdMboUUOjUkaB0rOdnXdzeGCHoIJU5sZS8pTjBQyzBjIP3O1rVM6tNLOe3DD7JCZ34WZL+mV8il6gccx1gdyPh6jOEbOoSfrpGnKh8wASPNfV5PkdRUYwG/TLXvc4+YlN8Ux6tBDHv2oKuPC2Q9FCCk8gGCQPiyv1ituqpf+Uqq+9yb8v7gF4xWxlIX6TQAj1/KuokhuY3fbiMK66+Goe4XuxMIh+qykizPcQLfwH/iPfle5lr7ebeomu+1Ct3zbHhYs6GgXndSGP0OXszN0zTKYHDTUw1gQXCC/E8UAX2QG4Hvqhcd0N+NLBq3SVT47rs+/KgY6s+2uuP920+a+H21XDQaFFBkNUy6vzR9VaQ3Vk9ZXmMsNw4AK59tPNt4GZQNozdheHDZQVqyPnVChu8Yvg9PldOvtjUdtmPXbDT6wOVJ6ictXbfiXgo2ViYM/oQ1tvGoGmA6h+GwbUtpyqvUoBB4Vz4kuG4qlPKgED0Kt7VhvIkdP1I9gEPcwCcdegNNVvPyfU/MgWzb91HsTtsdL5C78BtAZguy3kXBtM+W+o
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(18002099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?THB4OUt4RXNMOWhtb0haL3JXZWpjYUtVUG9INU9qUEkxMVY5SERLellxU3Bh?=
 =?utf-8?B?eWVFd3A1TDg3UTJtbG4wWVRsSUI0VWRCWmN2UXgrMUhMNW05emppeEhKWno2?=
 =?utf-8?B?NmpGRmRtcWRXVHREUWFNVXk0V1dGc0ZLSWdteGQyYjlJOHF4eDZtaHowWjI3?=
 =?utf-8?B?MTQ2Q0IzRExaTGYwOHljOG9oNWprTzJyNzliOWJ3Vm96b250L2dVVk84M29B?=
 =?utf-8?B?NHBsMmpyM2FwQWtsdU5WTmxYblRWbGlKelNKTWo0QzFnVURWSUtabmtiRFlp?=
 =?utf-8?B?VEl5bnZxWHExTW9SZ09KcWc1Ym5vclVVUmhuOEFFaDZMUGpEZ05OaDBicmda?=
 =?utf-8?B?eHE5dTRTQ3lBb2lXbzAwMlVzbm9DaDVhdlUvb3ZJRTZTalVLUXpoNlcvQU1v?=
 =?utf-8?B?Z1pLWHJtNXZjVFlhNDYxMlQ1TDhtSmhwV1hmZ0wweUxZQ3hoZlR2cDZWbjVF?=
 =?utf-8?B?VkNCM2IwTHVidnRHbEZWZ250clZyVFdDUlM1K2h3UEZCTXV3WmJSemRtOVRF?=
 =?utf-8?B?ckxKeWdBdi9BR3VUS0FHejRCV1RoUVJGSmZYc1RHbUQ4WUdHbzdrMTFFa3lK?=
 =?utf-8?B?czZsOUJnamZneWp3czVoQjh3RmpmSCtCZFVHWXpIOWdNMG4rZVdKa1kvdGNM?=
 =?utf-8?B?RVdoZ0pkeWdjT2tmMmFXSUp2bCs2cUFvbkg0UVo2RmVQaHhlR3MrZDRnN3Q1?=
 =?utf-8?B?aDlTNTQ0Smk2RTd4cytyajE3SjhuK2w2bi9OTnpCelh5b0QwMUhpUW1YS2kz?=
 =?utf-8?B?SWcxb1BVZ05iZE1qQmcydWloalk4U09ESTNUbkdUdjk2Tm05TkxyKzFHSFJh?=
 =?utf-8?B?T0lFZlNiSXlIQlBtWnFkY2lvWjlKdkVTM0JvdGpHc2NRN0lUMEtJYlQ4aFFO?=
 =?utf-8?B?bHlVbERsQ0h3VlA0Vll2NGEvNU5jbHJVd0hzWXBqdDRZRTg5Z0VyTUp0TE5S?=
 =?utf-8?B?UFVXazJ4dlZXb1h2R2VxdVdXa2tIUXBPa1ljMVlEdkNWT21CSHJCUUl0aUR5?=
 =?utf-8?B?V004d1lGL3RnbGh4enRKQjk5d0hKb1lJVkdwQWsrSUR3dmpQRzNQcXo0Tlp5?=
 =?utf-8?B?bEltellEL1k1NHZXZlFoUTBwVUFjd3FuZkxZV0diN3pHcWlta2R1UWtTcHhO?=
 =?utf-8?B?SkhoY0dFdG1HMXBtL3VJWFAvNGVqalFoeVA1UlNXMUwwZ1NlNEZONElIc1Z5?=
 =?utf-8?B?bVdvY3p0bGhLWlNrSmdHRC9oeERUM1FzYklBZU50WnMxOGNpSTg2dlh5bFNy?=
 =?utf-8?B?aGdVekZSUVhncENjZTVZRGordlY0R2JEbDIwTDExRlQ1OU94MDdxSVd6TEdy?=
 =?utf-8?B?a2MwWVVGOTlYWlljWEl3aDcvRHdNdStQbDI2emlqd0ZHQ0JDb3VqYm9mZWlP?=
 =?utf-8?B?a3BWLzl1T0U5SzRCZ3VHSUtNd3E1SkdseEpxaEQxaHRaR1c3VW5vQmlrRDda?=
 =?utf-8?B?eEJxVFdYRHZaUThqQis5YU9Ec1ZOdXY5UllBcGhiWEhXc1B1bmk3WE5ad3Rx?=
 =?utf-8?B?Qk91Z0ZUaEl2S2lFV1dtMEttZWpDUGU3WG9QVEtVcWYyY2IrODFiTEgybyts?=
 =?utf-8?B?T09xdUhGd0FZZElXcnNmUGhGclZEQjJ2NXJSZmdVcGM4QVdabkFRZXlzMzRt?=
 =?utf-8?B?SmN2eXVrblZiR0pCdFMvUGJhRWFYVktqVkg5d2d2NFhISVlINUNIQlZRSU1z?=
 =?utf-8?B?NlAxaGlqQXYyUHFsVGRHdVhVSGVrWnpDaEQvS0ZNdlRrY1MzWXkvRWNtN1Rr?=
 =?utf-8?B?WGNEckdxeVJpK0hYUDVJRXNEd3lNQXgvMlNpTkVBTXBha28zNm9odnlkNnpT?=
 =?utf-8?B?K1FlSzlONFg0aVgvSkUyUG9MbElCb3F2K01ET2Y2K1RvYzRpZ1hvL1F5VmVy?=
 =?utf-8?B?NEZvYTM5VXc3ekhKYjE5L3UzTW9sTVlyS1RwUU1GaDI4K2I0ZGlZTDYxalBx?=
 =?utf-8?B?RVhpeXVJbnhSY29kQ0c2a2pEMWh3TWZnWEVFRlFyUGwwVVg3MmliN2dUOXBr?=
 =?utf-8?B?Q3U4N2s5WVZ5WjlQSXRneC82ZlhnczZqZWRmays3NlBmSWFXV0pBSFF4MkpO?=
 =?utf-8?B?emJOSmFMTjVOeDBmZUYvVFZxbFR5UU53T2ViWFFCaElpY3FpdGhCV0xlNEg0?=
 =?utf-8?B?SGZWNXRYamc3aUIxdkhSdW44TTg5ZURqZlZBTUVXQ0Y1bzdQazN5TWlhdVVQ?=
 =?utf-8?B?bFpzK0xUQWpaM002VGtSQ0wrMXNaRW1lK1B0Z1lrZkJNOXZqTWJjWXQvWEVG?=
 =?utf-8?B?cXI1bTRpbjMxRVJuWm9YTmU2bVo1Q3lhK1VsLzFwMDJGanAwVXpPNFBDMEJN?=
 =?utf-8?B?cWN2MzRHZ1JCWGtpV2RNZXQ2R3VzV0hQeEtQSlRWOE1FeWl5ZHBtdW5qTGEw?=
 =?utf-8?Q?XLIN5rRGRCHezAUbaW11/YrqytHjA9voeHFPN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67c04785-6631-45c1-c8ee-08df5cda3414
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:40:35.7530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gvv1+k/zRwMU0NGZ1fIdTsYKPI70dBI8JKd/IDTQnJboAOXa02NRm9WC33xR/EDAQKFCO2Jn0hec9FEE+1MV5r1MZQlgITyIXJW033xyhdywiR8kR9Kmlji33gkhYSbt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12261

The first three patches simplify error handling without changing
behavior. Use scope-based cleanup for the MMIO context and share the
IRQ chip data release helper between setup failure and teardown.
Return SPMI transfer errors directly instead of jumping to a common
return label.

The last patch adds me as a regmap reviewer so I can continue reviewing
patches to the core and its bus backends.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Changes in v2:
- Use return_ptr when clk_id is NULL in patch 1
- Link to v1: https://patch.msgid.link/20261217-regmap-misc-v1-0-ed065201eee7@nxp.com

---
Peng Fan (4):
      regmap: mmio: use cleanup API to simplify code
      regmap: spmi: drop unnecessary goto
      regmap: irq: use cleanup API to simplify error handling
      MAINTAINERS: add myself as a regmap reviewer

 MAINTAINERS                       |   1 +
 drivers/base/regmap/regmap-irq.c  | 152 +++++++++++++++++++-------------------
 drivers/base/regmap/regmap-mmio.c |  25 ++-----
 drivers/base/regmap/regmap-spmi.c |  27 +++----
 4 files changed, 95 insertions(+), 110 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261217-regmap-misc-ef63c421614e

Best regards,
--  
Peng Fan <peng.fan@nxp.com>

