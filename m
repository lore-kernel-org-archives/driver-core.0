Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798891244;
	b=OFYyCcpsC/cgIxXHVlGZrjKpN2qk6aDq+shLGdxVbNhS5ZEdGX+A/gF0RggC2vf+JOxS
	 w9fVnW8V2EDMvrnBkr5p5yEh467oLg2Tbo79E+/lXHOp5m710w11cP83NEgh9VbJixUO5
	 l0+5bvs8/VdYzuMBEy0U51NzZ8mVBHJJVX4VRQnsadtKxONKEFt9eNbmWTjzaNSFi244k
	 zdBvtHqlmB3kJ2X8A/TPItRT/5rn4cIuozIJDFS1m2/UgoGfuAm8QwVQBuJWb5sjLj4iF
	 J4z5R3LbT+9lo96GFTzSUGze8nenalIAXqC4aTSxPBYOFqGLqfDxunUPUuwfB3M9dLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891244;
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
	bh=ubgmofmOk6BB6/gj9S4wyW22TPBF2m8JuTwTuDm3+Bs=;
	b=UryJLtsc6Bg6FOh07CC1pJByEpuyN/nH2tJ0/krqB0aDLCouPbvGhJG9iI+4kchNNCTo
	 sgKEQJSPdEomn3c0/Yp8zWaP0oQMNNNgeFPg9WHs62xAiRJ8bb6NLjWxqkp3fnmYBqjLS
	 0YgKTuyQ5Zj/w25bSlqnb/DcapFMcYrUj0e6rlg69w9vDvpGXusqn2iIzg64KKidUrSzm
	 LFRmK8+nuTBwbGsAde2xCQCt5NO0Na/iG3bXp+E2DKUvs/Yb3x3WuM90bqEWMunUMvA8F
	 +uTmcpPsb6bO4car4nGftbA+bl3JszdqiTlr1i+MWPshwEdgkS/yOgAwryjrD0TChmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JeM1HJAz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.50
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011050.outbound.protection.outlook.com [52.101.65.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB8A606A31F
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 12:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEB8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JeM1HJAz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NS/smw6C0wNa7Yu7dyzc5s9QV3dYMLU8NQHilZ9P40fTuw/Ea7F9Do5rV/l/vfuZtEYPtHQdS/2ixP9iw9U5wM5rW6qJ2LBlGnPdXUT80dmE/newnuC2ZQMh44uj+BwKQx9tG7j0cwp48DRAkli2MzJVhnQHRp5V2cIRzFIh5kP7pDpo8geDmeho2fqRpWRIbyTZFUnUp0KRskyisFJZIaLTF856GVdlWIBQLUr7ADwCEvdo7RdH3doHyDKvD7hiwdXicegxaNnQb+yw1rK+TaVtsDFp/94vIg/L+6e/fpdVY2sz/bpYjRWVItE9zvOe1FyEqLbF6gEotyuVlhE83w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ubgmofmOk6BB6/gj9S4wyW22TPBF2m8JuTwTuDm3+Bs=;
 b=ugWeSZndSLj6euHo5uY8ObcTv131mkpHBuKKkKcU2lNRtjD0z+pWn7B6lzWMx5PLE4WJv5s5eKNYvwY1XKPWRGWzIM/q3gzSMpSnZDQl3V8emUp7C7onls/jCiW4w61QkZhQDISmbX5e0tfpWWC/zRTF7PyYk/SHIhZuc9NC1izLdAThAvHq+aSzF9zmoSX98++D8yes/yjRXIiGsxvwNJ/uL595YamtsJYPc8KSGqvODpcgt+onuSgpigsOamSqH89qfVAo4/x+yueNDgKOVQ3BHjVR2ZpXgXAhmCNnbzpcCjaZwosApgloaXfGjRHDtw5uqg6stq9r9ZSXo9NllQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ubgmofmOk6BB6/gj9S4wyW22TPBF2m8JuTwTuDm3+Bs=;
 b=JeM1HJAzd8gg0rUSfCzF3UMajY98GA5SDI6mP3t1SZ1Y2pebZHE6/NpjsT420NyAxMzPxjJwprBIFGTbRDbGA+Z5Brjh5Vm4/OWk3oz/Iz6yehjYoJ5VO3eYuu86FqCWtvsNdy1XQTToheYRVQwpoOkKBS58lkFo2Bt3BQQ97p5hObPjTNzbktAsemsd/2zkI9mKd4yt8Uesew8c7JAue6Ehc2odlx3OpH6zOoftSWTnGlgsWAdZYOuVchg48JzwXJPi9sRn7S9NVb+BAQxybuzDglByvt4+BrfEtSU/wcHUVuHp83U0N5gy6yhjuLZ7QN79O0PSf3rwsHceNtrC4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU4PR04MB10403.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 2 Jan
 2027 12:00:38 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 12:00:38 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Subject: [PATCH v3 0/4] regmap: simplify error handling and add a reviewer
Date: Sat, 02 Jan 2027 19:55:50 +0800
Message-Id: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMblOGsC/22NwQ6CMBAFf4X0bE13gWI8+R/GQykL1ARoWmwwh
 H+3xYOaeJzkzbyVeXKGPDtnK3MUjDfTGCE/ZEz3auyImyYyQ4ESECruqBuU5YPxmlMrc10gSCi
 IRcM6as2y1663N/tHfSc9p0Ra9MbPk3vudwHS7n85ABecGiFLFEBE1WVc7FFPA0vdgN/m6dfEa
 IKqsdWyrHNFH3PbthePbyPG8AAAAA==
X-Change-ID: 20261217-regmap-misc-ef63c421614e
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2P153CA0030.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::17)
 To AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU4PR04MB10403:EE_
