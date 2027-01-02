Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798891251;
	b=LTpUju6jAdmvtLzDmU96YwloLnveMByIoRzZrTseqdMwg/b6mfjjKRiFdYjrDpqZYU8b
	 N3ZviSqhHOy89x9IzS6qTBLGO0lUJQ2sSPl4XU6bwN1ai+2YM2A3oO95XBWWSAiBekDoq
	 U6wDyhGX30RGOA2XxM80T0vErWy3f1Htn4jpg9wsZKJH/aZU90Qq/QuEXL7UsC0z+CReT
	 o9Y7KlCk9itJw7OKex13UxWQHQqjIi/od71H7BuPYzloACq5++UEMzgVwgArGiHH5d3ch
	 kr62n3tAlJesAIXPdZFbDddrDWHwVrKWxC6rbTbF7LCYUQ6rmP9rjJP+ArRNa2UIvoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891251;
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
	bh=JI4e8Sq6o5LigCd0qXF+qYO+4jMwj0cnTYYxJpsuspw=;
	b=KCva71CrOIOZ3x/gUGBE3rZcWO0F8s8V1L36GNprN7EFtt6yUEbk0+JQ08VHGFgqahT3
	 2f4jbfiEECOhmpUE/jTzpeXB9AjiJ53tpRM6OYuHNiBPe+wkZeasAX1fjRuc2KbDOO2no
	 hUQkaB3hJDS0+C2EnDGp8gqkCx5tasnwIdcvYwfTD3URk6WCFSn9AjU1HHGJ5bHF5ArBG
	 vD3q8QJCMyUTXPQEGwCfcJuCO0PhoyKsI5EH7X5xV1hXU43uXBT/o0iExR3j2I9IIyE6e
	 zlkJEkltCAtKdo+kMDBBYQFP7MsTDlkGO4ipVpxujLoppPzw9yNtObkDCnFws28kMuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hXdhDzLe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.5
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011005.outbound.protection.outlook.com [40.107.130.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC181606A683
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 12:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC181606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hXdhDzLe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B/sHmcKIe195+E9dj0JdzwBrKFkzSN47d982jEgE0X4T0b4wm24WXMw7AeyFA6neKcf4UkEFyhuaZBcWxQ88BmzJBasXm5FRsKzv+WDgGMCZn+6UVgdUfALp2Qhf+CwVcSar4vFxs0fc1P834a7fq1LQzmj4SmKX3lwN/JQb6V6PDdJR+LQGdowSJnhjqal5ohV0IDuuOO/AvXyXZJ7EUudy620UlCypCyE4BucXn0G307ijP59lOMpggzLe6ZD3Ua0eUwPX6V7VagX5I7A30lixX/+xLd12gujDojG49AQUNA6GUOFmEQ/Of8C63w+LbZnvrCGoSz6FY66lbEjo5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JI4e8Sq6o5LigCd0qXF+qYO+4jMwj0cnTYYxJpsuspw=;
 b=k6Ei3/lDgCtaVgBALl+UwEUSGpzqnRwM8TRnijRKmFf0Y0czY6tdruA3y1Ni07FAl+5uT5ZcG/6x/EuGMLcc8FDhCn8qyiGrG1jetp+cgYfIh3qMzfIp4naXZ6/bAljEOEmDNPlFo0y5PcgBFvMloqznI6fsRLoDe0AXIqnCLKWK40J/uBC1ouC9MzkbmDTCFsXqeNrXXZWGJE7pZo/OK95Vv06pWX90iPF/blrGosKK6r619LD6SgMq0lC+WEi9tF3QgFd63kVLZ/dQEs/0bhnJQGednu6J7eLyYKVsa1zAy/lOohGTL1/d0avgWQD6DPargu0CnTjVj9dbrjbj6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JI4e8Sq6o5LigCd0qXF+qYO+4jMwj0cnTYYxJpsuspw=;
 b=hXdhDzLei5Uaj26RoK7unDrqJcrlSVulXU0/+N+D/VHa2BZrGcmi/Azgnu5cdCR6E8DKJibJxFx7LsvGp5884iJocAh6BeO4DxC4SpPOouXxodiXu3uYe2uUZgsw6b8JbFFzT1D6SBkFj/moeT/UzMGjHYCiZtus0/bG74l7xz9WKPFiDB4UILshaVvUPkyQe6+DMhxoJ8JE+AU1QlxR4rPkwgoP4ZZ3cf3joCYD0o3YW5YS8sO4JugmryA060wX/8iwYYE4Tk72XRJ/JCESWs6JAPBmuuN3zr7KmH2Q5XVPlvO5iRj/FmYw7cou/3Cf3Jy7vXosxZffzepJk9IfAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AS8PR04MB8263.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 2 Jan 2027
 12:00:44 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 12:00:44 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Sat, 02 Jan 2027 19:55:51 +0800
Subject: [PATCH v3 1/4] regmap: mmio: use cleanup API to simplify error
 handling
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-regmap-misc-v3-1-4fcd07bf7cb6@nxp.com>
References: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
In-Reply-To: <20270102-regmap-misc-v3-0-4fcd07bf7cb6@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI2PR02CA0026.apcprd02.prod.outlook.com
 (2603:1096:4:195::19) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AS8PR04MB8263:EE_
X-MS-PublicTrafficType: Email
client-request-id: 902d1a49-a788-4450-9b2d-e0a7b57baa32
request-id: e2bc0226-2e92-4ee7-d834-08df68c807ef
X-MS-Office365-Filtering-Correlation-Id: e2bc0226-2e92-4ee7-d834-08df68c807ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|19092799006|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	gxF70qGNvWUOqZ8mQQgLMYSxO69tR76v/MSKd6hGT2mHjBtIQvM3uNu+eNHGgHnt4FkpuyYAiR7Vq/3asDRWLyWIP6gFHiHeZqrEHdxxbtY7XoGWPBB7Qz5u3Y6CijLpl+WSE0Jb4T38ltw5UJArkG2O/cn+XwTVoiKaNEd8ldFnYJYFktIBM7UwLoppTezn/ahq2Q/6FXWhDgjkjN2rDMcrCIgWg7ulzMV7A1wSM5OcYxzlKldySVAkyJ7/ngRaf7LVEoU1CdlY96ciPBnuVHhw5Tpm7apwA6pTO7LFSG5gHy5iVLUW/eoMyQpZdIfsZZ8QzGiHoKMTbBR2RFS16rrmGEkFFiaQ/GfQTY4YaGb7y+kvRbsJcSpr0oHqDDkSZJh8R73KVldrDpJyWo9Ktf23vc1b3B4Cb+2GT9NqvUPQBuz7o0IqYb5rZfK02U/J/k70YukkBiBHEIIIKBKe1A9jSSSjzTTgFfkIVp57vxOa0Ls9r9CRWWYcLypa6NZjcg9dzTl5XfidRvRJk232U2psCSkuMaBTTIybL4AzyE1Z+yLK46c11bFNnF/eFsJ5KgBCS0MTxu9kBONHezA2qcNShsjVVq17lfoT0WdTGYMRbiBacmMZJKNq+kPdkAC/jf/dJC0YCYPt51fF9aoJv6n4Q2vMiM98+2MxVFWRNZg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(19092799006)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MVlxK25BSUIxTzlHc0QzZ3dJYWZyeWVIbHk3SlNQdzFNQ0ZkUHdoU2JxMTR6?=
 =?utf-8?B?MFRqcTFUR2NGTFFTeGpBKzJGcWQ0SkFFY2Q5b1R4N0NrNGtsYlBqWkl0WDRE?=
 =?utf-8?B?ZFlYMm5CTjJXYXdMTGk2bi85ZCttTEFLWUNNMExqQ1JSSHFxQjJSdFZsYlZV?=
 =?utf-8?B?aThYS1hWTjV1MDlXaGpoUFpreUdzQlFEeUpOOWhtR3Q0SCsxYVdGWTA3T2Fp?=
 =?utf-8?B?a3FRMGlBbUdZU3MzRGs3eXUxc2R0eWIxeWFrTFBBb3djei9yR0JFbU43VFg1?=
 =?utf-8?B?aU0ySmhReCswWkRNa0ZLOGxRdjhMRTdSTFc0eUl0NUlJOTJEYzdWUzE1QjhF?=
 =?utf-8?B?dHB4ZVlHYlE2aldzMm05QWR4Z3VOOGgzNTJuNVlVU1BMTlBjNmFIL0x0bmpx?=
 =?utf-8?B?RVl4ZmJIQVZTaFRYeEhUeHBNTkljMVFweW1RTTY3UUdVZ1FlNE5zNmxDemhF?=
 =?utf-8?B?NXN2bjNpZnNJQUxQR2VvZmhMUVJsZXN1NW82RTV6Y2F5QzFHWnpDNnZhZmxk?=
 =?utf-8?B?UHpTQjN2SE5meXFNbGgwR1I4MEk3cFdxZDZvMVpLTTgwUHRVSzJNVjJySWZi?=
 =?utf-8?B?U3RsaTNzeG1wM2dkdGpDMjVwK3Jldkw2QTM2c3JzMy9mQ3g0N1VndXRhbTNs?=
 =?utf-8?B?VElqaXVLeERDcW9HQUM4bHdBdGZmMjlvYWMzdDFlU25uWDc3RkZlbm5sSDFm?=
 =?utf-8?B?QUEzQmROQXN5THRYSUNXOHVzV0NnRXd2NkxjS0hpYXBLWjMwUmJnMlVOUHlt?=
 =?utf-8?B?WEVoc2JrS0dEQVBHR0FXd3FDaFlORWMzOW40dnFPa0RuNGpwOTc0TjZ5NTMr?=
 =?utf-8?B?QzRYWlBiVHZVcnFoSnVpekp5VHV6TitZa3lXUzFCUnd0d09GVUJ6TExXQk1z?=
 =?utf-8?B?Sk9NTkNhWWIvWGZqSk9TbDU2NmJmWE9BTTNsQ1puMGpCZE1ZWm91eE9xOHdy?=
 =?utf-8?B?UWJsVW12U1l3cVFDL3grenY0MEd4d2VYeWdOSVEvcGR1enVUMVNEYUNucjVt?=
 =?utf-8?B?VjY4TllyQ2xObEZ4UUdsWEdWcGhPNzZ5R3g4WEVXekUxVWw2NGdYRnlRV0Fz?=
 =?utf-8?B?K2hxU0JJQXhRaGdXRERJY0FOT21oeVMzNnZyZHZjSU9HVWZLLzlZZ2QyNi9C?=
 =?utf-8?B?Q2NtRkVabTVQS3Zobkg0TEdyUG5OUkFDbkdjMWxuNDZYTDByVll4YXUzNC83?=
 =?utf-8?B?RUxrS2xjL1Axa0c3ZFEycFVHSHh5WDhzR3hEV1BIR1JZU216YSsyMWhMZ043?=
 =?utf-8?B?Wm9MZFJPQVVmdWtSVndOckF5bFR1QnN3d09Ua0RkUnFpTTF0OXN3eTB5ZFM2?=
 =?utf-8?B?dXQ2MC9yTDNwQ0hIZldHRUxCa2ZYWWFvVWdKUmNYSWtYMnQ2YVFEVG1Qcktj?=
 =?utf-8?B?aUNJVmprUUVwaFhxbmFQcFJickJaL3ZPZVFzN1NXNWZVQlpHaDVFcTZmQm8z?=
 =?utf-8?B?QTdldmdBV01xSS9ORml1VWl0MjYwcWhVRnR5T2I3andJUFBVQ2E5YTY4a2wx?=
 =?utf-8?B?MDM0OFZjdGxvL3cyeE9SVlNwNTdGb3hHZTR1NVZrM0kxOXBxNy8vSGoxR2R6?=
 =?utf-8?B?ZEMyS0ZzVDNQZ1FYSGgzQmFzZjFRMmtjMm9jV2FtM1Bvbk1hOEFXQkMzdkxw?=
 =?utf-8?B?a0FQQzcvN1BMcmxoN096NGVXSUN5SnZES2kxakRPbkRtVFNGZkp6Y3FvZEhC?=
 =?utf-8?B?YjNaR29wdTB5Q0hqTnVxU3k1NTJiRUtIRitXaFl0eVJGeVlWUjgvL3dPSVFE?=
 =?utf-8?B?ZGVYUWpKNE5jMGpRM0R4SnpZb0F3VEdLWWtzNU5OY2tIdHpoMTR3ZFBvY3Ez?=
 =?utf-8?B?bEJzTWRkY1VneFdkT2wvL3lnOHRWcHliZ0VqZHRIaUtTYzhyTUdLQjh2UzJC?=
 =?utf-8?B?RDRWU1hzSmRXWGtvNlY3ZDFWeHBhYW5sUGs4MFk3MEdCZyswaFJhT211M3dz?=
 =?utf-8?B?QlIvR1hNdWtlSktVVE5qTC9CUFFGRzE1VlhESEV6bTdjKzhuWnBOdCtaQnZi?=
 =?utf-8?B?MldOV3dXNjJkSFgzeEN5NDRMbHdzSUo0MEkyaEFlY0p6ZFJzUURaODdUeTlV?=
 =?utf-8?B?Q2JoeDdGUUpsT3lVUlJsRmx3WGVjR1RrTDZreHAwZlEzdE42eVo3TGZkcGZr?=
 =?utf-8?B?ZlNteXVPay92YXpmNUJmRWtVMHZXSlV2M1c4a2dTZitvZWlFcXdMcWpUSi8w?=
 =?utf-8?B?MThVUjEvUTkwUlJpQTF5UmF3K05iYm5zbkZselpjaXBLZWMwcWlMNG1SU1l3?=
 =?utf-8?B?QUJJOXBKZzg5N2tMSzlLckJsTGlXaUkyUjZvR05SVnp3WmQvZjR5WUg0V1Uz?=
 =?utf-8?B?TUxmWDg3amwxZFl6UERWL1l0eEhtT0g0Wjd3cDlNVDNLeGxzNTlnc0lFNUxz?=
 =?utf-8?Q?qpEUPnupvZegTS3fwWPRYu1lBBZTyH5j+m3AR?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e2bc0226-2e92-4ee7-d834-08df68c807ef
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 12:00:44.6967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B+BxKPkBJMXf4XZZ5lQvlE1njP2Cy7qWrOanOf2+eagAwop+5sjPrhTeMh0jPpptFIa6ls/+ZoIGiqMxzbVk/Il38dkl0bEFIOXDI0YNfPQs+TS8IOKgqBf2nq+U8J5b
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8263

From: Peng Fan <peng.fan@nxp.com>

Use __free(kfree) to release the MMIO context automatically on error
and remove the err_free label. Keep the explicit clk_put() when
clk_prepare() fails.

Use return_ptr() on both success paths, with or without a clock, to
transfer ownership of the context to the caller.

No functional change.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/base/regmap/regmap-mmio.c | 25 ++++++++-----------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/drivers/base/regmap/regmap-mmio.c b/drivers/base/regmap/regmap-mmio.c
index a7eeb9498cd2..a27fd28c4190 100644
--- a/drivers/base/regmap/regmap-mmio.c
+++ b/drivers/base/regmap/regmap-mmio.c
@@ -409,7 +409,6 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 					void __iomem *regs,
 					const struct regmap_config *config)
 {
-	struct regmap_mmio_context *ctx;
 	int min_stride;
 	int ret;
 
@@ -430,7 +429,7 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 	if (config->use_relaxed_mmio && config->io_port)
 		return ERR_PTR(-EINVAL);
 
-	ctx = kzalloc_obj(*ctx);
+	struct regmap_mmio_context *ctx __free(kfree) = kzalloc_obj(*ctx);
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
@@ -482,8 +481,7 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 			}
 			break;
 		default:
