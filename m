Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797472762;
	b=yafnRKwI8F4xJSClOPUG1GzKZEK0oQFfeKOAIP3iu50igmGE2xNioyR6Hkn0gxWShllW
	 rGIEyFuZgGaD4MkUoytDyX45X/MUnpD/hrUBXDEOowg7gw6fV2r8RxT6Sm55OISD3IJyY
	 RvFPkjVNOh4Tk3fcgzn6pWj7ZgAjYPmrSd93fYE0mQKHjakAGUMpOqrctY8TPls8I/Tc3
	 wtlctbx34IQ9XcG+nld5hJa8P4TY74CkU6gXI+40GFAhhad6RH8T3xUjl9zAcl7VBiD6G
	 Dl1UuTN7hXS30KjVIqU3piAx/VgMEko7aac2vgVeg5geIR4Q1l3EV+hgYvy25HExyXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472762;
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
	bh=fo3XBi06QGnBNhh3m557CZg9hsVUcHrKLvK86IOaeTE=;
	b=X+sA2poclo6TATgPEUBh0GXn2pMan5t1EhE7p7FxSJxDMpBhbpuYOAL0W8fGy7PD97Bf
	 7499hD7GdLAQD4LTrywWH+RvwLJzp7Anji1OD+a05MBOF+BB/xO1/LCk76EP7f9UYgXzM
	 2Jrio6smLqW5lmuZvVvE3x6CSqL9ucr9tvwBuILdGF4tyVtn0BUMLW380O4mHr8qF16qx
	 aQHTPGQQo4uktrosAHbRkNO6mHUKsshMPkn6k8tAhR5a/hImlXH/eU/aZtT2SPIAh9JL5
	 Eu9ClrrGLIE7EyDMKE9agg+xbnWpIrHFokNpsMZ37laIcHIvhRoJWyI5FRYs3MMmupw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PIy7FmPB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.70
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010070.outbound.protection.outlook.com [52.101.69.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD0E606A320
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD0E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PIy7FmPB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oG8sxc/lLm/v5ZHqQH14ARxm6fn/9P3Mnk4R8LIzY76bYj1+6n7b+sM83ZZ86R66qPqLVoh4oeogEWvuAzxp/FVDNcsCRDDyTDCScVsB4dwVZAxl3PIh92Lk51jAC3iD2O3rMisvyduv9yl3uVtwMjiJOj15pqcd+yOQuDOUh2OaM68EZgs8TvoP6sv+hGCplFjRgcHo1MsOfHcKRJ4uTh8RqRc7+M7R5Xf+/I3heB0HAL5zYziILnRxTCdtWMVDnbjxXY3hxzlsC+X1hQYVXewjP4oXnYlHnVTrLoaKy9PApHPCYfSX22F+xJC8N5pi5Q5UgTcim+ibrwYPi189Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fo3XBi06QGnBNhh3m557CZg9hsVUcHrKLvK86IOaeTE=;
 b=qfasm1w0jKpAITdakVU+vN23GujO1Kt0vL0S3lDD37JJMVtQgvKqBZSMTm9DpdDsLP/gbLEkIGzdcbF6WFpcxeaGHrjXu1Rraw/hjF64Lq+XUBOfrSqSIjI4DwUrLNOPMiXFL+DcqPtcr7Ibky4QkfyVQ4c0o084wSYKcDkuOVNVi/bNaI0GNDhoXyfCpsMg6PoAP4D5Bid+HDLUb02wbnm1C8EvZttb7deDoNMFdu4MemcWw0A5Ujcs+T/eDWBJm0vEwnBKnilK+d5SQi9Yg+jBa+Ku6dzr47bG3vi3mPJn/5EprBw4QxCG7HNAgkrTBMdl5ZNqRRa2lwKmSJ1ccw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fo3XBi06QGnBNhh3m557CZg9hsVUcHrKLvK86IOaeTE=;
 b=PIy7FmPBTc7/xFy2M7xnWWJDJhdoTGg057lUXRT7Btr8wMLer+WMBG7JJmlc5wEIEp32gQ8ZuX7B8tIy5HCX2N/ODp5tMSGmWv7SAeEYdxhsaca1b61owIkFFWHpVTxu8TCfV0jsPdFiZbRblcAsm8hw+xor2IjgmaZV6e6CgbdvKSydQZMoeSOjE021ViLtIky+g2TeaW4qrmQzunzgwOiXgU3EDTtm2KoxvK6MINAAnYCwLjC4HwzZDShYwqN0IhWbJmMm+RGLApb3636FTkL8UC+B7iYhSpipoiFvhujDAks9OvkJzJ11O2Ejj/LbrqmtWneSxFbXxm4q0bIrsQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVXPR04MB12292.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 01:59:16 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 01:59:16 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Thu, 17 Dec 2026 09:55:15 +0800
Subject: [PATCH 3/4] regmap: irq: use cleanup API to simplify error
 handling
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-regmap-misc-v1-3-ed065201eee7@nxp.com>
References: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
In-Reply-To: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI2PR02CA0047.apcprd02.prod.outlook.com
 (2603:1096:4:196::14) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVXPR04MB12292:EE_
X-MS-PublicTrafficType: Email
client-request-id: c6cfd52e-4b49-4623-a3c4-28d0bafd98fe
request-id: 47f94186-286a-4785-e310-08df5be15ad5
X-MS-Office365-Filtering-Correlation-Id: 47f94186-286a-4785-e310-08df5be15ad5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|19092799006|18002099003|22082099003|261102130727099003|10067099003|261022113327099003|261102123227099003|261021135927099003|261022075727099003|261022105027099003|261022115727099003|261021133027099003|261021123027099003|261026121527099003|261021130227099003|261021121427099003|261026130827099003|261026135527099003|261028144727099003|261026140227099003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	+iohhB67/Y0ZCbeqEck0j3biSB4RL+mOW7R+isiVe+r7zzQJNrsivSt+YJGoiI/CgGLeqiTQ8Cmqp9Q7ztzv5gkvzi7riCKaIL5xM2pkBHURBFaNrqr6Lxf9bZMysPC2dgjL50r/fhqXEXLIv4WBebQ5f3gqrIbDnFKMHy1ULEDGtilUJWfjkGNTsTrbu6/bVfxV5lh24YS69V2mmkeXsxJm+vMrYe66/DbRd5TSVFxRQ6gbwCV9VBiY/fTczaEYZG6skddmA1tayUowycLJGiP9N/87HZkVejFciSoDq+rbJ4DZVEjlfTI1uMXA14BRFSP4rODfvfnjBGT4kW1eKFO81evSzyVt8n2ejuooMx/3jnOImOmnN2FEuT+WMGZZyph0Eo4WkuuFRD1hNwpqtiZEzm0jJQdr+TCYxva9Cvxx2wqyaCTGfT5HrtRZTf9GoYnAEpS1m8xie0QHlVdkpwjxwZPNl348JMf1kL92Ky6sV5nby09WGc4PjCsZlIN2gEXoTUMORUmK/JmpBeeFX1+fYsSUKlDyYouZmbyOirnuL4P+0w8YOorBDQMTR0Ox87Gw1EM3/sGpQoBPfpT8A/jEgwMhI3d6UkIgH1uCosfPQk+qBQ//UrNjcr00vXDpI5CcM73vwUGsUVWMP9dld1P7MIScZO+KjLriLsH6tVE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(19092799006)(18002099003)(22082099003)(261102130727099003)(10067099003)(261022113327099003)(261102123227099003)(261021135927099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021133027099003)(261021123027099003)(261026121527099003)(261021130227099003)(261021121427099003)(261026130827099003)(261026135527099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OFFuTHExQXdSL2dzNFRKWWswczRhT1JQSS9YNE91RjVSZks5WlFoWHVXa1Nw?=
 =?utf-8?B?VHpIK0tWRU1sYWRmVWlIaWVuREN2SEZsWnN4RzJ1Zll3Q1dxWlRLUWZMYjVB?=
 =?utf-8?B?WklaU2NzS1pjaXdUMzFzMVhEMVNtclVaRTRGanVmRGd1bVN5SnpSK3VCQTNj?=
 =?utf-8?B?SmhYdWVUeFJIRjF5dTVXRWk2S2w5MU9yUC9pZTFNRXFCVjdmOXF5OFBHa3hl?=
 =?utf-8?B?cU5lWW12ZFVCWE9USEZFRExJT0lXM0RNL1hOTjVVOXRRSHRwRDllSnZ4V2xi?=
 =?utf-8?B?TU9pL25hUGkrMEFGa21hYmV4YWlYcnZscTlZUjdBYlVuZEJBYnR6RUE5R2tM?=
 =?utf-8?B?L1krODUrbmJZVVhLenJWc1VIOXpCN0NTL1BTUWZwTlIxdEJOVm5BdE1Cendh?=
 =?utf-8?B?ZjZrSzdsUGtFOGlkcjhWcU01amlXR3lTcmRYQ3FXdzVJczd5QzI5UzhyS2lJ?=
 =?utf-8?B?OE1tcWxVSFRzeWErNVZBQjJTNkpQbXRhWmU2SXNETkhGc3NtWWROUVN4RXFV?=
 =?utf-8?B?ZE5rbmNNMCszaERhdlcrSGVDS2JyM1FzNWlRS0lCSm0vblI4V2ZFTUhndFlR?=
 =?utf-8?B?T1dyakJTNEMzVmNTeEY4amgzTnVuUzBUcUtIQ2Z1SFFYTjZNcmQzWHhvT2Nv?=
 =?utf-8?B?SkdBQVJma2lQdjZxb2lHS3hiWnlrNnl5am9Hc2hDOWRzQi9lK0xaeDhFMTha?=
 =?utf-8?B?Q3AzbStTY2RiTlBSdE1nQmhPU1YxcGpzclFmTmt6SjBPQWdZaEZ5YWpNV0Jz?=
 =?utf-8?B?SVg1eFNQUytKakV1bVZwM0hpMTdzVVVraFNxSEF3dXlmS2lwSGVQekNzRGNF?=
 =?utf-8?B?bGRBa0dtWEV0NkZZRUlHSjRuZTVtVUxQMnkwcUNvWEhTMlBrTlV4MTZhN0Vj?=
 =?utf-8?B?eUV2UzJFTTA3UlVTK3JibzE1STl3d2NYajE3SUV3OEt6R2IxT1NXajRSQjVV?=
 =?utf-8?B?RU9XM1ZOU3BkOUlCb3o0SXF4OW1wekw5cDMvSXFhbHVDM2pMbmhUWmpCeWxG?=
 =?utf-8?B?S3dURFd6aTRNci9tWm1KZDgvZitjcXA0aDEvRm1VSHZFRVRGZ25Qc0h3b01i?=
 =?utf-8?B?ckdlMTcrbFo5Z0FWNSsyNS9oZDB6RFYvRm1TZ2MwWXRQbHByUXREdm5GS3ZS?=
 =?utf-8?B?TE5UMks2dHZEVTMweHM4QlkzS2xITURPQ09XdU1EM1RoS2NwV1lSWllrRnRa?=
 =?utf-8?B?bmhiTFhQYzR2L056VDBEaWUyZG1DeElwRzk4MElabjJQcEZDQnNjdUNMR1dY?=
 =?utf-8?B?clZvMDhNMEs1Z0FkOHhUTDVLZ0VoQWZXZDJhRmZFcDRVS2pOU0ExQ2dhOWdY?=
 =?utf-8?B?RmZPNkNGc2M2SHBua1VEdEM1TWNNMEltbUFkS2RiTmt0TFBCODhZNjNvV21v?=
 =?utf-8?B?LzN0SzZDK0UrUU03MnpmQk1NNTBKRCt4dEdoZExlTHZpUWY5Vjc0aEhPb3Vy?=
 =?utf-8?B?MDdsTGNTUVBXT1ZlcWNGRlhDZFFkdmErME9nMFE5N1JEYjM4UWJlMnk1bDgz?=
 =?utf-8?B?anFSOTdUR0FGYXdQT0Z0Wmo4bDBhWDhvdm9JZ28wdkIzc1lsbjhtODVSNmhn?=
 =?utf-8?B?dXdlVjRLaUpKQjQwdFM4cTl5QlVla2luRUxzdk8rdW02ZTFBVm1ZQ3l0ckhE?=
 =?utf-8?B?SmZsM0paS2MwWWp3Q05uSzVNcGVMdStJeWxjV2tNV0x1a1pBWnAxckgreUl1?=
 =?utf-8?B?TXo5VGtqbXMvTVJocXJOdGVMSCszTVIwWHdTdUdaRkkwM3cwZmsvMnFSYmhr?=
 =?utf-8?B?c0wwSWJIRnE4NnhiOERoNlVXa253YUM0UWtxOTBoV0N1em5KbW9aVXBMZmNL?=
 =?utf-8?B?STRQTjJ0MURvZGxtMWFScmVTdkpPSERsTzREcStZOUdOMUhMTWJ3YWdGYXNP?=
 =?utf-8?B?V3hKTEtoZDAvWFA4OEgvUExJL3JRNm1Qc0NRT29hUlFRdDA5dEszanZzTmVV?=
 =?utf-8?B?MXB4cncxWEMzV0pzejFzWnY1NllvbGR6bGpXM0pJL1hWZjVpZnkyTy9JZ0kv?=
 =?utf-8?B?U3A1a3EwTzZrTzhja1JOekREUWI0K0ZxUjJGNndGUFdGK3NQQ3BVQS9sb3JX?=
 =?utf-8?B?ZEZNTklxL01OYnl0K3lZL2Jtd1gzaVYrS0Jyb1F0T3lWTVphbm1XcWhIQmJk?=
 =?utf-8?B?aGliTklRK284WUJoVGN0OVBiMkYxNUZWVHU4NjBxM09WVGxTR1BwTkpOeE50?=
 =?utf-8?B?VDhnSmFPZDVJYlZ1VWJBSXZaVDFXbHkrM2QybnV1Unp4R3JMVndFZUhRdysv?=
 =?utf-8?B?NTUwS3ZORytSQzdNUGN2bi8xWGlUNWY5WDVXZ2NrcWs4R1NBQjBsY2hpWFdq?=
 =?utf-8?B?MW9zT3FKci8yRkJFWGxEVlVXcnIwbU9pVjNpUG9JTnhIek5mL21LMGJwQXdW?=
 =?utf-8?Q?qwsE9r6I02S5y6SABghGiabDgp3Hl3mbCJKmk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47f94186-286a-4785-e310-08df5be15ad5
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:59:16.2127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7eXY9t/hVw56RzFYdhmwF/nmCZ/8aa37guhwluvmBl/vsLCdmF7rzV6LiLYwolF3nztcULGcRjSPRHc87r/hdXPfcsDZk6xxx2lx8XUXQVBNTcP2LoQp0LFb1I9irmLz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB12292

From: Peng Fan <peng.fan@nxp.com>

Convert the error unwinding in regmap_add_irq_chip_fwnode() to the
scope-based cleanup API. A dedicated release helper unwinds a partially
initialised regmap_irq_chip_data and is shared with regmap_del_irq_chip(),
which also drops the duplicated free logic and all of the err_* labels.

The lock and its lockdep key are initialised right after the data
structure is allocated so the helper can always tear them down, and
regmap_irq_create_domain() only stores the domain on success so cleanup
never sees an ERR_PTR.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/base/regmap/regmap-irq.c | 152 +++++++++++++++++++--------------------
 1 file changed, 74 insertions(+), 78 deletions(-)

diff --git a/drivers/base/regmap/regmap-irq.c b/drivers/base/regmap/regmap-irq.c
index c8fbcdf8f168..3c9c444a84d0 100644
--- a/drivers/base/regmap/regmap-irq.c
+++ b/drivers/base/regmap/regmap-irq.c
@@ -663,16 +663,51 @@ static int regmap_irq_create_domain(struct fwnode_handle *fwnode, int irq_base,
 		.host_data = d,
 		.name_suffix = chip->domain_suffix,
 	};
+	struct irq_domain *domain;
 
-	d->domain = irq_domain_instantiate(&info);
-	if (IS_ERR(d->domain)) {
+	domain = irq_domain_instantiate(&info);
+	if (IS_ERR(domain)) {
 		dev_err(d->map->dev, "Failed to create IRQ domain\n");
-		return PTR_ERR(d->domain);
+		return PTR_ERR(domain);
 	}
 
+	d->domain = domain;
+
 	return 0;
 }
 
+static void regmap_irq_chip_data_release(struct regmap_irq_chip_data *d)
+{
+	int i;
+
+	if (!d)
+		return;
+
+	if (d->domain)
+		irq_domain_remove(d->domain);
+
+	kfree(d->type_buf);
+	kfree(d->type_buf_def);
+	kfree(d->wake_buf);
+	kfree(d->mask_buf_def);
+	kfree(d->mask_buf);
+	kfree(d->main_status_buf);
+	kfree(d->status_buf);
+	kfree(d->prev_status_buf);
+	kfree(d->status_reg_buf);
+	if (d->config_buf) {
+		for (i = 0; i < d->chip->num_config_bases; i++)
+			kfree(d->config_buf[i]);
+		kfree(d->config_buf);
+	}
+	mutex_destroy(&d->lock);
+	lockdep_unregister_key(&d->lock_key);
+	kfree(d);
+}
+
+DEFINE_FREE(regmap_irq_chip_data_release, struct regmap_irq_chip_data *,
+	    regmap_irq_chip_data_release(_T));
+
 
 /**
  * regmap_add_irq_chip_fwnode() - Use standard regmap IRQ controller handling
@@ -697,9 +732,8 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			       const struct regmap_irq_chip *chip,
 			       struct regmap_irq_chip_data **data)
 {
-	struct regmap_irq_chip_data *d;
 	int i;
-	int ret = -ENOMEM;
+	int ret;
 	u32 reg;
 
 	if (chip->num_regs <= 0)
@@ -728,51 +762,62 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 		}
 	}
 
-	d = kzalloc_obj(*d);
+	struct regmap_irq_chip_data *d __free(regmap_irq_chip_data_release) =
+		kzalloc_obj(*d);
 	if (!d)
 		return -ENOMEM;
 
+	d->chip = chip;
+
+	/*
+	 * If one regmap-irq is the parent of another then we'll try
+	 * to lock the child with the parent locked, use an explicit
+	 * lock_key so lockdep can figure out what's going on.
+	 */
+	lockdep_register_key(&d->lock_key);
+	mutex_init_with_key(&d->lock, &d->lock_key);
+
 	if (chip->num_main_regs) {
 		d->main_status_buf = kzalloc_objs(*d->main_status_buf,
 						  chip->num_main_regs);
 
 		if (!d->main_status_buf)
-			goto err_alloc;
+			return -ENOMEM;
 	}
 
 	d->status_buf = kzalloc_objs(*d->status_buf, chip->num_regs);
 	if (!d->status_buf)
-		goto err_alloc;
+		return -ENOMEM;
 
 	if (chip->status_is_level) {
 		d->prev_status_buf = kzalloc_objs(*d->prev_status_buf,
 						  chip->num_regs);
 		if (!d->prev_status_buf)
-			goto err_alloc;
+			return -ENOMEM;
 	}
 
 	d->mask_buf = kzalloc_objs(*d->mask_buf, chip->num_regs);
 	if (!d->mask_buf)
-		goto err_alloc;
+		return -ENOMEM;
 
 	d->mask_buf_def = kzalloc_objs(*d->mask_buf_def, chip->num_regs);
 	if (!d->mask_buf_def)
-		goto err_alloc;
+		return -ENOMEM;
 
 	if (chip->wake_base) {
 		d->wake_buf = kzalloc_objs(*d->wake_buf, chip->num_regs);
 		if (!d->wake_buf)
-			goto err_alloc;
+			return -ENOMEM;
 	}
 
 	if (chip->type_in_mask) {
 		d->type_buf_def = kzalloc_objs(*d->type_buf_def, chip->num_regs);
 		if (!d->type_buf_def)
-			goto err_alloc;
+			return -ENOMEM;
 
 		d->type_buf = kzalloc_objs(*d->type_buf, chip->num_regs);
 		if (!d->type_buf)
-			goto err_alloc;
+			return -ENOMEM;
 	}
 
 	if (chip->num_config_bases && chip->num_config_regs) {
@@ -782,13 +827,13 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 		d->config_buf = kzalloc_objs(*d->config_buf,
 					     chip->num_config_bases);
 		if (!d->config_buf)
-			goto err_alloc;
+			return -ENOMEM;
 
 		for (i = 0; i < chip->num_config_bases; i++) {
 			d->config_buf[i] = kzalloc_objs(**d->config_buf,
 							chip->num_config_regs);
 			if (!d->config_buf[i])
-				goto err_alloc;
+				return -ENOMEM;
 		}
 	}
 
@@ -796,7 +841,6 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 	d->irq_chip.name = chip->name;
 	d->irq = irq;
 	d->map = map;
-	d->chip = chip;
 	d->irq_base = irq_base;
 
 	if (chip->irq_reg_stride)
@@ -814,17 +858,9 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 						  map->format.val_bytes,
 						  GFP_KERNEL);
 		if (!d->status_reg_buf)
