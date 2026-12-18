Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579703;
	b=4kKlM8Np7r9yeEcrAodfVZNp8iHg4kZpYbisAeFrSAmF32jJvtENM6cTDaj0pSycmREd
	 VKMFbxEY2jmyfGRtjQZlHE/MdcAyyrr6qCkOWm0YhHneluMO+DIc1f3ijBtJIISlF5DXR
	 EAwmAxtuBdKzrcEsU18wP0XL1aRS3wttXt8A2C2+a984RqIJ1f9MPFjmUEkPWEhOUsa83
	 jifpCH0SorGJRemg6TCi6XsjeNS9qatuI0ajpTA9eCFS5st8RuYffjUGTA3iBl83CjD/O
	 0215xTDJaORizZSrSiSbIaCQ0DmhCkrYgEpSMi2r44+d16uypwXl4h1TT6/7sydRWIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579703;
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
	bh=RRBYesGhzLGWuqNu/ezK3RTwLIRwyfq5EYxK8xlaqnQ=;
	b=iW+qUJxpXsWlOu8FizF9D9iciSui9gY7Q8Onc//Kzg7ERwgHl4ZXmMprSX/Pk/0esc4R
	 2RIdWKyXk3F//ka7xofi3ZaPe+xVTpwoPHrBTVzq/otZl7701lW16qcRE7zNj02hCplUK
	 y8FD04oyQlSDdYlIx0CqkLYIwM0TpmAYAVCT/KzZbwwLk1G/1pnV1tA18w0THPFSB+R1J
	 bO99ppqBk64EUrtlqUicJaQ9JMOwqu4r20hE/KsL6Sx3/yBY1kaK2S3vDA1+B0OzO9X9f
	 hCrvFCcGbHqix49adrnZxuUhiQRKHCqQLlHbUUFqahVnC63nTMqcDnDOUvekXGBGKFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vGs2LH7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.63
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013063.outbound.protection.outlook.com [52.101.72.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7557606A682
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 07:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7557606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vGs2LH7I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ibHok/EUEmqsAZA4hH7ChuYyZti/jLmmWK43M00XHqnAAps8XEIN4KtitH5d2evVPzJGTnDWIbR5e0XvGE60D+SGmXZkxBRbWg3Vf2xzywsvurkPZGeOjZwga55CjIIzDm1dJ5lCrCd1Y3lMp3xed1VIYIcIJmSiefrYOGZbozSjbRFjJ8ypraUzvUHxaMSQGt74Fnl5atFAa25JNqszqmVRAP8xrrDJyFhCzIfRhFYuFgKTvhFcB134BdwoUyj7QBrl6b1+TsJF+56W1+/F9Mnebsro0idQqElCSoVlnVSP+rEZovFmOJU6fCpJhOaiNhMsNITPu9j+PqHqZYgRsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RRBYesGhzLGWuqNu/ezK3RTwLIRwyfq5EYxK8xlaqnQ=;
 b=IRrBPS7G7Fj5ZNzJgOKi9rZAKGjVzIkTTgJ5sswGvc9WeqDt1KpF5GFOaqJtU94OIQGJgCWgPRPWN52xjyo6ObEMvQiZlliXUKQcJUJLlrD0cfdOYNPsIomk3bUAluyl2+ax3xKY3zpJME7C7AU7cz7r/NU+9PJhPedKDw/zS6XIacLnViKLIJU9Zmzwkn+C/W6rTHVXAojuZ1jhPhETiRwwHWzawehe0I+hv+ce3WESL+92ebHghb+RJ95m7qT/Z+BAc+nimnsS3UZ67qxelsxjuQSt88w00EOLD94jTicpB5tdoOfS2Czq2d0Oecncdv5iE13Pz87J/qq/OheKnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RRBYesGhzLGWuqNu/ezK3RTwLIRwyfq5EYxK8xlaqnQ=;
 b=vGs2LH7IWhmn6InqAXNz/n/EpRNaDkmwN3OxbU6HQsUSUHBjgsSo3zi9JbCPFoW6YOMxP2XUQV0cr7oIZJP4kdf/DmRrwKWRGv7nKNRp+OY+CgIlsknp9W9Ff65EHZiZQKtRd0vuyq1ZpR5MQr84Eqp9hijH/HDdDPcpQ+9gA+Tyz4pG0yRg22Fxga44w7sKD3lci6TeRYO7pBWad0WdXLNL8PjAyZPZAZXzlEZefKClLVBJen3w9XlHY8v2Ho4FRNs+zddxbVkfbLprwKSlIIKwGv69y1K82vhGQRSYfKMUGYkgYlJVTKpr1dComRyXpF2Wv006LDlLYaxoIj3/+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DBBPR04MB7707.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:41:02 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:41:02 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 18 Dec 2026 15:36:04 +0800
Subject: [PATCH v2 4/4] MAINTAINERS: add myself as a regmap reviewer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-regmap-misc-v2-4-1ab2fc65b3ae@nxp.com>
References: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
In-Reply-To: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI2PR01CA0034.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::9) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DBBPR04MB7707:EE_
X-MS-PublicTrafficType: Email
client-request-id: b21c438f-29b0-4051-97d6-026cf86ca412
request-id: 0e390452-4d2e-40f4-274c-08df5cda43b8
X-MS-Office365-Filtering-Correlation-Id: 0e390452-4d2e-40f4-274c-08df5cda43b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|19092799006|376014|366016|22082099003|18002099003|261021121427099003|10067099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261022105027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	f07jqmOtgeagAq1owjeh1M5TMByo+COLyB1SPc2VHEhHJQXDj8Umk63N1VxDgamliMuc/cL43upqTE3OFDB+9AH39WZ62PYYQ6FR9/2JUqxIkmpbMxH9/iGBl28KZaOvuwkSyyf4Y1Ez3UuhYLB8dg9vEwkdZUoGMBa9Gfa6FVrC/BllO7JLOBZLDo26s9NdeDcXq6yZV8Cdv/orRNimaeRH9NbPgso6S3Od0ta1qrykfm71jDVJWsIGBNzE/JKBxi9MjSaWySsrgZHmK56ao1oth4e3b/bFQ+MppIfHCiUPV1xgZOv6Znmbn7BPgC6tvxMZcghJ1J8wsKxCkz4ESUnaJ1rRBTNyDc+3ausuYpLIDr3eJwD1o6L0zDpP6y0966g5aGZA7QENpoU1Wj5wJE3+IQnIjZRSkhq6Pm64RZ8qzEUQRn6+wvxZZOj/ScCpehYnMDuAyVXYwg45Ndl5ix/X69xZDne8goJsALrIwyXWv4ciC5JTlOpJvVUBN4mgSIBxpORxeWWPq+dzVP0ncZekWicrzxvfQcmOMaJvgd20LS1G0P6KQNm2Gary6N+n89OsAdos8MTwoAhk7Y66KH0YBs/WVVzXn9NMmpgJTtrAA2pOsQ8VRXKKU2PlRahyO5kBArboQbodzLg/x7zjIdFi2lPXJIYvZ7zXawAlZcQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(19092799006)(376014)(366016)(22082099003)(18002099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022105027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TExFM3dyTkFUS0JrTGM0dXZFWWtWNjZ1MEw4ZjByQ0twallrZG4ydUMyOGk3?=
 =?utf-8?B?djNhanVCRkIzbjgxbEZxQmVrdjRFNmd6cXQybm83VjIwZE5qdjFlTE5hWnlI?=
 =?utf-8?B?cUFRY2lxenlIbVFDVDZXVjhZeDNXY2tVMkgwaVF6MTl0aWY3dmZzZ1B3eDl0?=
 =?utf-8?B?cUV0Qmp1QWFXVEZ5WGgwVmlVdnFVZGVpNkZCYUVPYWtvN1V6LzdzU0VBcStM?=
 =?utf-8?B?VEIvU2o4OTdPRk1WUHF1bGVSc0JRNTJmQWpIVkowelk1bVBla09aVnRCbzhF?=
 =?utf-8?B?UEJVNFg4Z0hhNUluRUd4d0FJcll6dGhFYlpDUTVjbCtJajB2WXVSV25GM3Vj?=
 =?utf-8?B?U2ZZNTkrcHkxL3c5b05qVXJDbW5tOUhzMURaTjVrZkZucWowOFN3YTQ2dUVY?=
 =?utf-8?B?T1YzeXJwYUpmbzk1WmNZczNqa0ZJaTM0eE5RMHl6QU80a1Q1RUc3Mnc3QW9W?=
 =?utf-8?B?b09MZmEvYlBQU1BiR3lSZGdGUVNRREZqNkN2bjJFUHl2aTJLWm5BK3lsSEFB?=
 =?utf-8?B?dytFcTBWN3E5TUlsNWZDWGlNRGFUa1IxejgzaEpsalJpSSs1dzFnT2J6ajRz?=
 =?utf-8?B?RHhGZi8rc0N5aUxIaDh0YmhoSGNPVm43OFpacitBWDN0QU0waVV3bklJS0NG?=
 =?utf-8?B?OGlnM2Q5WFZ3ZTRLcjRwYlNCRTlqN1NjRDRJdmxkMkhDZXRxekJXdnBBcnda?=
 =?utf-8?B?NlcwR1NQZkRrOENIT3NUaStyenNaRHJPQVdxMHZBOXErWWovSWZjUE85Q3RG?=
 =?utf-8?B?bXR2SWd0YVVlZ1hPMHN6UzBUNlVadi81NjAwVmozRCtqd3VMNUREUkZ5TGRY?=
 =?utf-8?B?WGJGeExLaG4vT1h2ZDY2MXJCK1djZUdIVG9KTHBHeWtxa0RqN29FdWZDaWRa?=
 =?utf-8?B?TUR6OG1qWWE3VDJEcTZhM1U2MnZGdTdrWXQ5UlIvaHl3U2oxZyt0bkJ5ZHpN?=
 =?utf-8?B?ZzVSOHZKS0NBRFFGdDN5cWY1YXFOZm5RUGJsb0VqK0hDK3JFVy9UVmNKSC82?=
 =?utf-8?B?ZFh3Rml6OFluT3BZbVhtNEpnZ3NzakNabkN1alhlV0lLQkRtcTlWTm5vWk9Z?=
 =?utf-8?B?dlErT1hEcTdKSk5oNTlWUGVlV01lQm4xZjcrbS95aUkvTW9uZjFtcEJqaFJW?=
 =?utf-8?B?WU5HT0lUWUw2TExVcFBzeStGWW1haUZOR1h4R3VmT2dSS1FxUlFSd1IzdWwz?=
 =?utf-8?B?NUl0QzZnSmV5T0VXRnp5Tko1R0xzem4vbCtEYzlPKzJna0hsbkQzTjFMMTBU?=
 =?utf-8?B?UEFqTjU0bFh4K2hPVGhLaTZiY3VTdWYrZTBlWGp4Q2FhMURCS3VrNmY2aUNG?=
 =?utf-8?B?MDZwWjIrdTJrNm1kOU9zVkRGRmJ5U3dkdlBsd0J1RW1NdXlkbWtQYUtpblNu?=
 =?utf-8?B?MUd6RG5raS9YamxWN0xLUWM0MUNFNEtndnVybURSY1pvTU1iK3pzZjBBcmlw?=
 =?utf-8?B?Rm1ISmxYQXpVWGJUbUxhSVBOYkE5MmRBeit1dUQxbXdxQVdEN3FoMUdlekxl?=
 =?utf-8?B?b3NzbEVWWkR1Nkw2MkVvVTVkbEMvMnYzeEZtNWVaZ2Q4RXR5cit5TDdlZ0Rv?=
 =?utf-8?B?U2tqN0dQRXQzREFHd3JJOTZBMm5lbEpGVy9iN08yTGttZms3WUxEbHBzeEVw?=
 =?utf-8?B?ZThmbWtCQXo2aWxLbkJMdkkycEZ5WGxqSzY1bE5ubXd4UFlsVFdjS1ZtbWJq?=
 =?utf-8?B?blVBRGpiZlJlekltMDMrQ1p1MzdYUFRwUXM2cmlWTDJSSFFmQjVWK2tJcUdu?=
 =?utf-8?B?UE9meCtnTzU2OS9FVjl4elUvdFA5dzlLUlJqMWZRenpkSlpuZklGVmFiMldS?=
 =?utf-8?B?cWhUVEMxTi9WTHJLVU41NnV0akNuREFDRDl1N1padWpuNUgwU1ROOVVMdHAr?=
 =?utf-8?B?ejBMK3JMSWFQNFphRHpXQjFSbzM4YkQxbVZUeWxTLzB0KytRWmJXZjlWbUQ3?=
 =?utf-8?B?a0tqaXVvSGFlRU82TUsvTy9ibkdPWHJZc2g4SmQ1NEVGajhhTjMvZXJMWGdS?=
 =?utf-8?B?bEdyZFo5dFJHZnRxdFhpUnU0NmdEYnhSc2FVOEZsSUw5QjJod0gxTXZZZkhG?=
 =?utf-8?B?YzdxanpOUFlSbnJGY1NtNDdHM0l2RERMbDRBWGpqelBHMFh3bXZjNDRXYzJC?=
 =?utf-8?B?YTRZdHdJN3ZERmNmWHdKa3JxOW5OM3pUZnZQWWZxNklYa1BIU25CdkRQREp1?=
 =?utf-8?B?UitHbVJ0dXBSNEozYkl4SHV5S3BocjIzWjJCRTVzK081QU1XWUZ5NXduZ2E5?=
 =?utf-8?B?Tk5HaGdFelRLZTJLTENNREFwQ3ViSlBnMXQxTGsvaHFYdlI3ZS9IR1U3ZCsx?=
 =?utf-8?B?VDA4aUZPME1kemI0cTRsVko2K0lBQzVjbDVQdFhXdzFtWEt0bGpPYTJRN2Ft?=
 =?utf-8?Q?8kMNYgNnXA3XdM8t0tOFnhl6d4rryf3CaBq9D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e390452-4d2e-40f4-274c-08df5cda43b8
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:41:02.0213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q6jRrqO0l9FFWimRuNkVfZVABvuHYATuDrQImXcKsBvkBcpo4/c7LiCw+ku6j7hs+W4acmopy2OEJvaUIc9ES8qVR+BFWI2IhpMCMHC/D8iTpr5lmYJMV1rZtZp1IpeJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7707

From: Peng Fan <peng.fan@nxp.com>

Add Peng Fan as a regmap reviewer.
I have contributed some cleanup patches and fixes for regcache
reinitialization and I2C transfer limits, added KUnit coverage for bus
initialization limits, and reviewed changes.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 20b3077703bf..76863752f7a1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24081,6 +24081,7 @@ F:	kernel/relay.c
 
 REGISTER MAP ABSTRACTION
 M:	Mark Brown <broonie@kernel.org>
+R:	Peng Fan <peng.fan@nxp.com>
 L:	linux-kernel@vger.kernel.org
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git

-- 
2.51.0

