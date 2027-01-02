Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798891262;
	b=xF6fsMFeA4MhkzT9hLsmiUMuPXGIw0P2WrGP964xiFz1GFFmjuVYkn2l9oUY4E4uIA0P
	 sl8nElIrBCCETpOSuqevQardBQZqhBSgCp84SVbM433umHZC7pCLXlXbxF8FV3BUIJN30
	 nfWAFH1bV8YKyEM/upLJByMcASbuKY/UFv9wmv8fwXZX0Lu5zVO0flsLc/fFbhTWuTYzm
	 AETUiHRUxTjb6nrCYghBu8qHjGheLNiYPPqE5KyOFwY2e3GcQycanc9GYEE1f1lSDx3bF
	 2QVaKSUi+AsphZSe2Y/UALqA3pfrOohf/Y14Xb3GYIZNTCOH4C+m7deAlvFfJS+iJNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891262;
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
	bh=z72Z5emMZH/NzUcwnQiUmmnToeBBvgEdjFgdiclGzYg=;
	b=Zblz43KMDzusf0Cofu2Xb7aNltxF11C8OuiYPZvud+Wj7SNEyCHBYypb5MKAiJYzjVHm
	 Ij+MWbBFT5zu8xyKdyRGzI7Pj/WdaRujXu5OjhYuxJinHlLhkJKn4guxhvsSMFRsdZ/h2
	 NrWJGPd8uYgD4j8ktGGzoOGuDSb3gEDUZKyutc925VmDMk8A0H/H86MFfxuleP1UneLBs
	 6JEbAWDZLKGEf4FrurHBCO9cpygczPSyhGbn/wj25eKw+Wh2gb1URQAgEIdCX+mCAr5i/
	 7BxiuRcHfXrQDMRbW6ClVCCmqDTD8UzQhrV9kMS4PPK4Jq2aEBnuoxy2ztqb2iof7jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XevFfNEq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.1
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013001.outbound.protection.outlook.com [40.107.159.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700FE606A68A
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 12:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700FE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XevFfNEq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qbJd3upvleVcaia9kfhuRqfVb0QjGY35vfasMT8d5xEzEQSHMMGRmvaxiWjxdA/rM2OYoWWvjcLxJt1tn3HWwyQuTLHZtFNqxt6YpvQktKjYYbeHhiQmsbMHI7McgP3W34AurP49XvVSb3E5ObCKgfW4KqqtGttmeGgNKxAu6V5/ohyyj77mv/Kv5spt157e8Qeh816kU73at1oWplg/czskv1E814gUIgNK7rfdRXE871PcmCXoq2WgUgUsw89fY03B7g/chbamG9e/FnM8j769l1oHYd6p6Wnh1CbjYcxUZOMkrV4fVX5BIZTd4rAtfb8YTk2124NMyAp+G8ongA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z72Z5emMZH/NzUcwnQiUmmnToeBBvgEdjFgdiclGzYg=;
 b=sQom6g2lt3P0isIoD4laALD/663ALvKNGj0R39E7k9qbUDsuVZ4rUisdfBXIrLMlsIDMDCVraKpIRyrrewmlympDnWnIG0BHfbmlfMdl51+fVAQ2c77XGW29WR0lHMtdbh5v1HWNA6VF39I7DpMfAicw8MxSkvoXqveJuSvyewSCMWYuJX4CrlkjoionKcyf0wnenGRhnA6EwdvmJHeM41m01xgNQBFrW/0PYjdoD42AGbDo7XIDGrlLCYHUK86f2KezO0/6etqeCT/DtVA+VTxw5sHWSKsthCbuctfwZRYMkolUpGju6V/lNW5XcjnmQDomDNBbHacEnh+YF1PLlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z72Z5emMZH/NzUcwnQiUmmnToeBBvgEdjFgdiclGzYg=;
 b=XevFfNEqiv5ZsTVHc9K22NDW3qWJZAUwwv8ah79+lChPukvy6BgyqPs6KHUt7/DSE+mf51Uopek1tHwygJphUKlSq7609oo3n6X3xW1zQnJ4dOp7ayu079EfBwDYhqcQr8DF4CX3F2W+GRwRi0P98Sq+E/YTi/Fdf7IRxnR1bu3FzpdivEI7wtpMTsmt9RbV1Ny1a72jy2rdVLLABtuVmc1Pw0ksJT8d6yrBisBfoGLqUUj2Cogf0PksiWGD8/x5tOAMY7z5r1yYroT4BiipQiphjz3mBIRsvK4ZUWkagZPjrkGoEHlg/lYHDXdYPqyQe2tkSPc+lAO+ZG3Ugr+lWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by BR0PR04MB695743.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 2 Jan
 2027 12:00:57 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 12:00:57 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Sat, 02 Jan 2027 19:55:53 +0800
Subject: [PATCH v3 3/4] regmap: irq: use cleanup API to simplify error
 handling
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-regmap-misc-v3-3-4fcd07bf7cb6@nxp.com>
References: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
In-Reply-To: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2PR06CA0244.apcprd06.prod.outlook.com
 (2603:1096:4:c8::15) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|BR0PR04MB695743:EE_
X-MS-PublicTrafficType: Email
client-request-id: 36a7488e-1501-4c4d-b969-c38710ba518e
request-id: 815e1ccf-8d25-42ee-13ae-08df68c80f6d
X-MS-Office365-Filtering-Correlation-Id: 815e1ccf-8d25-42ee-13ae-08df68c80f6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|19092799006|23010399003|366016|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261026130827099003|261026135527099003|261026140227099003|261028144727099003|261022113327099003|261022105027099003|261021135927099003|261021130227099003|261022075727099003|261021123027099003|261022115727099003|261021133027099003|261021121427099003|261102123227099003|261102130727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	1Hk5q1YEy0X8Avs0LXMA8rzIWk5pNDzNhoYkWWr4ec1ysMyzPvEWICIvshV7+s//dDVtYT7sTlJOPgjHgs4ZtnaVyFiunPiQU4p0MqfpZ09TYFYPChSm0LcGPc+CaJ4xjZ+OBnQ+4bQ+c7Ps3eiTOaSpGqteEO3vPAjRjGj5AAmo/exLx9rhcJQqDqsBJ+g9n8AQsulkF8Ud9g4W5Ax0k4Z2AAisiEFLMZlMYWnmkJJawvCyA22LyNzcLTBO3O6DtfABBapJHTWHciehVxICD3IphlNyDmXA9R9oUD3DrSjLA0n2G798/FIKe3g8W6fhFNJjwYUFfhMUvSy0oVgF17nWwDdsr5T66qqu6QEwihYsVHDPfJ86rkbeFpvryy4mCBRP0VNjHCLGU98Wp9lC3G6+mMKrDtePw1dJBx9h0N8PL7ZI4wHsCB6lismWWhNl9zmOqn5/wnZ84oi0LpodH/tWXkszTJoaYqQrL8WukJbX/gVM0da5uWIXOgfRL3G5VLNDIUELeMqWtmOxGkUGbs620/jUexcoGoBTC6+oAeWh0YkuhV450MwMo1ev1hRZHoR03ApleDftyIERdxqFXJcTJbjpdQIHGHGCl/YN1z4LToc/v6Yu8cgZ9ZeAdJs22O5EQ3XiNSsl/b53OhCct8NOMwLtLJ+qEaOZej06gPM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(19092799006)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026130827099003)(261026135527099003)(261026140227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261021135927099003)(261021130227099003)(261022075727099003)(261021123027099003)(261022115727099003)(261021133027099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWJya2xEL0VRWjBlRXJDc204emxQZU1ES3MwSVNYb2FhV051RUs0ZXpoODBa?=
 =?utf-8?B?ZVU0Ymt6QWE0bjNCYjdvWTZNcU5taXE4NmJydXlHNlpzTERTMm5aTUFKRy9E?=
 =?utf-8?B?MmtHR0JyaEdEM1Bla2FDYU5YL2diRHEyN0xmb2w2S2w4SzJOUVh4TGlUaE5O?=
 =?utf-8?B?cEx1QmJta2NJWDR0c3pYZXplUi81bGQweVNVZlZGSGI3aGpMRmlwYlVoYWdW?=
 =?utf-8?B?SDVjUzI2SFRuVzlFL3hhK2FObkFjeThaQ3poNktMQlArNWM1aEVreGJOanoy?=
 =?utf-8?B?R1llKzlKY2NTNzJDbnNkUlgwa1VHckdNVlUvRmZEYTYrWWFnZk5TUUpWWndw?=
 =?utf-8?B?NXR4QnNTdFlEWld3R2ZId3RLZzlBS2IxcFZzL1pneDhKSG5ydXpHNjdzbFdo?=
 =?utf-8?B?V1ZQVW1NbHVDNU5rd0xMNnB2NDF0Y3hYRysvVXp4WWVaRGw4Q0U2WS9FbmhJ?=
 =?utf-8?B?aVk5MEtsNWl2QXpLbmFYUFV1RDhRVmxCRUZzd2FRWWhCZjJhOHoremtnV0k2?=
 =?utf-8?B?T3hzZHBnTk9ZWmlxWFczUWRaazhONENnQThheHlEMEZXV1hhYVhTTFhGbnhu?=
 =?utf-8?B?cTNVTkYvcWVvYVZJTnptWlNWVGc5bDlESmNqcFphYmVIOHI0KzhMZGtjQVVq?=
 =?utf-8?B?UE4vYk02YkU4bExyWVB3bU5JUmNNYjk1WWFsT1pKVGRJQzRIMkZrYnlWNWli?=
 =?utf-8?B?Sk9KdzhLVWVoZWh0UC9YUldrWklXQVhuOVgwVVlXRVdKWm5scm0vWWZKelhJ?=
 =?utf-8?B?RDY2aS9OSzdxWVJXNld2Tjl5WmFXZVd5L3ZrVzNxV3ZHTGxWK2pjUU95YWlK?=
 =?utf-8?B?WU00emFuRi9ZOW1FdjJPTDhZckZIa1ZyUXB6VytRV2NTM0xxeHlvUUVDZGY1?=
 =?utf-8?B?dERVcittcXJSS0UzL2F0RytrWkQ0MVVzTTRkd2NrMjh1cm8zOEVTWm05NWZD?=
 =?utf-8?B?a2FMNDQycUJmWW1VbmN2am11MGFwTS9Dd1lYKzJ1aFdsSE1TREN0OGZHeC81?=
 =?utf-8?B?L1NhM2lWUmNGVVIvMGw0a3A3ZlpSRmpsMlJ6VFdCd042cnpIS2E4ZDNBTWZx?=
 =?utf-8?B?dFYyU3lyMWsyNWNQOVhjYWV5M1FCOE5lS0t0SU5IVDhHNzh6cVA5UnhPb1g5?=
 =?utf-8?B?am5FUUxNYmJEYU1FYlpHSW90OTJXTkp4V2Vsdnh1eHRHbkpQa1p5QURrRmtG?=
 =?utf-8?B?SmZhNHdpYkV1UkMxbVBQUWNLenIzajF4SjJGdkRyeVhyMU5NYjMzSHBacUdS?=
 =?utf-8?B?MUEyYXdFbTU4cnlEZVJtSzJSOVl6RVBhOStFdlhaTFFELzRqT0ZFZTZqMXFr?=
 =?utf-8?B?d2xkYmJHaUkwV1hpeFV3MVNFUGt5aGVkZHUyci9rZG9nYU5WK0dYM2Y3djA4?=
 =?utf-8?B?R3czWkVjTVFybzdDQ3NsMThJYnF3aWthZCsvT2lvRi9hd3BHd3hWdnQxM2Ri?=
 =?utf-8?B?OXdxelFaaHJsU1NvbTNXc1ZUUEI0RDl1Y0dSMnk1NHNnbjNGVVlxWEZpMENG?=
 =?utf-8?B?WGVaekh1OFY0N1JHRmpURjg4a0tEWFp0WWJ1NWNIdy9qL1BTem1nUVlCSzM1?=
 =?utf-8?B?cTJuQUpiYnA4VmxXdHorK0o2T2t5WEgvSjAweHpTb0dEbk9penQ2cnNvUEhB?=
 =?utf-8?B?Q2NmQkJFSXd5U1JyYTcvZjlrTm5GK0NDalhuV3FCV0JHSDE4cXp5K01Fb05T?=
 =?utf-8?B?SGRyclVENFJtZTlGclJiS21tVlZYY1l6aGJhb3lzck5hV056cWRHV3dWbUFO?=
 =?utf-8?B?Q2xGVjVkb05WcEduaWtMVG9JUEVtdDJVKzN1a3VEM2FXWDg4ZWtNQUZZczZ1?=
 =?utf-8?B?ZzNocFNtTWlPQXZHMkNTSGQrMHFyZnZoMURhSnV6NkQ0RUpwaFNtV3VsbWh2?=
 =?utf-8?B?QkFzQ0RPNllwaVM1MWdlTTRPZlQyaHlNMjl1a2wwczhPbUhadkJVRWh2cTd6?=
 =?utf-8?B?a0lQUmJ4aWNWS3hJT1JMM1dwUWVHc0hQcG1XdTVGT1hpUEpDNm14UE8xRkxs?=
 =?utf-8?B?MGJKU2lqekdWRjVha29VeVN1Nit2S3ZZbmNGM0kxdjFRNUZ1TVJTVDhkdDM1?=
 =?utf-8?B?UVFJWURFV0FLT0c5WEQ1aEVHa3MwTDRDajJ5SmtvYytqK2U5YzhQNmZLWG1P?=
 =?utf-8?B?b3dNc3MyN1BQblZmbXNqK2IxOWYyQTZTSzZYdjlPaGhnN1VTeVYrTkNWWS85?=
 =?utf-8?B?MXNVNFJlRHVFdU5DaGZIdXppTU0rQkxIL3RRWHJERlFkZlo3UWRuRUtWN0or?=
 =?utf-8?B?SXhzeWZuWXI5SlFnVFQyZXlyN3VCaWlTTDVMQWdLV3NGRFplQ0ZrYm5yREdZ?=
 =?utf-8?B?VkZ0ZC9EVWtsR1BheDREek40WkZZNW5NTXZWN2FnUHlUUEhwQ21QSGVzcDhy?=
 =?utf-8?Q?QV5spzVZQu4JRuc7RndRR0PCoHgG6EMgVP6p8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 815e1ccf-8d25-42ee-13ae-08df68c80f6d
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 12:00:57.3979
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mr+ZJbhJSe628tfePSyzNse40lSoyZkH+/aFvkQCkmyuJX60ws0KuyprJR5nQj6Af8796sMqhpmIph4uAK2kaxah3EAYcmufFNL5trE+bqafF5JdN68hPK+jbgFwM2RW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB695743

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
 drivers/base/regmap/regmap-irq.c | 149 +++++++++++++++++++--------------------
 1 file changed, 71 insertions(+), 78 deletions(-)

diff --git a/drivers/base/regmap/regmap-irq.c b/drivers/base/regmap/regmap-irq.c
index c8fbcdf8f168..29ab682753fb 100644
--- a/drivers/base/regmap/regmap-irq.c
+++ b/drivers/base/regmap/regmap-irq.c
@@ -663,16 +663,48 @@ static int regmap_irq_create_domain(struct fwnode_handle *fwnode, int irq_base,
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
+	if (_T)
+		regmap_irq_chip_data_release(_T))
 
 /**
  * regmap_add_irq_chip_fwnode() - Use standard regmap IRQ controller handling
@@ -697,9 +729,8 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			       const struct regmap_irq_chip *chip,
 			       struct regmap_irq_chip_data **data)
 {
-	struct regmap_irq_chip_data *d;
 	int i;
-	int ret = -ENOMEM;
+	int ret;
 	u32 reg;
 
 	if (chip->num_regs <= 0)
@@ -728,51 +759,62 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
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
@@ -782,13 +824,13 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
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
 
@@ -796,7 +838,6 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 	d->irq_chip.name = chip->name;
 	d->irq = irq;
 	d->map = map;
-	d->chip = chip;
 	d->irq_base = irq_base;
 
 	if (chip->irq_reg_stride)
@@ -814,17 +855,9 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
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
@@ -838,7 +871,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 						     d->mask_buf[i],
 						     chip->irq_drv_data);
 			if (ret)
-				goto err_mutex;
+				return ret;
 		}
 
 		if (chip->mask_base && !chip->handle_mask_sync) {
@@ -849,7 +882,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret) {
 				dev_err(map->dev, "Failed to set masks in 0x%x: %d\n",
 					reg, ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 
@@ -860,7 +893,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret) {
 				dev_err(map->dev, "Failed to set masks in 0x%x: %d\n",
 					reg, ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 
@@ -877,7 +910,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret != 0) {
 				dev_err(map->dev, "Failed to read IRQ status: %d\n",
 					ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 
@@ -901,7 +934,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret != 0) {
 				dev_err(map->dev, "Failed to ack 0x%x: %d\n",
 					reg, ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 	}
@@ -923,7 +956,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 			if (ret != 0) {
 				dev_err(map->dev, "Failed to set masks in 0x%x: %d\n",
 					reg, ret);
-				goto err_mutex;
+				return ret;
 			}
 		}
 	}
@@ -932,7 +965,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 	if (chip->status_is_level) {
 		ret = read_irq_data(d);
 		if (ret < 0)
-			goto err_mutex;
+			return ret;
 
 		memcpy(d->prev_status_buf, d->status_buf,
 		       array_size(d->chip->num_regs, sizeof(d->prev_status_buf[0])));
@@ -940,7 +973,7 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
 
 	ret = regmap_irq_create_domain(fwnode, irq_base, chip, d);
 	if (ret)
-		goto err_mutex;
+		return ret;
 
 	ret = request_threaded_irq(irq, NULL, regmap_irq_thread,
 				   irq_flags | IRQF_ONESHOT,
@@ -948,35 +981,12 @@ int regmap_add_irq_chip_fwnode(struct fwnode_handle *fwnode,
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
 
@@ -1015,7 +1025,7 @@ EXPORT_SYMBOL_GPL(regmap_add_irq_chip);
 void regmap_del_irq_chip(int irq, struct regmap_irq_chip_data *d)
 {
 	unsigned int virq;
-	int i, hwirq;
+	int hwirq;
 
 	if (!d)
 		return;
@@ -1037,24 +1047,7 @@ void regmap_del_irq_chip(int irq, struct regmap_irq_chip_data *d)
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