-			goto err_alloc;
+			return -ENOMEM;
 	}
 
-	/*
-	 * If one regmap-irq is the parent of another then we'll try
-	 * to lock the child with the parent locked, use an explicit
-	 * lock_key so lockdep can figure out what's going on.
-	 */
-	lockdep_register_key(&d->lock_key);
-	mutex_init_with_key(&d->lock, &d->lock_key);
-
 	for (i = 0; i < chip->num_irqs; i++)
 		d->mask_buf_def[chip->irqs[i].reg_offset / map->reg_stride]
 			|= chip->irqs[i].mask;
@@ -838,7 +874,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 						     d->mask_buf[i],
 						     chip->irq_drv_data);
 			if (ret)
-				goto err_mutex;
+				return ret;
 		}
 
 		if (chip->mask_base && !chip->handle_mask_sync) {
@@ -849,7 +885,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret) {
 				dev_err(map->dev, "Failed to set masks in 0x%x: %d\n",
 					reg, ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 
@@ -860,7 +896,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret) {
 				dev_err(map->dev, "Failed to set masks in 0x%x: %d\n",
 					reg, ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 
@@ -877,7 +913,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret != 0) {
 				dev_err(map->dev, "Failed to read IRQ status: %d\n",
 					ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 
@@ -901,7 +937,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret != 0) {
 				dev_err(map->dev, "Failed to ack 0x%x: %d\n",
 					reg, ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 	}
@@ -923,7 +959,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret != 0) {
 				dev_err(map->dev, "Failed to set masks in 0x%x: %d\n",
 					reg, ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 	}
@@ -932,7 +968,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 	if (chip->status_is_level) {
 		ret = read_irq_data(d);
 		if (ret < 0)
-			goto err_mutex;
+			return ret;
 
 		memcpy(d->prev_status_buf, d->status_buf,
 		       array_size(d->chip->num_regs, sizeof(d->prev_status_buf[0])));
@@ -940,7 +976,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 
 	ret = regmap_irq_create_domain(fwnode, irq_base, chip, d);
 	if (ret)
-		goto err_mutex;
+		return ret;
 
 	ret = request_threaded_irq(irq, NULL, regmap_irq_thread,
 				   irq_flags | IRQF_ONESHOT,
@@ -948,35 +984,12 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 	if (ret != 0) {
 		dev_err(map->dev, "Failed to request IRQ %d for %s: %d\n",
 			irq, chip->name, ret);
-		goto err_domain;
+		return ret;
 	}
 
-	*data = d;
+	*data = no_free_ptr(d);
 
 	return 0;
-
-err_domain:
-	irq_domain_remove(d->domain);
-err_mutex:
-	mutex_destroy(&d->lock);
-	lockdep_unregister_key(&d->lock_key);
-err_alloc:
-	kfree(d->type_buf);
-	kfree(d->type_buf_def);
-	kfree(d->wake_buf);
-	kfree(d->mask_buf_def);
-	kfree(d->mask_buf);
-	kfree(d->main_status_buf);
-	kfree(d->status_buf);
-	kfree(d->prev_status_buf);
-	kfree(d->status_reg_buf);
-	if (d->config_buf) {
-		for (i = 0; i < chip->num_config_bases; i++)
-			kfree(d->config_buf[i]);
-		kfree(d->config_buf);
-	}
-	kfree(d);
-	return ret;
 }
 EXPORT_SYMBOL_GPL(regmap_add_irq_chip_fwnode);
 
@@ -1015,7 +1028,7 @@ EXPORT_SYMBOL_GPL(regmap_add_irq_chip);
 void regmap_del_irq_chip(int irq, struct regmap_irq_chip_data *d)
 {
 	unsigned int virq;
-	int i, hwirq;
+	int hwirq;
 
 	if (!d)
 		return;
@@ -1037,24 +1050,7 @@ void regmap_del_irq_chip(int irq, struct regmap_irq_chip_data *d)
 			irq_dispose_mapping(virq);
 	}
 
-	irq_domain_remove(d->domain);
-	kfree(d->type_buf);
-	kfree(d->type_buf_def);
-	kfree(d->wake_buf);
-	kfree(d->mask_buf_def);
-	kfree(d->mask_buf);
-	kfree(d->main_status_buf);
-	kfree(d->status_reg_buf);
-	kfree(d->status_buf);
-	kfree(d->prev_status_buf);
-	if (d->config_buf) {
-		for (i = 0; i < d->chip->num_config_bases; i++)
-			kfree(d->config_buf[i]);
-		kfree(d->config_buf);
-	}
-	mutex_destroy(&d->lock);
-	lockdep_unregister_key(&d->lock_key);
-	kfree(d);
+	regmap_irq_chip_data_release(d);
 }
 EXPORT_SYMBOL_GPL(regmap_del_irq_chip);
 

-- 
2.51.0

