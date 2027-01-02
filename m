Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798891256;
	b=xcwbbdOgoST3cVvlnSp9JVujI5oA548XJr2gl+p+T8ZhlGYbZShdXKbMPAQpkiFaDZ7f
	 2Tx1s0OV2BMrYBkjDrH15XcKayR9gq585CC96Qq2UxY8Jrps8vINcFX3PW7qiKLXSCH8x
	 N5dokjKVMXo5hlyXMzDlazCbnsCzxqGsKfLwcmmSlSxlL7XwEembIqgFwUD9BbTkzPm5/
	 AtTUxSm+WPwL4UjSnYVr0jV1Wj3RhxV6HaLUmx7xgptdhUT4eaRVNt/8K/zSMRO1lU5dF
	 6NPtRU84CiOdk3z1A1SG4s+Yit8z6TOfD0AMuRshVrgobd/h2KLn0y66wU7NWxugWHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891256;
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
	b=rcOgEW4ajDXjXtMPyx4WDpJkzI6HDkGs0+7K99OW6hPmyqlp+e0tL+lDJ1v0SiJEOPJY
	 Jv28T+hB/ZInTWd9y+zIdQ1l9xtzhPJghs3kqVWCdS1lKxyJ4qiN1sqp/KalV7MGorvdy
	 ZocojxL7+3XgjxOTr8pnLV01zLa/Szj6X6B51S316r1RZaXHg3naPr5PpXZJ85ov3puXo
	 X4MSILVb9my9p0gYtY7lmqsN72rYMUD2KW14iFWvqKUpTZ1a2dOrAc8vBqMnlA5FR61S7
	 A3sjXoFBmaCRYO0Gx0nLu6E/vKZ5E5Cu822S/8xu+Bm9G8O4xL6dJwYaf0XVBCKASQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BMlLqLmU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.36
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010036.outbound.protection.outlook.com [52.101.84.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F16606A684
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 12:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F16606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BMlLqLmU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qj4n+yqcZ7+8fogUotkW5/PwI7cQx4CpvBRogL3DMq8NEM2mF4wjkC+eHfQFS3GOijyKYlIQHcn0dEqCf/X5BE6cTu/kQ0H2ILnT0RLM/ZlVb9LcaTMpWiL1LN1fgUJX+aCAtfvkOLVXP7NMobLfrg41fYSc0kGbuyLpFZAvfsJ7XQsPcIuKDGC+JkB7OaTIgaXfDdjbU7N77stNft+vaIFLnNzpiZy4JNDpT7VEji0K+aLA+VDbPIHp5qQaDGDX/itfJXDJFl+lSOPG0xXa8Wkef79cJhQLBuubw28SnRks2phnDJMl1ApwuvY3TdeT6Ah2czAXiVlMt+2htnkadQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cAlKpKXbEEG1wUA3AZkUW6m8C+kEDkR2WikH/dJEZXM=;
 b=eCFm3g7H+eM1rtfU5kjPXcE9RLme+E3BAz9smvHkqwl+QCyVolB3Qmcb5sFHcvmWfpZ/nboqBPi0XigtvslTb4mXBimFKPGJ7IccetDuw1lXwPl8c2HF/TF2nTif3U/Rcrz7N98m3mLI3kB19ySmY3ZjpwlImLVQPT8WKCFyhG0WKrpwMibio2ngb7CIPw8Rt8l0s/n2XhcplLw/pUziM/9+4NW5DLuUPtFd0a4xNFsF44ea9BFUOjrbGc7nLKLJGE38BVCJnBH8nMgWE/V3F45Z7V0JLrPZRxU50IzrKZFn7acZGC5Crl5Xa5VMWSZt4Sg+myXORQS3wX4VyER0BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cAlKpKXbEEG1wUA3AZkUW6m8C+kEDkR2WikH/dJEZXM=;
 b=BMlLqLmUmdK8Yk6YpR2vHEkwQtRtTPmk86EpD/XolcduaDL9ienG9YF8ARuiWeo5heWa0ZWixHVz3+FIgG1BvpL/ylhtw3RCCe7L/OmrHvzKYqNi7NpdVbulJarWJUQS/Ugys8JD/cy70v/wEHCPe0Z8wgm12AXjO/6maqGpkbWdLgwZvWXAfB6HMCBI2mqUuNEsircOdBBUIaaArF5cNgAvJ7EOFlcR6bUWO6jdZyZdAygmZ2a4WD2aw6L1zj6b7LsANjEl0+w7CsFgqOyCLhl+aHQOpOCNrRXEBgJJrYaTiRJtVt+MoMu0Z4HDAFrcmQPUYJCHtsH4cti7p2ShvA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV1PR04MB9102.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 2 Jan 2027
 12:00:51 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 12:00:51 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Sat, 02 Jan 2027 19:55:52 +0800
Subject: [PATCH v3 2/4] regmap: spmi: drop unnecessary goto
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-regmap-misc-v3-2-4fcd07bf7cb6@nxp.com>
References: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
In-Reply-To: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI2PR01CA0019.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::12) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GV1PR04MB9102:EE_
X-MS-PublicTrafficType: Email
client-request-id: a41d9fc2-af67-422c-8dac-2d405d888984
request-id: b1d73b31-a275-4ba9-fc5a-08df68c80baa
X-MS-Office365-Filtering-Correlation-Id: b1d73b31-a275-4ba9-fc5a-08df68c80baa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|19092799006|261223233116899003|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102124527099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	bBavargSEt5wXLmKLRCFHbKK1aPWZh+WC4ufONMzUfPSfn9VUKjuJSE4DwDVIFzo87ZZuzpT7s392Xqejh5Nw1uudaqrOo//dzc3ZrZxBviZmuxyu4ofuQ4l9p29SbREUWfquaZywRDCdJOlpBcxbDEK/wMoui3ZE64xJ0efnYYH2MTA+mNUWJ4nGIh+bXn3DcUplFkWDvp5gTLMscw+kOMVbuus5dCzaAjo8fqnbsZm1+3aR5yBc6I0sV6z00sKe/DbLtj4kG/f8fOZy48kzhGrM4Ps0laK7Pz9PJUvwvOHiKAMswB07tWE+ZNBmgvQtGVdOShJdOUa2qsp7lMM9wNO4p9zXnkpkEqFCmr8an890JTC0tZ33WrIyNJoTi4zSxR9i0NdGn+EitwyscGQ/SzKMSfRDcrcWJG9M88dqyB6wYO4zbVbhkWli06cYtQrLMgK9CMUyQpL6iBhalIZnG2O4g45USwNcRVCtVwKyP1OhsIjSSp1dxSdALkeX1ftcfk65SlEsZ8K1REM0myylNYmoEDqYEQ/C3zjK6FEgKB/8wwaarhnpAs+GWeimfm3F3JdnRtNFFhB6moLZGUCOOH1JrDBhkDKrlDfD/rM8gejglSycxl5n894/M5+qYkPxMXc04wqIuywjDIV2B8jSeA52/R9kYjSkC3dYY+UM+g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(19092799006)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102124527099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZlF1RTNSaitpNEMzM2pzcUJKWkFEWFlPOFBFZ2ZPS2ZZY2wwM09UZHUxZnFu?=
 =?utf-8?B?T3ladGs0UTh0QXB1c2RzaHFXMlh1QWNiaE9UQXFaY3gzR21wdFpPWWNwYUxT?=
 =?utf-8?B?dk1lNGlLNE5acmpnTjRRVExkdXQxR2JCMVYzei8za0swMkd6R3ZVNWlnUFp0?=
 =?utf-8?B?MXpmNEltZG5ZbEdLRjNSVTF0MEVrTlVHZTBoNnkvdXQ2MnlmRFBKc2dWTFcr?=
 =?utf-8?B?dW80MXFNUldGcmJuOUJ0K1JWMExSalJlOTRucjhEb3gwank3L0Vvbks3NEEy?=
 =?utf-8?B?MFFIc1AzRDFoNlVGS0xiY0JWTUdqcG9VZ2ZJaFJHdE1GdzloKzljWm91ZXhC?=
 =?utf-8?B?Zy9YQXVPNzkwK3dkK1FwSHExSXI4Y0hTWnRhbHNpdHZSSmF0cFR4WElCU0Jy?=
 =?utf-8?B?ckxjNzZ3a215Nlc1TGJVeG1rbGpoMEVPZ203eGxwblhjM3YwT3RTTFhhdkxV?=
 =?utf-8?B?bVp3NDNTTEdzaDdRRTlaR0dNc2JjREpDaW90bExaZDZaQi8wcmN0QW9YUkky?=
 =?utf-8?B?RHVNeHhqOU5oOU95UzdydHZaaW9GT1ZpRnltMGpGeXlET2xWTUpOSk9GOXdC?=
 =?utf-8?B?QzlhRXVGQ3M1WlRsWktsS2RQcVR3b3ZOWk1HNDJRQVdvNVFocko5KzFyRDhP?=
 =?utf-8?B?WGtjT1RLY09kNzRSTTdYdS9ZellzS296WHUrMEVUUDBLRldUcmtQQnBNeGJo?=
 =?utf-8?B?K0Y5YnpFQkpGSVppSXNvNFpHV0J1V0tyZHFFNlFDRG1ZT2Iza3JXKzIwM0da?=
 =?utf-8?B?bmFCWWhVbUJCWndjK1NaUVVOUjNjNE9PbXl1dVUrbHRlbVBWYjlPemZhejVP?=
 =?utf-8?B?aXRMZnl2WmwwQUlZVGc1OTg0Wms5aW8wdGFBMHhXclpjSitjb1VSSWVWRGp2?=
 =?utf-8?B?UGtmOUQyV1oyTUFPV0t2ZzJDdGJGOWJDd2hSZUhSQ3IzdkFvcndZUlpkZzBZ?=
 =?utf-8?B?MFhZYWJOT0FwaTRyalVua2pkWlZKSjFGM1FhcnM5eVYxTFpieGtRZnJhWTl0?=
 =?utf-8?B?eXU0M0tySnFZUWlVRmQ1cXlDQWg4M2pIeER6cU9HZ3hqVFBhazN5ZytmNVNE?=
 =?utf-8?B?dS9IT1RHQXd6OUN4NlJEb0hRVlBabU1XNDdJeWxCL3NjQTFwV2VzZmEvOVkv?=
 =?utf-8?B?dDFaYWVyZUw3MmdEZ2xzSTlWVjBvenU4eG9BUUFrV1NYMUMxZXp2ZXZlMy94?=
 =?utf-8?B?enJzT3JCd2ZtSHRKbUZRNGZzOGFBQ3o0ZjNzalNNamVsNHdtcFN6OFFKU3Fp?=
 =?utf-8?B?NDVTMi9YN2lnNG9KMHFiSCtnK2xyWU9GdGF4TExmNzR2TDZUWXVhSmlUUjVB?=
 =?utf-8?B?TDMxUytEbjgrdXJ2UzllOVN0aTBqRTB5VkVXQnVBYTJYM3JvT2JNWHplbVpj?=
 =?utf-8?B?ODkzdWZoS29rOEJ5SWZDSEloREVaNkFFWkRPb2RoSkJkc1RYS01JVkNRem1w?=
 =?utf-8?B?QXBuTHA0QnFDbTVGWERhSW1UMnZNeFZTTEN4WXhwS1lYZHlXY01zZFVwVlRN?=
 =?utf-8?B?MnpyNWNKYVRURmpnZ2R5YlMxekxoc1ExcWJMN1pZbkgzYi9hZUFEbXlUNWd0?=
 =?utf-8?B?U1BhMnh6eGpqanZIOEhiNzhnNWFsVjRJV01sK2I5bjBVVFowTkdhYWZDMUNZ?=
 =?utf-8?B?MjNiRUNxNlFhVUtUNjdERWp2NjVwSDJVdVVSY2wwSXZoRlEyNkVqY3k4Q1RG?=
 =?utf-8?B?UjJVSDcwNGlBWkd6dzF4Z3VscHVNRjBpdC8xWXIyK2txNkw4dDFzaVFWTVMz?=
 =?utf-8?B?bmlpeW41d1lVUm5HY1YrazBCS0h6aWxteTlONG4rN0hNa2tMcCtyVHMzN2xC?=
 =?utf-8?B?cnBIa2x5WGxJZWo3TjdMcTcra2IrYkovQXJLbEpYRkhpZ3NhOG9wYnpFV1Zu?=
 =?utf-8?B?ZmpXWjYza1ZaOExCNThTV2dwaXRxb0l3MjIya1JDUlhOLy80V0V4czhSS2VZ?=
 =?utf-8?B?OWNkOGhaVmR2MGcrNlBXRS91WEVPSWdweC9sYXhmdUhOdllGaTRoSlVYVzls?=
 =?utf-8?B?TmhXM2U3WENBZDFoWkNjVmxlTHVrck1wWG1KWTRDaWhzYjhLaHJqdnBtdEll?=
 =?utf-8?B?U1pzUGwxcVZvTmFaYlMxZEc3VXl5azVUMmlWNVByeUN3L0pqS2VnL2NPV1Rr?=
 =?utf-8?B?L3B2ekp6cC9kMVNwZU1CcVZtZHVkT3BZUTdHTkt4dXlwMDJmMUFpRGdBdHQz?=
 =?utf-8?B?Qyt0Tk02dFkzOFZqT2N4QnQ5Qm8yMTFQN202MXRCcldranRTZytHaGhYUUlw?=
 =?utf-8?B?YjB5a1dDUVVVVjM2RTEwY3ZaQzRVVk55TFY2R0RvY2QvQkQ5QTZNZ3hFaVh2?=
 =?utf-8?B?VXJhL0lFWDJxdHQ1eVd4S29FUUVoZnEyeWE2eFU3Vm1pVGtYK0JJRHAxOXdE?=
 =?utf-8?Q?yq5URWRxDNKrw93yuUK4jwncemznmnd979OXI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b1d73b31-a275-4ba9-fc5a-08df68c80baa
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 12:00:50.9627
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S2AJfRTgwo0J2Bn0ZnwnTn1kDIYezXDW0TTi++muZAkfXvr/QwHYEFAERBEvgYuFRb1+L6j3N4VBUfAl1OV8ZOVkQjBdzEc7LNC5lg2RGctG3zxkgPWLs+MeJM80HPpo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9102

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