X-MS-PublicTrafficType: Email
client-request-id: 573e66f7-2e99-4d2c-809a-38368be7729a
request-id: f02b53be-8599-4e22-b520-08df68c80415
X-MS-Office365-Filtering-Correlation-Id: f02b53be-8599-4e22-b520-08df68c80415
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|19092799006|261223233116899003|18002099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	2PZ63cE07gJORt1Wv6jEC8yfUwNUf2Kr9zrSfOVJMNlh1S796l3rFu5xzx1pTpfeVRHwxb+zEk2iodQHARZ3OOmWr8czelanLuPvjbnlRUEVnepXISpqQDNWRAEaXagzguVxkvGmIHxYJUyLisHOC9TFCWMIBxvFHA+2AjWJ+nE+1Z8FNM/7c2Ypac8qvnhCjzWHWt5MabhrBY1IRjWgZfH0h419KBEpATd6WjvpUJTM8BhbonP4EyH+gL74yKQSv8zIOIXG6bvLVIT559Xq2KTh43r4suZTip2etUBoHRLWahpX08fLGG+Qj+eH9DuTX8TWkehvuRxOY7tB5A7rjJLsHWqBIa+uuqp3PiJogEMYtn8yfs1OvC8lh1pqy87AJ+zl8suSJJAAjOt/zPXMW5kLsUgwZCV0vhwTBNFHwCr+vJknzY/7QTiJjxU3YMpq/S2i53wWwRcbE6+NBwwgn2cy0mRHX9dmjN/HYdxA+P1iFcuD3ZZKmW4YzSrgFI4/g+mRyx1pCtIzvuerhRpSL9r8Mj+kjd/gZABn+rgXD3LdW5Vzc66DmYjNpJT7SwwTeEyIzdrWmShewHaaa3l95Q+9mZGfW2nc3e+10DEFWy12FCGwRYnBAkl3d9hcAz5j
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(19092799006)(261223233116899003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aFZyak1DM203M0JpOFAzNlQxb2V2WEZJMVd4dlFNZ05WTmhnYjZVYzIvRHZI?=
 =?utf-8?B?TlQwV2Y0c1dRK2hMMHRXQjJXUjlpMWVyZHZudHJxcVZHRjRTVG9aZW11QTl5?=
 =?utf-8?B?VWV2eHZYUEdPSE9QeWx3b0ZTS0ErRkFOa1o2SVlDTWRRUHI1OVBDZFdyR0dH?=
 =?utf-8?B?U3NiTGU5cXFhQ3RteE91Y25XQ1RKOURpK1dNOCtyb3ltRkJ1ZHBBcGtFRnZ4?=
 =?utf-8?B?aGtQZjhBcldBUEhCcTNjRVMwTCtWWHY5TG9IOU4xQlc1ZW9hWDdYWkkvOUlr?=
 =?utf-8?B?SHprNXhDUEFrUS9qZ0hyR21qd2d5aWt2V2dTaXJ3OURzVG5NdGRSeEh0OTNO?=
 =?utf-8?B?bXFxMlhOclhlM3BQeFU3U0pBSFZQaHZBZmJVV0hWMmpsdVJVS2JYMFJyQitI?=
 =?utf-8?B?dlBUWVAzYUltVU5uNExyZGtma2k2YmNncnpTR2FubVhUNUhUUnRWWUk3a1dz?=
 =?utf-8?B?SzVwd09VcGhiQjJFYkJ6VEhaVVo2Z3ExMXoxcDQxdnJBdFpRcytGbXZ6cHNQ?=
 =?utf-8?B?clJ3MVlqcjBQSnVaYU5IaXJvTUh0bUlYQWxIMXVrdEUvN2V3Yk5ETzV3SWtD?=
 =?utf-8?B?NDZvOEJsck44cCtQblI4SFJtcnVKT3J5ZXJSNy9LU0ZOZkZ1R3hJTmtkaVhT?=
 =?utf-8?B?RWUrKzdPKzY1a3Nhc3dOUDMyby9uUG5SMGJUbHlOWnlSS3V4dlY0VlNhdk9l?=
 =?utf-8?B?elI0YmY2WjZMMFhRTU00dHQyWGhoUnZEQ1hkK2pkV2l6YjhPZk11NjFjUnI2?=
 =?utf-8?B?eTlJYzlwMzRWajQ1RG9FYmpNdmZISjRoekc1b3BmWkZwU0ZrOFRwT1R4OXda?=
 =?utf-8?B?ZTlDemUweGtIODQzSjIvNlVwQnliaXVQZlMxbm9ockxsRXlyZ2xQUUZZQ2JZ?=
 =?utf-8?B?NTdaeUI5OXBtVnZwOVRFd3kvZHVRYURJSU5IMFJ2VkZ2UHo0NXZXeXRNZTJN?=
 =?utf-8?B?RU5Sek4rVWtiMEFhZmpUcDY0VzhQU0tWd0ZWQnZqWTA5YVdPVFFRQjVUWU5C?=
 =?utf-8?B?bkFyM3N5Q1k3byt5MFhCeEtXMXFLN1ZjdnYrTjFBaDk0VVZtYS8yQXV1OGFp?=
 =?utf-8?B?cFk2d3MvNkxDUFh2bGExR3lGTWdvSk9uK1BMVEdIYjkraUhnWUJCcHp0R1ZK?=
 =?utf-8?B?aEF5S3hWWWJoUXhZdDN3M2xDMWRFNU9DSStNUDgzY2o5SzVzNXNGRGwxd29C?=
 =?utf-8?B?dFQzMy9HdUhqczRHcDRsZzBxcXJUQ0xmYjJQK3VlYkltVE1HVVBiMW9EQjNZ?=
 =?utf-8?B?MSs1UFlwNXBBTTZGUWNHWDNHT2RxVFFiTGkwLys4VmphNjVITEkxK08yclBo?=
 =?utf-8?B?aHNsT3FwOWhEL2J2dTc2ZlJ3LzVNbm4wZXhGTDVMYVZoeDRQbEZsUFJBYWM4?=
 =?utf-8?B?V0cxd0lxWjdEbVhqZmlhMUIrZkVFVEpkU1l1MWlmalhJN3Z4b3JMN0EranMv?=
 =?utf-8?B?bXcwVUdUY1BHNExtbk5KT0U2N0FWWStwaTZvNU4vUlRvLzVrdW5TTFl2dWZQ?=
 =?utf-8?B?Y1hRdHpoSGdla1E1ODRxRHFxZGw3N0pCNWc0SWZVRHpxUHJSWitmMDVON3Av?=
 =?utf-8?B?cjZSbVQrNWltbXRWRmt2R0NtTlBTaDZqdGNOd3pzWHcycDdwRWZIUldudTcr?=
 =?utf-8?B?T1JwMitjanFnMnBreVFCMXg4cFd4eGVMTWdwNnAyZktvM2lmaHVkZ0M0YVJi?=
 =?utf-8?B?YlQwY0M1VXJlNVJxb0hqOVZIWVJkYy94cUNUa3gyVUNSYW14NFpadkJqemV4?=
 =?utf-8?B?dSs4T01iZFFncTJBRC9EanZJaEN1K25MN0RBckF3T0ZMSThOWk1KU3pjalhW?=
 =?utf-8?B?OTVaSFJzUHpDUkVHT2g2VTRmWkpJWTlsM3FhY0pSK0FXVE9RZE12QmNod2pJ?=
 =?utf-8?B?TG5CMzRhK2ZTS2FIZEJ1MVJRSEJ1dVpoczRSYlg3TDNIT2cvNmxFK3hMWHZ0?=
 =?utf-8?B?Vzk4WGdyUTNvK002QjBVa0FTcjQrUk5FVEZNVHQ0VWo0Z1c3eEs0THlYUk5Q?=
 =?utf-8?B?NitUME0rbkVGbWg1dUxqUmFXNzQ0NC8yNXFlcUtXOUFGd3FRZ09VZEVqNnpP?=
 =?utf-8?B?OWEvNngrOTVFaWc4alB3cmNKVFA3eVJ6WFZORDdTclJ1RnQyS3p2dTJESnF3?=
 =?utf-8?B?N0FmcHJEQ05yRElvY21oVGVQRE82RFhURzZ4dTlsYllGZmRsWTdRU082ckdn?=
 =?utf-8?B?MVM3WTlrbXk1dHJCOTBqRGlWMUpxSXkxSTJpS3RGbG1WN08wdjJtZ0d5L3Zl?=
 =?utf-8?B?eGR4WFZWRlhtUXF3TU1UdFVPQTZWMWZMSGE0djFoWjFQMEt5KzVmVkhYRFZr?=
 =?utf-8?B?dUZBZUV3eFFsR25oQ28wVXRJR0hHTGozQ2NCdnVNOGpLNCtFMGZiTFIxUW9q?=
 =?utf-8?Q?v+oMr04RYwnQd1wlefaYxHnXvFFVk3q50Pv01?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f02b53be-8599-4e22-b520-08df68c80415
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 12:00:38.2663
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O0+5e8MF9vCRio91uIA6BokuAbGTQ03PQIDurdM3I4H+DcZwzvFYOEOsQpWXuk7cC0LkNH7IQNrlhmd33Bgug9XbrL+r2cmfLayk7Hq7Owde9hpKsp9E1foKao8zMpNJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10403

The first three patches simplify error handling without changing
behavior. Use scope-based cleanup for the MMIO context and share the
IRQ chip data release helper between setup failure and teardown.
Return SPMI transfer errors directly instead of jumping to a common
return label.

The last patch adds me as a regmap reviewer so I can continue reviewing
patches to the core and its bus backends.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Changes in v3:
- Clarify that both MMIO success paths transfer ownership with return_ptr().
- Check for NULL in the IRQ cleanup wrapper to avoid a redundant call
  on successful setup.
- Link to v2: https://patch.msgid.link/20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com

Changes in v2:
- Use return_ptr when clk_id is NULL in patch 1
- Link to v1: https://patch.msgid.link/20261217-regmap-misc-v1-0-ed065201eee7@nxp.com

---
Peng Fan (4):
      regmap: mmio: use cleanup API to simplify error handling
      regmap: spmi: drop unnecessary goto
      regmap: irq: use cleanup API to simplify error handling
      MAINTAINERS: add myself as a regmap reviewer

 MAINTAINERS                       |   1 +
 drivers/base/regmap/regmap-irq.c  | 149 ++++++++++++++++++--------------------
 drivers/base/regmap/regmap-mmio.c |  25 ++-----
 drivers/base/regmap/regmap-spmi.c |  27 +++----
 4 files changed, 92 insertions(+), 110 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20261217-regmap-misc-ef63c421614e

Best regards,
--  
Peng Fan <peng.fan@nxp.com>

