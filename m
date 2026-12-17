Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797472753;
	b=SvEUsV23vYRfegtBIsAsE4sN7Zhv2gieTjoHhkEnrCcoM/VeKrmM7C+LkqHazIkE18un
	 75pP8ShM0Mi51SGPb8WyVtCHYMyFJ9/oVz+nfZXnK4XI/MsXKj2bLyTHulL80xGDTn95g
	 z4SUBl3SPSZnRYdExQOfHMR5hsG+rTcThIVCpMm3re0CMLO4FKhiDnlZzt42S+Dqj3sw/
	 iWvw4QxeU97oAymn24pRvEG4SOtof9yZTMwbsD/eaeiXtrWMBbkX/G43p/1FiGnL0b6du
	 iGhlCeg4+ZU/AfTcNmpK7ahMOlNuqR9fRxCGi3rBM140+wL4HQsRVwYZZT907BVBgbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472753;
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
	bh=cAlKpKXbEEG1wUA3AZkUW6m8C+kEDkR2WikH/dJEZXM=;
	b=aPnxS6pKFMRKGh3WmgmhVCceCtXCv1UzDmM3dHfIHAuiV9K8umwVzgkA1q6TCPiN4OSq
	 h3G6B/BLqBjFhqsaPpoZGyHiTV3zEteM+3xqAYGa4rMae/FM2U3UdQ0FhPOeTdc4Rksr2
	 HDEYuYqJlww/PknYVg0CjFfkgJtoIhbdOeKIReNO9NwkCmLU9swBUG5lVhdZDA5fWiOwP
	 0WIslBn4FF5dUim7aVcZVKxwJy3yGQISQJFl3j3TBjtTXxz2W6p8xqpRz0Gr9C3u6piyr
	 xYf5PgVomRhz1+8dYx0c8vHfAnGuA4AfD5XgRcbMWV4qsNqyTY2Vn7vUS6UZgA7Gkig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sUErnqCO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013059.outbound.protection.outlook.com [52.101.72.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAF3606A322
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FAF3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sUErnqCO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JjD3I0s68/xz8kj3xmXf+4EIsnO3vhfZz9CKUkX5jG56hP2ENNH9ksn2d+EkaKAmSz4I61TlDkATAlSDu0eBwusXlYVW2gRjqsyFyVJhAWAIXBbB1gw7PK0VIu2iCT6R2n7ARnreQat71r+eYH4E78UN1IAwEDCn06D4n0PKRHts2y8YpaKUhMh+iFhaOT3qfF+WZUR7+Fog4QiRlTxx2RUlrGztj8FgKwD6/LluKdxqFgMEEjJZf0fXq7A2SAXuM/6aa1HomBzZlVNn8eS9P2eRbOwFL46olCmFRxOvP4M95I4rThLGWS3hlOPrFvC9zaNv52RfGypNR4lkcC+xYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cAlKpKXbEEG1wUA3AZkUW6m8C+kEDkR2WikH/dJEZXM=;
 b=UQ7fk7iPiR3YMgD7F7OBHk5S/CuVRulfOFl9IKnCMdDvVS9/fQ18q74Tj49evAzN3Bh4DR7bCkUzaM4mCWujFv6KHkHup9OR9UUr3dAV2dzIPPfuZcOT3fpHdo853/rs2WAUvVcVZSlGssc9d6PazehFbKqjEHHLRBlv57+ubohd6q/E7LZhry60UvJfXUMIPcVFOhq8B8LyWML3mC7bwROlwF/85q5qMenU8GHSNrLtKu7MZ3rJtYg5eqe4CmxNZXmKQ3iH1Qm4+JMt6ky6dKBGca4o8O8Bewc/4tBLgC8n8orCRzQQBm8jwbzWRNFQFIr3JrKpJboofxZCJUhA2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cAlKpKXbEEG1wUA3AZkUW6m8C+kEDkR2WikH/dJEZXM=;
 b=sUErnqCOz102JyIqL2ewG6vDZ9PeqnYoAE2/toy3sQYeFt6mLElBdityAEFi/dI4l/22J36y4YM6n4hgcFy+pZsfWzX565Q3RkKNZMsYb5N0aXNwwOphMLdltXdTC9cWSGgqbpYVSBvWVE/3y1/rLrD3t6Ev8ZFxILFDSBB2g4huE/vNJNFlun5dSM66rIk9UQda5QzlZE5NJBGAR9SWk/iyX+Iahj/SePTHSjxPaamU6S6vr/DVs7l1qiL6FJuA87KirlEYNheEMCJmMWZfX97rC5rzY4fiqNkAsWOnbKIpFhvNqyYhLCsyprpjaOwndVOcOJM3DZmdHNQM0+eJ5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AS5PR04MB11417.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 01:59:11 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 01:59:11 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Thu, 17 Dec 2026 09:55:14 +0800
Subject: [PATCH 2/4] regmap: spmi: drop unnecessary goto
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-regmap-misc-v1-2-ed065201eee7@nxp.com>
References: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
In-Reply-To: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI3PR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:4:297::16) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AS5PR04MB11417:EE_
X-MS-PublicTrafficType: Email
client-request-id: b82b8662-c9db-46d3-bd45-5ba8c84ff4b6
request-id: 918c7fe8-2a59-4715-f0e4-08df5be157eb
X-MS-Office365-Filtering-Correlation-Id: 918c7fe8-2a59-4715-f0e4-08df5be157eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|261102124527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DrArIDfiA2798Y8siA/8/ajv0rYtGn9yv70n7TGJ8VfRvDpXtSP3AB+JczVumzwQ/Et3LJi3rqy4UfCvCGNrVnrVcKst+53smI3fxYoe9RjiZNB7AkO/caFnCWe/j/t14cl0MeVgHlGt4MaUdJ1qQCcZkx6yIcUOiLR2NeSR95b2niSZslbgaPPB0O3Lyqv8FxAWavRzGAa9JyMjVwe9TfbzR9mFXXVDcr+czxDmbeXTVovxjgj6rYCcLKMzRKbRU5CcxN3cg/MXENq28PizvqkOANmFnfwxojTKGPTEBF3vn/YqhC2imU5V51TsBZdgsClHSCiVIMVL1+jKsLgnjjOTazRxHhlN4NVY3a1pEjg7pNkGkO1bcK5FvFl/kBnO3+mb9iHcW9Z3I4y6PzVC0QCVSp7cFfs/ODv/kTyzTViKMcebyMsMDCXdiQHhF6Xfltnu60fm9cMOUxXuWRrXv+tNd/on4O8KmCHZ0fyQcNRA+tPlC9FhtYbh35IURHRvhwWHJkSOcERXbduUlPgScq7L1scuZelBfDi+TRZOPsbavo5g4oSHbWggHIxXHiaSLzWsPUMty2R6eBdBuy9csZHtcN8jl6WMlUQml8LinUNL1BcW+bIr8ZpZKYLfAovYKzfUw1MC9B7FC7S7v/RXSk33ANuQkqzuP5GmXwuqTHk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(261102124527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UFg3Ym4vUVNqdi9WMVdxSlE0NkFlSlVtdzVBQWVsSEFvSjl0OWpUVzFlOFlI?=
 =?utf-8?B?QXZCMGdNcU1oSC9oRDdmd2hiWlNET0tSeTA4dzliSlkxcU5Jb3pwTzk5MUox?=
 =?utf-8?B?eEdGZmlQa1cvemF2UEJibFpEL282cjVOTmVUNU1Wc0pHcHJBdWJLZVZwWjRT?=
 =?utf-8?B?cWZpbzYrdjVObjdlNUFkcjBJLzlJSTMydWpGaGQybVRpN0dlTjgzVERPRHBx?=
 =?utf-8?B?VVY4MmhwMm9UUG83R2t5N3NHeXM1TkIwWkpKVmJWcnRpdXExVisvMFRpbWkx?=
 =?utf-8?B?TS9NZThEZlpnLzU4UWE3QnhUbmg2TFlqNTREbkpET004TkV4U3FTaG5tMElk?=
 =?utf-8?B?K0liRmVmem80V21FbThBd0RPRkVOWDNhQTNBeGdGZTludDlLU3FaWUliajd3?=
 =?utf-8?B?UUJoaStpVWhGQS9TZ3FzWE5kd0JGZHNBY3NGNzZkRytkbXB2ZE9RNVI4N1J0?=
 =?utf-8?B?cFB5dHJ5OE5DaGdzbVY5YkhrMC9mRzJLSnhtRkRFMjRKaXhEalNMRGpVQ0w5?=
 =?utf-8?B?aGQ5OC83Tm5CRS9GN3czNnc5NGZkbkl0Zjl4dVRUYkxIdjZaTGJ2TXp4Ykp4?=
 =?utf-8?B?Vk5HazcxZzZMU1J3Tzh3THNyclNLVEFZZnRDYUs1Q09KQm9oS2VNSW9qRXNo?=
 =?utf-8?B?aVBlakovV0tSbnN5UER0UGNNRVplWEd4dmpGclhUazYzU3R5b3FEQTczaFFJ?=
 =?utf-8?B?ZTNSNU5yS21tazhwcWt5Q2lxNkt2VzJsMldrRVpRck9wdk9RNE42NU9seWlj?=
 =?utf-8?B?LzhKbTZOZ2ErcElHUWZ3cGFxUDN5ajZoWjlRMW81OW56dzVIZHlZb1kvSWpN?=
 =?utf-8?B?QmNyeVVpVC9WbHZ5Y0tJV3pCdHRYWlc0S3J5REQzT3N1ZW9lN0VFU3pxdnpx?=
 =?utf-8?B?SHk3bWNZaWU0Z3lycWRISXp2cmxWaC8vRENNZXBLc1kwRmhySGhwNEZCVXFp?=
 =?utf-8?B?cWJWR2hIUHpYNHdCTkxxYmFwQm4wNVkrWmxCc3hZNTc1TUowSVg1d2dQQ3kz?=
 =?utf-8?B?Q292N1ZGZGdIZS9jaUwrdTJPdkhhckFvSTE0OFdFN2RlSUZjV3RhbkdZSmpl?=
 =?utf-8?B?ZU9XY2JIL2FhS01WYUhXV3Bkdi80TFpadnhpWUxWbFdCblR6S1NRYmlEbzc5?=
 =?utf-8?B?cVJ0YUdBMFBLTGVMSkZvT0F1WTBPR1RUcTY0MDJCa3Q3OTVhbDU5NG41WCtH?=
 =?utf-8?B?SEdPR29NSytTTUsxOGtGZytKc2ZrQlRiN1lzUDhnWFlvWEsxWlRHeC9FbHFs?=
 =?utf-8?B?Y1pSaDFjbG1DUVdsY2FxQ2RDd0cvb1JWVnFiaCtCamFIR3g3S0Zuc3hXNVhP?=
 =?utf-8?B?UFY3RlJuMDR5QWp4RjQxZlUwKzVkZ3M1ZVQvZ0xtZVlMZGRMMksrWkpkZlJl?=
 =?utf-8?B?bjVsZ3J5eURvVjdBaXNNUk00SFdQR3NjMWRUZDlOSzR2S0VZMWRRcklnM2N0?=
 =?utf-8?B?bTVibjhaeG1hZ2RUd3U3RjJhRmhzQk5mYi9KdFRSQndhVld0OWF6K1ZMMEIy?=
 =?utf-8?B?L2FWWkZrYnZWS0tvSHdyZVdYNXc1V2hpRlBmMTB3SERKS0gyOEFJSkRVeVhn?=
 =?utf-8?B?U3hUS3E1d1RBM0dqc2xjZEI1YUJ0WUhWSlpmWFhMZXBmRFJTK29qZXR5cmdy?=
 =?utf-8?B?S2VNMjZiVHBDMlEyTkQzbG5oUHlxNDBkMS9ROGE4Slp3d040a0JndGNaNGdo?=
 =?utf-8?B?NE1Cclc4dEF2TWZwMklBa29EcStzSWZMN2YrV2daQnZUbkt4cS8xTHo4enRY?=
 =?utf-8?B?Vk40Z0NSVnBHeWRzMTRmZ29LRDhqZDhFV2F4SS9IT2ZFTlp1UDN3bHVkOWcx?=
 =?utf-8?B?UDI5UEhueUN2a1lON090SHZrYnkyWk10aW9rR2FEZTlXcUtJaS9aK0YwMUdq?=
 =?utf-8?B?cUtSdW03UzJHYWVtOUlNWjZhRkpGZUFOdHlNNGY4T1hyak1janVXazArVEtI?=
 =?utf-8?B?Vks2VmpJak5PTERZTUR0a0w3NWZ4Ri91NGlPd09WZldUckQ4L2hGQ0ZFRkhI?=
 =?utf-8?B?T20vb1lKMm55ckxtRG1IdnlncEt5YTBhWVVLOUdRUm5qdUtRTkR3RFp5VXZC?=
 =?utf-8?B?Y0wvdzBHd2U1YWxBOU10UDVTQ0lZTXIva1UrWTNTNnRhc0ErbndHQXB5bFhQ?=
 =?utf-8?B?LzkyMWVrQ1h0TnZDb0VEcUMwanhrL05NVmZmSE1pSkpLWmMrWjNkbi93aElt?=
 =?utf-8?B?R0xlNHZTMkx6MXNYVDFhSXRMamQ2dzd2dDNpTHE4T0xvRGpKdmtEYXU2dWtU?=
 =?utf-8?B?ZGFFYnZHMHVuU1ZrN3hSR0hmSk9adkpHYzdyMXU0c3ZlNGJHc09JWmc1SUQr?=
 =?utf-8?B?SEYra09QSlVYWWk2M2FYK3Fxb3A4R0ZCUUY3Unh0aEhZTkFiRWhhL3dERWRv?=
 =?utf-8?Q?QD2WYxrASYye12Olh2xlmgM7QhdVzwjPgUAyT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 918c7fe8-2a59-4715-f0e4-08df5be157eb
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:59:11.2075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JFMq0EdAAEaB5ScjyWHOWTmC34AJQt8DsloLWQY+5V9SFg0zXIkm+uf/XMGJbd6ugC9smjOJNtxG1yQof66rBMkQTm1goN9h0wb4Eni9V/ILVzurOHC1dKVRbwvULiSh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB11417

From: Peng Fan <peng.fan@nxp.com>

The err_out labels in the SPMI register access helpers only return
the saved error value. Return directly from the error checks and return
0 from the end of each function instead, which removes the labels and
the now redundant initialisation of the error variable.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/base/regmap/regmap-spmi.c | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/drivers/base/regmap/regmap-spmi.c b/drivers/base/regmap/regmap-spmi.c
index 347bfe9544ce..08efd2477ac0 100644
--- a/drivers/base/regmap/regmap-spmi.c
+++ b/drivers/base/regmap/regmap-spmi.c
@@ -34,7 +34,7 @@ static int regmap_spmi_base_gather_write(void *context,
 {
 	const u8 *data = val;
 	u8 addr = *(u8 *)reg;
-	int err = 0;
+	int err;
 
 	BUG_ON(reg_size != 1);
 
@@ -45,7 +45,7 @@ static int regmap_spmi_base_gather_write(void *context,
 	if (addr == 0 && val_size) {
 		err = spmi_register_zero_write(context, *data);
 		if (err)
-			goto err_out;
+			return err;
 
 		data++;
 		addr++;
@@ -55,15 +55,14 @@ static int regmap_spmi_base_gather_write(void *context,
 	while (val_size) {
 		err = spmi_register_write(context, addr, *data);
 		if (err)
-			goto err_out;
+			return err;
 
 		data++;
 		addr++;
 		val_size--;
 	}
 
-err_out:
-	return err;
+	return 0;
 }
 
 static int regmap_spmi_base_write(void *context, const void *data,
@@ -106,7 +105,7 @@ static int regmap_spmi_ext_read(void *context,
 				const void *reg, size_t reg_size,
 				void *val, size_t val_size)
 {
-	int err = 0;
+	int err;
 	size_t len;
 	u16 addr;
 
@@ -123,7 +122,7 @@ static int regmap_spmi_ext_read(void *context,
 
 		err = spmi_ext_register_read(context, addr, val, len);
 		if (err)
-			goto err_out;
+			return err;
 
 		addr += len;
 		val += len;
@@ -135,22 +134,21 @@ static int regmap_spmi_ext_read(void *context,
 
 		err = spmi_ext_register_readl(context, addr, val, len);
 		if (err)
-			goto err_out;
+			return err;
 
 		addr += len;
 		val += len;
 		val_size -= len;
 	}
 
-err_out:
-	return err;
+	return 0;
 }
 
 static int regmap_spmi_ext_gather_write(void *context,
 					const void *reg, size_t reg_size,
 					const void *val, size_t val_size)
 {
-	int err = 0;
+	int err;
 	size_t len;
 	u16 addr;
 
@@ -163,7 +161,7 @@ static int regmap_spmi_ext_gather_write(void *context,
 
 		err = spmi_ext_register_write(context, addr, val, len);
 		if (err)
-			goto err_out;
+			return err;
 
 		addr += len;
 		val += len;
@@ -175,15 +173,14 @@ static int regmap_spmi_ext_gather_write(void *context,
 
 		err = spmi_ext_register_writel(context, addr, val, len);
 		if (err)
-			goto err_out;
+			return err;
 
 		addr += len;
 		val += len;
 		val_size -= len;
 	}
 
-err_out:
-	return err;
+	return 0;
 }
 
 static int regmap_spmi_ext_write(void *context, const void *data,

-- 
2.51.0

