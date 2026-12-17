Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797472766;
	b=mDbeL+UPC+8JfrXI3UtPI1W3VdIAFNeoTDHWzNoxLXm7RoPEYuROE3KVJ/JIO7BWm9Bq
	 J39WkO16jPzDLSCe+Ecobg7CSauG0DAY0Fn37Zn0rj6anvzYZhwmMxtY3uZwJZ8tLzxuw
	 13IHmfswoobZpcinC6qDuupj8v/ycfIcDq7oxrNNE7I24Tb9Ht0+cGRmsSnPRVvfBri5h
	 LGeoV24Oo6GZQeWtitdZE0rGJlGsS8tquADVdFanw+vmi7gNvU34aZ559ANptVtrIYnlU
	 1Lh5QOwcP9oMcla+zOcMjtnrkvw8+CKwlcTxWOvJECJx4mlE3WycBN3qH2/FPLT4l8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472766;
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
	b=BfU/GzQoWDuiHCOc4vJKeSgmGXGyjohjow8Soo53efU/biXFz40DfRYQGQ+AS5DApcGS
	 nKYcc5t7JRu7PRYX8pnLAXY2ljhiueKbhvWOEwTxeSrSvccFDhhxUNT2n8wYNFhVu2nTz
	 hSSqQnLeDGz0Jw6F55NVfuMDyb+TgGGXkG0+ZpfCbCEw1TR/BnnxZieIB37A1EhaLIgH/
	 SDvQAPxWH7kS9E6RXmq9bKbr9cL2XH1MzBJ6x62YXRJBxPDWaLxiDHFyUQ+PqAguD8aYL
	 8hEPHI6qX2Ve0j2iTM8uPuTLEa8/YJXiVrCnA14n4RjaHDI1TXZChC0bTUMNxqdkXlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=S7ffOUvi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.30
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013030.outbound.protection.outlook.com [52.101.72.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1864606A31D
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 01:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1864606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=S7ffOUvi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZunONadLMov8kPCgkUEA1MEO18ttBOWcODVpFSYzTtLgjVqdMOYFUeZRwFpDU561oN48/BsWJ5gZQ/XDDrltLweqhKWYR6n+hhu791khCTDpygSyFFdlNlvBU2eRyOglmjR6dRMXMcauXIHhVdkldwzei7g3/F6XxbX2JRdgJgvgCpT0f3JNriIXucg3dqYLwSPVIY1k8nX6iD3v1g5nnovXKqcj9dWRj4otNtIkDsN+9PxJO7l3WtJ8JfSIRhL9iExrfTnvdy+8wOuYvhnAJI11Bdb9lbKlXYp1r7th9CPkmw6+PYR3lwR17t66ximWRQvfGnva3gMqtBCRkbT0vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RRBYesGhzLGWuqNu/ezK3RTwLIRwyfq5EYxK8xlaqnQ=;
 b=VdbCEg2ZDgjxhTAfQgQfFgpW2Q8BP4CZWLtHPTyTrg90WRrxgRFZGwju/oc9yH3k+T3BHx9/m4wUO+JddAeGlIycTykQN2cOrObqKbx1XFNJbw4lxLdKsl9x5UwXtvxizi0F5HjXqTddE0xfHzU5tf98MJFrPQe8s3odgIfZytIdTA2umAEwD0TI2VGNs4fauBPYEOSVEUjB94hNjOa2y5AglrTOx1Cl8/s6AyFPb2JFpBpiinsxDtBNMcnMMk8eXh+WAPyf/wj4SD0Ls9GKZdjutWP9k8B2Pnn4VrivcTQ5CQSBWoI6LcvkKALtXbeA8c/7DdSE+K4HO1+i0j7HJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RRBYesGhzLGWuqNu/ezK3RTwLIRwyfq5EYxK8xlaqnQ=;
 b=S7ffOUvi4TiQmgK8RJyzEfL/KxRk9V3a5TtagtXrDqvmRcL/LxVY4s8IjiBkEU1FHujbV80SK+YKCcyzWc/7qzG2PnaRA0Sc8utkYAFlV3xe/zTnom0uXkMC1DR/Ww87m9+U8YzQKhdf1Q8VdVs6TGw9qT7jUcd53JtT+rzNgu1euRbRtHd+wfykNSuvMv8aFcBFzhXMNrAZ8HlRHrD7Dh8VbaUYwrvMx26U+WWxEBGi3RYW6fqrxNuCRehzJsA6G/ra5hBamgWYllKGUfujpkducNwyk93L8wzuoDeztM6l9UMMY34kLMtbHwZqiR17DbsJql7X9VU3Z8W4YRaJjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PA2PR04MB443047.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 01:59:22 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 01:59:22 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Thu, 17 Dec 2026 09:55:16 +0800
Subject: [PATCH 4/4] MAINTAINERS: add myself as a regmap reviewer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-regmap-misc-v1-4-ed065201eee7@nxp.com>
References: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
In-Reply-To: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI2PR01CA0022.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::14) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PA2PR04MB443047:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5bae2615-59f7-4d78-af77-91b28ca4789c
request-id: ec023b2a-cb39-45da-97b1-08df5be15e62
X-MS-Office365-Filtering-Correlation-Id: ec023b2a-cb39-45da-97b1-08df5be15e62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|19092799006|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	BB+S7e09j1eyTQbLeB1xc9XMs38ydLkCpRBDbuL7r9WVFNV2iz/+NrghtMUS/v+1qczNPuNrFd1nMWcIA2lDVElcCi9jX6BRo0MRvc3VWYDnXawcPwcx1wiHb5XAfLdjzphXy414dY/NGuBRMVmF6UJ6+d5WBQpY5ysdpPUBi76sbYnbIT+87/LWvnG7nZseqigdlbqgF6Yd6QZrDj/E9lvMqlWNMEO32GlyxFokaNwv+V1zHPIR+CxWktKB6IdQtBD4U7GNcLIAPs3Bahd8F56Eq1H9DXgDBKWZdHr+BBOPiYF4qWyNMGQU+EjfTN2YdkY5cqYAE0b8AgpsRa3OJEJA8ZI0bCIZgf9ykRTwkHnpnECVGYZWnA+PePhJAIzawM3eB5QP/rN1jjqWSJSzrrg72wdtaInZyrGScLioOnV8N7ljrYd1OOaljK8VQho+QWIcLo/0PPk1foddOICTM+GgHuwPTXuJNfujxzjHuSxJgKmo0zo873FDYLHN4wixd3YENkXujvyKtE5OJNvX+NKdUz5ZXquQXQqJtBXuBFIFf0D6eP+L1XwbA+arNLaSAFCMoWjgaIawrkXUdXdgrhjn/QwMeu86X0gjXX0A5Vhn7C6TH0eRmC3Uup4EFpcIcVkx1/0NCie3UM3E8cye47IFu74zPySRI6f+XHVligI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWltVnExbHl2QXErSFVPVmorVGx6dXc3dFhoT0xKVjJTQUlHcmdocGc5b3ph?=
 =?utf-8?B?VmNFYmdvWnBSUnRUa0JndFpkcEdCZU56R2JsY2J6Mi9GSjArSzJDUUN1ejNi?=
 =?utf-8?B?ZHd6YU9NeUFFdlVTY0lualF5cWZPK3NBTmFBazM2RVBmMU85NVp4SDloWmll?=
 =?utf-8?B?QTJ5VExaeFhkVjUza2NHZ1B0T0Q5eUxoV1Jhdy91ZnB5QUhBZHp6aE4zVGFX?=
 =?utf-8?B?ejA4cU9ScXVGc0tKYmxtNmlQbjdxNkVCUHpLOFZBaFdON0ZEUnFqMWUyZmxj?=
 =?utf-8?B?ZjNEZEc2dDltclRySHFwdEordytuU2tOcXl0Y3BIV3lRZE5uclA2UzBqTm5i?=
 =?utf-8?B?RDdwNml6cUhZSTczZlYvS3IvOFNVN0N2Uy9uQzAwdFY2dk5DY3RZZFlURUYx?=
 =?utf-8?B?c0Z0dXZWaDRmam1Da1B5VjdIeFZNOGpYb2pjbEJkTENlM3ZqWU9TS1IwbWFD?=
 =?utf-8?B?MTBlM1pGUHFKTzViS0xOcTZZS3RCdGJhdlRNNm9RT294bkNhZXVkVGlaVmJS?=
 =?utf-8?B?WUxWSjJNeElXYnE0RGhRVFR5cVpueksvbWJ2c0VxWldmL01aUzVNbTdNRWls?=
 =?utf-8?B?TlUzSlRPUG5zU0xtYis1ZHd2ektBR0w2eDZGUjhvamNuOXdEYlltdGxTRWFB?=
 =?utf-8?B?UjNQbkpCeWxBRW1kUlJ6MjZ4VXRBRnAzamtGOGp1U0dab1puMldpOXFidWc2?=
 =?utf-8?B?S0VuWktXcURuNmJad29GSEZ3OE9UQnZwQkVWTC9LRGtITDFieHp6REZDbHdB?=
 =?utf-8?B?ZjJBcXg3SDlLSHVTL0ROWVllZG93cmdQWUx3S0hvWWVvVWYrUU95MFFRN1B2?=
 =?utf-8?B?Qy9RbkJKWjBldnpuL2plY2dWYnlHOUlGejJkeWpKeHdoSCtBZ3oxdzd2Ulpy?=
 =?utf-8?B?cUdCVDhyUFhXQWdYOUV2VEpZUmFCQTBwbWk1VHN6eW1mbmFIMEhqZTRWMDJo?=
 =?utf-8?B?Rk1KcG51NTlQRlRCeHBEa3RDWWJ5ZFhDc3pHNDJ4MFhuZDNoVGxtZ253WnFF?=
 =?utf-8?B?TWhZZ0R3ZEpXc244SEQrTnhlUmJvZG5pSnRtL2lOWUNuS1lHSExnRzQvb0dP?=
 =?utf-8?B?d1BQZTNTaEZOVzhEblFoUDZ3cFRBb1RwVDhuakJHcUJST3ovUkpxNzgxMXor?=
 =?utf-8?B?U1lxaWlTcjBSZU1WUzd3bjFwUGFMUjJZZHBkWEFjei9YckpOQy9RY1VkdTND?=
 =?utf-8?B?YXBvdVd4dXFjVE1NY3JEQm9LYTh0ZFZUK2o5eDg1UUxDWU9YcDVKOFVXNFdC?=
 =?utf-8?B?bktsOVQvQ0hKTjhiOU5BQm5wNzZJTlRuUWthS3k3TmNiVHp4a2N1bkdSTDFC?=
 =?utf-8?B?SVE3ei9yVWRaeE1xWW55Y01NQ1pTNlUvRTdnK09pczE1Uk5lTkN2M3ZxQm9P?=
 =?utf-8?B?ZjBML1BXUXJKVmV2TG9TSTJ3ZGVSODIvOHVvdE5DN1AzN2lDVXBST1MrdXhI?=
 =?utf-8?B?UXZaOEhKN0swZ2ZIVnZlR3dTNkFOVDVNdDlLbXlBUWlxZThIWnhIVW9Cc2FF?=
 =?utf-8?B?cEY4NmxPTG5jdmdnODc3SG0vRGh1c0MvZStKMnZWbkJFN21MS1VRNlgvVmk5?=
 =?utf-8?B?MFd5Tzc3bnNhbUxHQStWT2NRNkhlS2Izai9nUjVVaVNWSUMxdEFSeFBHbTFF?=
 =?utf-8?B?TTRFT2lHNVpWVHdrNFpPYVJIMldZQmg1d1NrRC9lQUZLb2xTcllTTmlkYXhI?=
 =?utf-8?B?ZDNQLzFNNm5WNnZDbHMwbWdjelFoR1Nwd2NDUEVWTE9PKzhwRlJ6UnVPTnlG?=
 =?utf-8?B?TU5ZQkdpWTFWM3dxcWFPZnVBY2NhR3lINjdZSTZWT2kzUHd3bUtpM0ZwdDhU?=
 =?utf-8?B?b0tJUmp6UFZxaERDc0grYlk4UDJWMzJJZTBIaHNMdXJ1RmtaK25lZE1lZkUw?=
 =?utf-8?B?OGl6UEg5NSttYVc3TllzVnV0YUpLT05iWFp3ZVFCNVBhU0dKUjBacVNTMkJR?=
 =?utf-8?B?Wnlnb3VMTDFOZkZXUzdDZ1NHTjRXYnV1dVNvNjB5YURtYVVQb3RVUHhwbm04?=
 =?utf-8?B?TUJqakNpNTNmY0lIb3hqVkVXSzYrV3ZJeWUvaG5BbkdHN04rTWtYWUJKQUZU?=
 =?utf-8?B?eUtGR25CR0h2RG81V3RUZEpUTWJoQmxWbHFYM0hwSGdaTFZtTFZyR1lGbW9Y?=
 =?utf-8?B?UjRRYjRUMlB2QnFtVGFyMjlMVXRSSDV3c203Z09zWFV2ajNPUlpKS0xQTG5S?=
 =?utf-8?B?ZEd4clVnUkR5SmVpVXQrRjVEaWVybWN3citHekNRTGc2VE9SR1hSbWs5OFNS?=
 =?utf-8?B?MGlXOG1JTDc0cXFnMUdOVXBsVGFBMFFxVWRjR1QxaTFSUG1vUmxibldOMWJJ?=
 =?utf-8?B?QzRWOU5JNzdsTktmQ3dkdlJLR0NBN3pXMHEwczFjM1dVRDFaZW5XMWtPWk9s?=
 =?utf-8?Q?KG1wT0Z+tL2HfiZhz70i85TLUYka6ZVISnMlb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec023b2a-cb39-45da-97b1-08df5be15e62
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:59:22.0108
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: byQjRiHzzJUsbdGGBt48mlgPiEB5BlHvzCdlr2BF9zWIa3HfORYotVAqt2nsgA5so+ha+iXoCpbniPVbJSiIqT/4BE+ZpaxgWXsSI219jmWT/kx1KoK+MDTzrNJIsrI7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB443047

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