-			ret = -EINVAL;
-			goto err_free;
+			return ERR_PTR(-EINVAL);
 		}
 		break;
 	case REGMAP_ENDIAN_BIG:
@@ -520,36 +518,29 @@ static struct regmap_mmio_context *regmap_mmio_gen_context(struct device *dev,
 			}
 			break;
 		default:
-			ret = -EINVAL;
-			goto err_free;
+			return ERR_PTR(-EINVAL);
 		}
 		break;
 	default:
-		ret = -EINVAL;
-		goto err_free;
+		return ERR_PTR(-EINVAL);
 	}
 
 	if (clk_id == NULL)
-		return ctx;
+		return_ptr(ctx);
 
 	ctx->clk = clk_get(dev, clk_id);
 	if (IS_ERR(ctx->clk)) {
 		ret = PTR_ERR(ctx->clk);
-		goto err_free;
+		return ERR_PTR(ret);
 	}
 
 	ret = clk_prepare(ctx->clk);
 	if (ret < 0) {
 		clk_put(ctx->clk);
-		goto err_free;
+		return ERR_PTR(ret);
 	}
 
-	return ctx;
-
-err_free:
-	kfree(ctx);
-
-	return ERR_PTR(ret);
+	return_ptr(ctx);
 }
 
 struct regmap *__regmap_init_mmio_clk(struct device *dev, const char *clk_id,

-- 
2.51.0

