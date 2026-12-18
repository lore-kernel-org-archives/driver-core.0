Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579659;
	b=lb2UW++3joZdDO21mBYx1JOBPV2cikiHUL7D5bjmfdd73g+Xnr/+ziW8Ke86elbxi4F4
	 +5jl/uhas+SJVNYKBmSdGWvv9HwjXhDGzvrAE6/YBAo2HMyeZc2260Z2eejFj0BptX4b1
	 z5Iqrs1PDwzT453cLi4ljEgX7AK5s/Cmm/999AhcolRFFbrydSBERTizbbwdm4Zga8zeU
	 i+oifz9o5qiImWINixR5gPai5lyWiywoK8C8zalUgHcZGpFMvzfTni48DJtichmwtNkoG
	 fQ/5hOIbGryIsdx7kx/e2llRRJhD2Mhn2a6Id+rqoC7j769ESZc7HD6KgyVDaImpxcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579659;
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
	b=gk8uVVcegNsKabMtr04AunQlOwuzbQ1WZH3d865okWnDhPIa8l6AIB+2zhzNRAVa+Z6X
	 N34ea5BuFc2Jwdk+USmIZfUIUkcoQIT6PtZGl0Mu6ZFJNvVdRkWwKbPfCF8YGMAbS1vCM
	 0VfUpenjIiRbHoaXtiwLPcWKF6aWIotxGwNJxMHLmLa1IAqoOOXsoUed6YM3um+Yx8qBF
	 knNUZj82jQ2jaMeA49CnDeXAZR2d2wWI04dT8yuIMTqL0cJsd1iWMwJbwEi7N337ig/f5
	 OZShKw1gZo0Giwj1RAf1E5Y8HF2aH9ABIlLVztcP0d6+Q8ukouM609GzgXT2oLfpPVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sWhWg10n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.62
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010062.outbound.protection.outlook.com [52.101.84.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC44606A32D
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 07:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sWhWg10n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kd6KM5FJ5z1DGJIcDOu7wrIDueBH6hPXT5cWLFyWl2sjP9+WqUqxXujHnexnhs36L3216VUbbDMGeZmQMI5X8Uz3wDwUXQ/6/nm2ifmmlPhiwBWSqCqpkfvMX0iFURWAQh7eLsAVPGzzYh9lX8XAkCp8fk9FvfZs5cAYT6s3Fw7yJlq8uFH6u1TVgqlbIwfN8KTJUdkt49QoylFV09p28ibCDyWilEv+hLXUZy2PXvEC2SHQwe9G94SjSsmoiL8uuTkqqmC2sUg96yhb6hUVd2uEHJiN4Wgprygi2NAo6RfHlakS6oloq/B5bm7n6xRoYPtoelJXkfIXU8Mc4MnEhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fo3XBi06QGnBNhh3m557CZg9hsVUcHrKLvK86IOaeTE=;
 b=ynAo3CpFClQ4zfLJViRhjAJ0rmZWgYnxrp6SJ0EKwGl4KCYxW39C+ds5/K5Nypqv/vj1DwFE5gkyvCaZ9D5zK/qt6ViOwj+TP8Tynmb2605IotdxTsHp7DtUegmybZpsyhF6nqfTw9Ie8BoGrn7UOSWg3A2n9T4x/uZgeNm5KdwoB8CRO6XzXI2VB19KDmqVQV2FMwtOvCsPpLSGsSuEdHiQmeSmLHXekFPPnHajwsgBHZv1SPH4BHio++lK8lAN5FuVtIwfG/OzKwYcurwEYaSBJd2sP1k7Vmy3CaEzV18EWrNX97p69BmleSRUarEZOnQTJGgVfh3OpiEanULBxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fo3XBi06QGnBNhh3m557CZg9hsVUcHrKLvK86IOaeTE=;
 b=sWhWg10nah247p9ozToAUXIza9iLj1wPC0y155qQn4x0XHlVcFU3iPMzbQdJ0t/KyJ+v5l6COGn/68qGwDBM6bAHVgSas8daC3W4xrroyJt+2GzsUteWIK6RFDTbhFVG4fWPsbkj+1sf+ZG1u0WrzgoMCh/qFXrPrDlhKkquZJJtyj6hjJ8Y5ZnOmTejMinbvJ5qF8TnW9bF3mS6DfgFodWtet4tVZcJ+v1ASPd7cjDipC55LPQTrGp4gU6XxHIluDYnk9U0D3DYTs5NR702TcaeLfsgP57MW8tPrWMr0bnwaksKqrItIjj5kGkx2RIJo1oGmEmcjjgSkGVSZWrkPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVXPR04MB10134.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:40:54 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:40:54 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 18 Dec 2026 15:36:03 +0800
Subject: [PATCH v2 3/4] regmap: irq: use cleanup API to simplify error
 handling
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-regmap-misc-v2-3-1ab2fc65b3ae@nxp.com>
References: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
In-Reply-To: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI2PR01CA0036.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::22) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVXPR04MB10134:EE_
X-MS-PublicTrafficType: Email
client-request-id: f6beec0f-1846-4ec1-bc24-399fe55aa417
request-id: e4bac21e-94b5-42c0-ab38-08df5cda3f3b
X-MS-Office365-Filtering-Correlation-Id: e4bac21e-94b5-42c0-ab38-08df5cda3f3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|366016|1800799024|22082099003|18002099003|10067099003|261026130827099003|261026121527099003|261026140227099003|261026135527099003|261022115727099003|261028144727099003|261022113327099003|261022105027099003|261021135927099003|261022075727099003|261102130727099003|261102123227099003|261021121427099003|261021123027099003|261021133027099003|261021130227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	6jMsaaMUc9mStNGFIRcxbvL/3aG3VDTTkFJzkVVh2nmNJx8NMKFdJuU4eTuMB15Emp+a5OEDJgZsQtRwQq/POMgN4IvSW9lKN/WzePBCcHIyP6Bdqq8ykYjpOb+LPOznDXNFTYoPkxkdV57pxxBSkRofW+7nsn/kVt0pE3nXMQ8LfgU+sMe5AlR5Pm/H5jrmE407GqJIIjHtJFYjeTSbBr106k4fcE/I6TB744qgKwQRcR5PB8Q9wFxsotgufX6aibZoGwprmYWcHGFRDpQYOjFaQCThRxs3UgXTYcF3SAnGuZIz6wDHztPO9gqCj4llA7ae+9E2OmgtUMjC3sgHKrq33H3HfAZHyz0Lk2WsCaFI5M7OgUzveTkh98AHQ/SSwiDr7ieopaoVbe/L8Jf4+KFKAcgKVaQbMN8EfUOYDTjYMYs/svKWgibHG1B6CbLklDC4Y2djCWv3g3E92PlJD458FmZyWbalBYDUt+8sJBgARZ1l0+ip+XPm3wYGBkF8zV1jFf69JLnu7A7UUJuO0K86ocJX9OqXHfu3FGsj545OIr05IlKAoplcq9OgMbGNsjmyukJWnx6ZXUKAvXtRs6br+uoKYvMBdNZubSOWCW7CTF53MaPlPCIxoa+z9Xl7Ou7RHzSrxv4my9HYLqo3dDj4wdqLkXwqzDa7+H+hHXQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261026130827099003)(261026121527099003)(261026140227099003)(261026135527099003)(261022115727099003)(261028144727099003)(261022113327099003)(261022105027099003)(261021135927099003)(261022075727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261021133027099003)(261021130227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c3lnQk44ZTdiZHJPV0tiekNmanFrN3k3K1pRbGhaNXh3YnBodnlraU9rQ09j?=
 =?utf-8?B?V3oyRWNqNkN2aTYyKy93dzk3clhJTTVxS3VpWmVKSE1HL2hQa2EwSlJLdlA2?=
 =?utf-8?B?Q2tGMDRVZW1VWTQ1VHZNL1VnWnFSc3B0UkJWNUZ2M3dILytRQjI2ZEFmTzI1?=
 =?utf-8?B?ZHE4a3RwZ0RXV21KbmxNM0NFK0FLMXRmOW1HcnpMbS9Ic2YrNlFxOXo3S2J4?=
 =?utf-8?B?V29qcmk0WHhnNnNHVmxacGtSb2lKRGFxTy9rT1FxVGtVeUMwSkQyTlJPbTRW?=
 =?utf-8?B?bXVOamo3VUZZNDkrUG14d3FkRU16RU9MR0phbVNpK3VRU0o0bVg2UEhVWmRp?=
 =?utf-8?B?YlJONEN3SmlJUFl2b2ExQ214MTZ4OUtxYVlDSHBvMDZKWEpwcnd2STVGRnVJ?=
 =?utf-8?B?aUhteDdvK0hUYUJxS3VvN1RQekpQMzBUK29CRHZJejh0YjRlOUUrOHdFUS9C?=
 =?utf-8?B?eWQ0NUhJWHg5aUtHUHRHQjZEbE11QU5EOUl1VlY1MDBnZ1hJQ3NHWnA1SjBJ?=
 =?utf-8?B?Myt6MnJzZGlVaHgxdzhnVkFvNGlSMnZQK3hYWFpZYmk2MDhucFpCTTljR2Zn?=
 =?utf-8?B?dTFDU3FwbklYYUJ3QTQrRkhISmlyRFVDejdpWHZPYTVZZ1BmZlc2aDZpTXk0?=
 =?utf-8?B?WXdndE14ZUlsVG1tUEVCUG93L2czczRUYU1ITE5qc2xycDMvaGMweGlMVzhB?=
 =?utf-8?B?UUlvMTRpaHJmNXhpaGtjOURaMEFYKzV3cTJiR05iWHFUTW5nNUZhRWlOMVZE?=
 =?utf-8?B?UVJUSjcvQW5hVWJWd1hJYW9Qb2tIcDdPbklldWhzZ1YrTDhMb3VBU2RsQ1FY?=
 =?utf-8?B?SHNSdlo2RHROek1pc25NQzVWNzVicWxRNHZOSHFCMStxdjNFaWR4cEI0WmZR?=
 =?utf-8?B?RVJ4disvemZXSGRlVEpLaTM1ZGsra3UwdWZERTVQN3d3dlVWYlhuTG00dHpz?=
 =?utf-8?B?QXUxQjFYK0pzbk4xdkxHbGJNSngzVTVYY0cwYURUb1Y2WnVwd3BPUDQ3Unl6?=
 =?utf-8?B?ZDFqdjRSUTVnaGE4elhPc1JnOW43SzV4K1d6N0RxZWc0Ym1pQW1OZkR0WldL?=
 =?utf-8?B?WFdkenRtN2Y4OUhOSUR1d3VjQm05SkpRZkFlY3pTdU52Uk9HOWcrYWE5QWIy?=
 =?utf-8?B?WmNyTDhQM1pRZW5sUDRvNlFjSVh4QlR6djZMdk1qUjBqay8wZ2E1VDEzS0Vu?=
 =?utf-8?B?L29EaXpWWTE3R3lQb3JlL3RpK0pLcUozeHVjMFR5OUt3UzlqN2pNWUVwOFEv?=
 =?utf-8?B?SzRKZzJWbU9zR2cvYmNTcHJYZG9VWGlvU3ZTN0doNUFrM3VnOWJjYm9DNjJk?=
 =?utf-8?B?UytNcHcvbkIvME5zcXp5cG95bWNyUFl2WHdqajZPaE1VQ1Zla1Ywak9ITENn?=
 =?utf-8?B?TzhUaWZ5QmZ0cDdySXhQZ0xEZW5Xd1k5Y290YUdMT2tRQUNMbDRwM2VtSC9z?=
 =?utf-8?B?YmlHS0kvTmhiVXk5bTNsMVEwd2lQVDRkWlUyK1FPdkR0QWFWMk8zbTc0N3ZT?=
 =?utf-8?B?N3JodDFnbUFSUUN3UGU4VjE3YWhvSTM0WUthRHZvWTZ3emdmQUpKSExSeVpv?=
 =?utf-8?B?aUZNUU42YVA1cXQzTnFDU1ZFM2gydSsyNnVrVllLb0xidnRQbU5aTDlWZzF4?=
 =?utf-8?B?aitoamxBMllRTGJoUGRTUVlCMFU0OUJ6RHVRQ0VWbmk5cW9DTHdhaGVUUHNs?=
 =?utf-8?B?UDFKMGFIQnd5QmthSVp0QmxzUnk2UjJoUkE4UUhKNCt4TkxrUHZyZGZHbVVj?=
 =?utf-8?B?bFZaWW80SmxXYnN0NW9BU2xlNVhIWGthRGVMeDlabGlkUHVTTTZ5aURwRm4v?=
 =?utf-8?B?bXpuTHkycmJ6N1hjZGswOTJOVkxtMjJOMmZ3V0lSQzhhTUd4elBmTEFTa3dL?=
 =?utf-8?B?U2Yyd0kwMjBhb3pXRk1sbkh4aEQzeU4yVS9wNWpXSjdLZ2tIb0hKQ3VmMUoy?=
 =?utf-8?B?bXg5K0JVVllVL0hlLytUdFNvV3BJcnpqZHdKanEyLzhMamU2WDNDNjlzcElZ?=
 =?utf-8?B?QWV1SUFnWVlSVkh2V21tL0NENytpbWg3NlZIdlhpYjlZUlJTRklHMjdVd0xB?=
 =?utf-8?B?MXFHVEZNWnQ4OVlvTnFVdytTUnN2YUd6ZVQrSmd0eVlTWnJWY2t6b2JMQnpa?=
 =?utf-8?B?MnZYOUx0d2gxWjlJTXl5K3hGWmpsZnhFZkRMNm51Vlg3a0p3elRiUkFnd2ww?=
 =?utf-8?B?VHRsakF1QjhZYkJyVzM3c3p6bnhiOWIxWER6UUl4K3N1cWh2WUdUcm1XZ2tQ?=
 =?utf-8?B?TXhVbGwycytGaXY5Zlc5clIvUE5pTXlsZHJKWmxGcVdKMTYvTXV3eXliZWRv?=
 =?utf-8?B?M3h6d1NVcG8ycGx3RHcyeGdKMEZoMnRJTERXSURURXhqMndqZnQrVzVrem44?=
 =?utf-8?Q?jiLlvNYQdM9Z3pNy8pViV8kHsfWDZsIK1OHwF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4bac21e-94b5-42c0-ab38-08df5cda3f3b
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:40:54.4531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rMd1OWN4n76ocOPsdyWyQMM3fjXbCEi9CbhlnY2rXYB7AKkQgGH7+7GGBnc9HAgoujtewdATlntaM5V0zX/GzvaxULbHaTRRLzYHGp97CjsjfBhwYTsO5tavErC01yGX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10134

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

