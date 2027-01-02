Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798891341;
	b=BUGh4VjVpM9vdwJlgtEmuZD5FQXMx73oXDmlMYE3zAD/aDZ7wkLIbPJnAn5Djo8PJOfr
	 urWwofEdZ8LT/dW4hfq2Taxb0/XrGNFgl3I9czjWACpiRSxx0ik0CcmANcTnNmUM+IlIX
	 uoPsrzkIrOzIKTZNFEM5kRi3CjdT9ut2WhGUB4IDW6j0Qz0wljxXugyvmS9vSht9evvWb
	 HRkKG34aiPXa5i5LFuP8s9KCx9P8FUZRLIw0ftQYply97UG06VXVKe0It+4y1MwxUFE5w
	 Y4niVpmDxX8flsJORKhP1StdmHaIl4weuiWZqTliRSgF9GXmRqOFwQboG6PPfIt042Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891341;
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
	bh=8ltbMBWzDAeArifl0c63YBrBhEyMiJpz6gxXb6TYyrc=;
	b=hUsudz/knrtdLgU4LM5HXvcyMRO2jSTNRBNHE0aVkZfL+7YihtvfGN36+3h48TP3fUtA
	 aYi7U8QVWdkn+148QUFfN3nLncD2jsKYeYxrW9J3E4x22YtqYZviNADl79vueyuxjng8W
	 HLvyEeGyI+9uoXWqo9QfmP/cUuANck2VBUkAdzzQTbmxYryoijA99tXG0wfHcyLkE20n9
	 tA30ukL2YYZ7usTAktBLJD5j6KbuDeZnFC/ZOEFWe8JDrSjGKqvWYHo8LcAYXmqMb3pgv
	 L4lxJjx1hp9tmDCAP+rrvHsi0RgIb2mPIjDFXek+C9vKmfTiE7up2MR3tjGy8J4FY4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="FKOXBS/v";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.47
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010047.outbound.protection.outlook.com [52.101.84.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12DA606A683
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 12:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12DA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FKOXBS/v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nzbpW73CsOtOWiGWyEUxAMy5Rz9tz0e+a3U72WRAqKuiLPf1a6qGnFtCHir51164B94EHZgwcdYQkaLdQOCNLvBKNT/PhRwFnsGugv0uuxTAZrUW0OPu4Mol2OxIS4k5QMKxWlm7ofv9CdVciWJF2HJPW896arZklWSYHF7s9I6+LCFeLdntcGVuiCSSQAd1ZizzSYiez49KSsHGiRd5rH5mmBT1wLTUEZziPsgwj3y7sA5JY6+OhajRvyWHyrAKa/qPyJCFJp7u2cBuE573hm/S51d2d7T4yV5QExYd2w6OYVc7wkguEJ58xHD2V4YunApzJZwo8/OxrtEA2wiLkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8ltbMBWzDAeArifl0c63YBrBhEyMiJpz6gxXb6TYyrc=;
 b=V+1qdIt7qxSut3lXsiya+Jqndat8fJwXt6Uh4flPpCf8hKDw3xFKIB8c0yHyxkzFoK1mkD3LudC/2ppcGnVrbnPW4ZFFEpCwQyEVavuFm7UN2fcDJfrBpAdkSQs8cHfUoS3JGigfvc3+dNAU76l4FkpOR6vlFmQBjrnKcEBg61SKmjDDd/Y15djOxToad1Ecs1CUs9Oy/7kqiFEnmTdEiF4dKrEiZaADoFkR5lsZHhLqD2arpo0WHNK88TmtHuZ8MRQOeJDs+5ZTuwswll9tW7mwLKAjb1cotJ/jMY0SEAmQpHKfm3h9m9sXTQG+p60jryzi9dzMtzHXWTDWYHixgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8ltbMBWzDAeArifl0c63YBrBhEyMiJpz6gxXb6TYyrc=;
 b=FKOXBS/vud9OMFkpl4hVbGRk1xAlBVp3pcDsfqEAGElbB9PSsRWMEmCAzkSQHZlWxQ6vIvhwvUULLowxML+ahJYHd0HTwIzqnaIZBdq2GSvkZkBchfWNWugxRhia0tSF/sTJA6lGBi11/3ELpGO8uuZgKXOvyvZqKBJp9sPzZ0yQQ5l8AqhypA2nSwGiPlskcfLnXQH/w2NekIbWA2BIPWYJhHjntNqx5NHscXZHiZFaixGNRx8EGtZGhNQtldmmN0sOtAsyjHU7xhYZYz90fYz8BtI0h9ceQT8Fran5MUYoAAO1AE1tdqxtzvudycsSW/UuDOeMQUS16XJgTjkNnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU7PR04MB11185.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 2 Jan
 2027 12:01:03 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 12:01:03 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Sat, 02 Jan 2027 19:55:54 +0800
Subject: [PATCH v3 4/4] MAINTAINERS: add myself as a regmap reviewer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-regmap-misc-v3-4-4fcd07bf7cb6@nxp.com>
References: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
In-Reply-To: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI3PR03CA0010.apcprd03.prod.outlook.com
 (2603:1096:4:297::7) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU7PR04MB11185:EE_
X-MS-PublicTrafficType: Email
client-request-id: 62bf0e69-d3ef-4c4f-b08c-bcd1840418fa
request-id: cdc5fcf9-554d-4c8d-0b18-08df68c81354
X-MS-Office365-Filtering-Correlation-Id: cdc5fcf9-554d-4c8d-0b18-08df68c81354
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|261223233116899003|23010399003|366016|1800799024|376014|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3oUz6hkudwILrpsAZFR4kuoZ0KuF4q6OXNjZ3yVe70RSPSpNMlEaxzzHdXMmbumxuHCude2tc6c0SsKYhvCfLEozaj5l+pE8erkfSd2FwQb75UMbbLLbEzRT/tLCFXeZXz5lOuZfXKQdRNjlX+5c6VHNZBxfHmpPUeBJbP9ysVYZfXo9tB15BKL+wso3NbHxFgUnchC/FSzonCFXnSP8O7FFxkck+fJLQDa9kGUppWYSxP8ICysr4YOGMyTfnl3UxtJmc+N+sy6iN3juAO+8f2xuPBwdyE9tWZtEwqZuMlXjT8I+shJcPteGwrDgIx8BIKvfiq5qfRb4PJid7JanPY78LXBjT3oFpm6khXIm1nSgf63OzVU9dySq4dFVEFuDvg8oogWwxMQbgsFtJD3mjPrg+ospMEewBgJRucpOlrF282nFqv6HrEyPxjfXTFhuSeuSxEPXWlgWfs52uR2exluDGOxBuvtTiWFg3tkkUn0bGf/VmD5EAQY0FHrH9qGzxrjTNP8n+WSXaXKDvMw8BAhCbOtXvI/PadE2H0K4YKyHqS3C2oUheFSBLgv5illCH6bUt4hop2o3kMLPvYP6qj1OydTirNSUt+rsuUX7tq4QqM4Nl9mmR1AtxKsnNwa0gx3Jp1KhyexOvy6r37GV6HA4ozzhYJcpTPGeLJXKv/k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(261223233116899003)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MXdpN2tKNGhsUk1DVmJRSjA5ZnV4YjAyVnU3cXIwMWVUdllFbkJuY1lRUmk0?=
 =?utf-8?B?b29hdTZhaXpWREdoOTlSc3Jta29FUExMTTFNU2VFdDgwVC9adGpTNEF0TlNj?=
 =?utf-8?B?cGpsWEJSZ1kxTFJzRDIxc2dhdHBKeTZmd1hmWG1qbVM3OEUwVlRRN1ZFS3pa?=
 =?utf-8?B?Yit5Y1VwWGZmYnQ5ZWVsWW9VdU5sZTRkeFJ0ajVGWFdxeE9tTTgxN2FoN0k1?=
 =?utf-8?B?NjlRRkhjd1FjOEhBR1dqdU9FMzV4bkFCZ0Z4SWlFanA2NWMyeldyd1ZRVTVk?=
 =?utf-8?B?RU1HY1pyWk5ZaVgzREF5Nkg0STg1eStBZHp2Tk1TK2VWbGtjcHpLVzYxSnBj?=
 =?utf-8?B?NW5ZOUs4VlhzTk02dm5NT28xaUZscDlFR0UwdE1rSVRMTklYZ3lRNzJsbFI0?=
 =?utf-8?B?WVNoejR1cldFU2hmRGdUeE96OW9hRmYySmgvMW9UTWZ4ZEVXeVd4VVJEY2Yr?=
 =?utf-8?B?RFljL3NsRnZxQmxleXU4M0thZ1J5Sm1kbHF4bmtsUzVDcE5UY2RkSExOUFoy?=
 =?utf-8?B?c2VzSkkrQXR0aGJ6V2l1RHpyWmhMbmFVOVhTV3dMcFdyOXBXRGdZOTBwd09k?=
 =?utf-8?B?cW01MkNnRUtKTVgwNzF2NXZSTm5JK3l5SmJxU0dpWmlIYWJJbUlrQzZDWTdi?=
 =?utf-8?B?SWRwalZ1SC92SzNzME1vYnJuZEZkbmkrR1d2NEFPa0Jmd3E4MWxxNEFva2po?=
 =?utf-8?B?cmd5Z0QwS0RrbjZlME9NL0ZKOG1oVG5JeWNGYmJ0MjR3U01IKzUzb0svcE90?=
 =?utf-8?B?cDVCZnNUNUFVMW1MbHZPN2o2WCtRUFJsbGVsbXlPWkZmZmM1Qk85d0paUWhs?=
 =?utf-8?B?ekE2Ulo5cEdnYW10WWQxcnl5N2ZPSG0zS3NWdFNOYk1NT3BEREFqaE4wbytY?=
 =?utf-8?B?S3ZYL2x4eEw3MTZpRWRmWFFYRFlKNUpoS0ljVEdGZTYrNzYvSm1CdlFESklF?=
 =?utf-8?B?VEtWMGZsS0E0dGU5elZFUngyOXN4RTB0ak8vS0Nkb2oranJ2eVhWUEVOcDJj?=
 =?utf-8?B?R3pjQi8rWjI4bkxOc3EyamdsdkVsZkxFOXI1UEt3MFRZcmV4MXZvUTFFdVRB?=
 =?utf-8?B?Y04vNkJ4dEFkemgrYzlHUlZMZkhjYUdYbFFiYUx3blowRXNGRllnbzRoNVU5?=
 =?utf-8?B?MTk0M1hneWZVYTMyZlFseWc3ZTlKeURhQzZxMFl3M3lNT2tEbHpPOVdDbEZr?=
 =?utf-8?B?d1VTV0RuMGRVOFA2VGJSRGFRbVZrcGpPUHJEUmEzMklKUXFybXlFdXVOaVZm?=
 =?utf-8?B?enR3K2tnY0dzN1hPYUpwVit4cVk1L0kxTWgzYXVhUjdkQzAzUVVNN0R0ckVH?=
 =?utf-8?B?UnBmbTZqQ2RVQ0ROR21RMi9jaGdxZWZWWHQzb1YzMEUyem1aY25BK2dBSXRs?=
 =?utf-8?B?MWdNRHBYdG1iaWFQTWY0bW1tMlZlOVFwYnNQdmdiOFViSW5CR3VxOWlnRTE1?=
 =?utf-8?B?blQyVzl1YU45K2ZtTFkyVlhhWkFabk1UVy9FNjU0Lzd6K0hObUZ0UFVaZ21u?=
 =?utf-8?B?MjZiS2RyU3lKaTRVREdzK3A1QjVFRVFTaWlZTHBxb1ZlcFBxMkx0TUJhenBU?=
 =?utf-8?B?b3BuNnlCTXFGdEphUDR0U3NEUVVscG8waTY2Mld3aHNhTVdRNTFLTFZUSVBx?=
 =?utf-8?B?R1E2dlFVN0kyZ0Q2bUUrU3BaNE8xSlNRL0F0T3V0c0hORlk5MkRSSU9kdDlN?=
 =?utf-8?B?VENkeFdzSWFGdWRZbE9aQzJTM2JacG9uREZpRVI0aytKcHNrTEhHQUpZeFpa?=
 =?utf-8?B?cGFqNUpIaWRCcmJzd1ZOL2F1bGNLYnc2VzZxaVpZdUIrcFdZOW1HQVRLRzlW?=
 =?utf-8?B?cUtRNW5SL0xoOWFsVytuL2orTmdpOFVMUksrRnFyM3hBNXNGZ0IyNndzTG54?=
 =?utf-8?B?Wjg5MzdrYjc2VHV3Y3YxdGNMYk5udDI0VHFsSFFFOE1Jcm5hVVdNTWtZWGtJ?=
 =?utf-8?B?U0FnTVhRNGhsd1VOV0Z3WHovUVhoVmhjczBkQXdoNXdtYU5pVTZ3STFWNncw?=
 =?utf-8?B?VWt6R2FOaklIemZweDNUT3hNLzB4VVdLbXZMcWF1L09Da3hxV0prVXlvQzl0?=
 =?utf-8?B?QzdodkpKL25ZQnJadUdybUlvOTVZVFJYaWxLWXZLcEdPekFmM1lJa2ZDemNx?=
 =?utf-8?B?UnVxSkY5TmNtQnZqVXFEd29qZENwL0tSSWh3Y05ZOEtHRVJXdFBWSzZyZVhM?=
 =?utf-8?B?YURIbFUwcUtpa1JMZWZjUW1GUUdiUllGZmh4cGxoWWRMTFVxYUM2MnhWMzdL?=
 =?utf-8?B?SGsxTCtBb1BCYjBLNGFrMSs5bHROVjZtOGtmeE50R2xRZTF2ZXM1QnJsQjJw?=
 =?utf-8?B?Q1QrR1BHclpsTUhkU3FoM05qU2RBOUtPOFdTcGViU3JGOS8zcFFuOWV4aEdV?=
 =?utf-8?Q?QpZ0MdXDD+Izz/ptGbufdqKQg8woQA8ghhDtK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdc5fcf9-554d-4c8d-0b18-08df68c81354
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 12:01:03.8205
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PY7c+0dmUExxQ27sLtQuLDk8y7pE+ThFEiANuuc3VhejE/v0V+WVGUzhpCFLRfGCpl91WMZtaP8xVkhcXkJ+FHS6KK0q1A2eQ/8orhK1lTyhh+/5IsiuA7CUInaE/R7/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU7PR04MB11185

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
index 263f186ebe60..18862683ba9e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24202,6 +24202,7 @@ F:	kernel/relay.c
 
 REGISTER MAP ABSTRACTION
 M:	Mark Brown <broonie@kernel.org>
+R:	Peng Fan <peng.fan@nxp.com>
 L:	linux-kernel@vger.kernel.org
 S:	Supported
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git

-- 
2.51.0

