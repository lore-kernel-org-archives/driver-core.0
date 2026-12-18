Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579653;
	b=shwPAIVYHRc0532HnTiglQ1gUHcd+yct0aK4IPcyrfk6x5n4L4mKWsauKkeOGGC6xyK0
	 cn+GZ4gsumEUhxdMWTWD/r4QjnKwKerA0SQmi6gTe0fED9v2NyvrEBs5jG5zooX8IIqXh
	 ulnmUzQpbaTeHZnhER9K5tnyT2N20V91Pt/ea/jlv4PViwhsP4TBug+qzwa0r4fEIDmke
	 WYxeQkBHqROZZb95TMmjKXRMFdHEUP2Tdr4i57UoB2ss62WKkt66op0aO11iXQTjVpnJq
	 bOucRbteqXAdRTYBfbyeYZMneM1QfgpCqoTDmVrIbenACYJsLqu2LmILNeQ7dr0w/GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579653;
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
	b=osdfK7St/ViKrmLvL6uUkqGGhCcTtrJFmnrL6apWqflsUiaaj1vBzpbsZFJ8qqDDL9TO
	 euhfvcC3j7eElAKoC7mbmALw67cRUHctH3d31q8+Ml2W3/lny4X9SDQU9jyhZwtajA7mM
	 vn6x1MHimAu7CWn1PF12yFXDpkQsPwv0VdcyLgOyDtEDBDGSyFXIJ/DcBekkom9B6g2pM
	 uyrbbOoH5uX4kMTGjVZlgzVTmzUCo/wwpghsqHUXyaI36oIrWaeXcwgH5bcwVuTR75RFL
	 Ux16qf/zOOsZkp8flZ+/ZnCmDDgagehC/ER8rVPKf+qHrM+H5SrJ93I366ouwvUjpUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Am0AeTL5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013050.outbound.protection.outlook.com [52.101.83.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A4F606A32D
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 07:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Am0AeTL5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+GMTMmsnBd155oic1yuyoD2DxvX4D+TtqlqHc0ZZ6dpVFydmBfE9Kr8P9nUuEVwF22w4pozxiLWhP6wqqsQKWRjg+oQnjc+DzmDC7wnxdG+K0vD/lay8yadQnZ4ZlHHQWuzpz0gHN9qvwBhYvZhEwui+ekNnN7wOQuN42lIZSmUzElYcWLQb5SFvbhcwdijz4Oq09Xc4Fp4dPawbw+OvjbJf4wUjp1VunUm96WfhA/MnOrmkQyQsxq8wUikcTrhd2QhQzWqmrkeUnZq1FDrb/7KsVS+IBpfKzNQfwFOVAQP+Spx6J4qsSnha5iWy/kWFtFX3bDrcFNveo9bOEwFxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cAlKpKXbEEG1wUA3AZkUW6m8C+kEDkR2WikH/dJEZXM=;
 b=bE3fwhqRi/U9D6ftPn4xdpTnoE/7B10D0Ff14TKeStGkeVYl7J431R28Jhhxj2/rfI9MSujLaXyisj1ZFM6xEcEanlpLqrurZ26Zu2hkOgcK/pVR+yFzm/r5Ylbyt+YUq35xfALk5tnhp/y6TFSSFpMRU9QWocm3JUNjhNw5iVC0mgKx3DC/ZXk2WFGtbJj11srROrZtp/2pFfi0zeHTkjVqKd2A9q4dtihZwnGSi14PwsSs8fzlFqxx3Stfw+PVuLQgbjRmOa9HYQQEKZ++iGjDTCrjBcMiFzlogXm27Ua/lVWhLzSdw2uf3WPDMBK4kU1OR1tGozThH6nW80lBFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cAlKpKXbEEG1wUA3AZkUW6m8C+kEDkR2WikH/dJEZXM=;
 b=Am0AeTL5exNFJY9q9chf5/s3g4CQEMAKhY8Zs95XMp4fLrdu4aho3FmKFsbIVuHmXQ1IpLcLmovmcsgqNhifvE9N2hmAJ/mCmcddNxTPB7vEPTUY1zlH9XkaqKY91SIQiqXM5M8p41fsGyAodgIIul8bd5Wdx8yRNkRp8lYghjfjKUJXo/9SRsqx9uTcannj1IRjXjjOF9tzT1vjXI8Ntatmyn6OLOU5H/wKsWfB0GNs7NldftKjjY/mjVxcp4qtaMnA9eJIdmpdC21PuEC4MwT0D4yltnC4QEF5mNlNpKLjGQZ9FDZVjTYNd+hljDyqDbXj1vvYz1HBM1BQb7u7Vw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV2PR04MB11325.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:40:48 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:40:48 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 18 Dec 2026 15:36:02 +0800
Subject: [PATCH v2 2/4] regmap: spmi: drop unnecessary goto
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-regmap-misc-v2-2-1ab2fc65b3ae@nxp.com>
References: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
In-Reply-To: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2P153CA0039.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::8)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GV2PR04MB11325:EE_
X-MS-PublicTrafficType: Email
client-request-id: ab7bf601-062e-4d41-b545-b9a4232d35ad
request-id: f3a119f6-a4bd-4407-9916-08df5cda3ba9
X-MS-Office365-Filtering-Correlation-Id: f3a119f6-a4bd-4407-9916-08df5cda3ba9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|23010399003|366016|10067099003|261021123027099003|261009223027099003|261022075727099003|261021121427099003|261102123227099003|261102124527099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	rvTxZqfa36f+x+cIhxFBsTsFWeC+g3v0u6aX+DuWf88gXkwFlJlWbJqdzhnT0eTtpq0NYIsO4/FzOaWDlII8nC0xIF8touACE6tFh4YLAWDjgPTAtDU2JPvlmIWVfqfQTZtO9o1fq1Q5OhNjZiDmh4QSwc87NPFLR1zd7Cczn/zsCwW7Fm5KYUWEh17EKtTngoHbHEX0F/8tEDQc1mliOc8mO83qFG53zZ8/Ln/q5h7GlayLaoSfVP4s7OGQKlQ5GRIQf/gjKQ0K0z4oqi2xlOB1SvicDHTkyvAX0pTxMEmwz3lZ252YRMW3Yky8We8JYb6+U2binWHKEN+y0FfrlBAJBeTgv/rQJ3QD0N+4uDTmHWSkbIYcE8b5wzEjk5JUSqgqFNuXoJw66Kb7SRHqaEJ05+77PChhzM8jq1F8jmA/Ka/XjoC4xf+U7wo+mRpNilkvFSnzQzgjmb8wZBDjiPfCKtOvKU1PDcic47Zt8ZT4ea7oOAuPipx9PfIYnEFLs8p3uqIUrrX98Vs+lY7BgWPDmRE5P7SOBHhMfe/GHr4+4CrTzFoaHvOOQYlfPSv5COzcaeCYFlQBkmrMUlOuuE7kORiYSz2Dqlh2/yAV1nNyyVlnho55nNLJ1KpMOOjVssfvJFQkBOqito72mX1D5zHfYZkFRpW+NMV8xnTdGlk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(23010399003)(366016)(10067099003)(261021123027099003)(261009223027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261102124527099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L1U5M0hQOGJQQ0tqRVowMEdlSFVDRVpXWjJ0emR3OThzNWJBZlhXeGhFNUdR?=
 =?utf-8?B?RjdvcTNaVkFuQjN6dzZXUlJXN1oyVnkyNHVBMXVuWFZsaHJ1NDFheDk4b0ty?=
 =?utf-8?B?L1NoZFk5RWk0dEs4TTNjZVRtSFFkd01RVEhTSkJhb1RucEYzRUhEMFB6QUZH?=
 =?utf-8?B?NE9mZ3NlUWdoS1JNSURhTXB4REZ1OXF0bU5OT0xtY0tIakZwbUVXekZMOXls?=
 =?utf-8?B?ZW5CZHkzRUR4SWxiR1dwSldpQU5EelQwZzBUdGxKYUlRYnRKYUJwNzFteWZm?=
 =?utf-8?B?cGZoNUZpdTNTdG1BRG1TTG9oRXo4bXpuMlVla2JQWVZvSE5UWjlwOHg3aVNT?=
 =?utf-8?B?UDduK0d0QzlaZmtLcjBjUHhUMlFkQURhZkpFa1E5aHhlNVpHMXY3ZlBnQVIy?=
 =?utf-8?B?TnRHMUJkUU11ZjR3OGVPbUxXTHZsanZpOHZiY2QxM01SMTZiODQ1alR0UjBB?=
 =?utf-8?B?cW9zczVUaVVmTVYxTUJVaEJPV08yKzh0eGM2OSt6UjBaMjF0NFdxRnZoNHJm?=
 =?utf-8?B?dThZUm5PbGtMYlc4Q3J0bVhPOGlTYkRYRmxEdHNZdFcvK0JlRENrTUJHbnU4?=
 =?utf-8?B?b3laUTljUi9oYUV1ZDVCZFJ2N3gvclc5Y1Q1d3c5aEh1WUFGVWVuOGlMQ1lw?=
 =?utf-8?B?NTFSLys3ZUk0cW5NcnVDNkNsREgwTDIreHJ1SU5EQU94MERzYk1XRXNLd0FX?=
 =?utf-8?B?MHBabVZRTXhJeFFqOExFMWZISndnOXhFc2ZTMlI5ejUrVnkwK2VYMjAzL0da?=
 =?utf-8?B?K0FFcDJlZ0ZhV2lCaGJOZjRNeWJLSXpEOUNDamkzcmlkYmpqTk1JaVJhbm9k?=
 =?utf-8?B?SGRmS2pPNDM0MDhKS2FycUM5VjFES04rcndKTkp6dEhWZDlGL0pSWkhvbllI?=
 =?utf-8?B?bnVpY3o2aHNLbUNZNjhFN2lTdXVReW4xMTRhUjFyYnhDQm1ILzRwZ2RFSEFa?=
 =?utf-8?B?L1hwdWZBYnc0aTFqOXNUdC8yaWZhRWpyZGtKL0pYNFA5blFaTmNOazJQR0JI?=
 =?utf-8?B?NmhhbnZWOEVJMnpkOHdkaUpHYmlXWEdjYnA0eEszaWtYYW5JYzBqM0wvM2R4?=
 =?utf-8?B?M2gydUNpQy9SVGZUV2J6a2JPdy9QZWZwVGpqZ3k3ZGVhR0ZxWmlHNUxXbHQz?=
 =?utf-8?B?VkNPSVZXbG96ZlhpM0FHc0QybHl5RkdqZEZBK0pJaU0xWW1ZMFVEbncvRVk4?=
 =?utf-8?B?S0RneFlYTjV3NExtemlGNkoyT3ZjV05kZkhiYUtITTBJb0lVdlo1NkFoUjNV?=
 =?utf-8?B?dGlnMEVlbjFXL2RZdFVSWUFJV1NwR1lPNDNMMEtqeForc2I5ZmwwMGo4WWJL?=
 =?utf-8?B?VGM2MGo0c1dQeURDTHZyQS92U3Fjc0EyRDZRYnhuQU4rdklrM1FrakNNVC9m?=
 =?utf-8?B?OEd2alh3b0tBMTloRTJySXNSem12YkxnSE5YKzRPbm8xbU0wSWFhNTRWemR0?=
 =?utf-8?B?aHlKUlBNWEJ5emp6eDlITitOQUpHM3d6OEVHM2JGMGZHeE1vU3ZiMVVtMHBZ?=
 =?utf-8?B?SThBS1pvWHY3MklOMGhIT0ZCZytHL0s0ME52dWdoeEdFanF1UzJYN2UxUTJ2?=
 =?utf-8?B?K0dEb3lrL21CcmQwZkRtanV3S2EzVURTNUdYUzhFWHArc3NnR2F6Nko0dndI?=
 =?utf-8?B?TG1ZZ2pIUXRYS2VhZVIwdHVXV3hYOEJnWTVXMHJlc29PTm1CeWJ6OFd1S0pK?=
 =?utf-8?B?TUhEbjI0N1NKbE5iS3laZVV3M0FjS285MmJGVmJwMXlFOW10czU5QURxemtC?=
 =?utf-8?B?ZjJaaStiSGZyd3diTXlUT1VjeDBIVW5TT1JHMFlFV1ZlMkFvdmo1MEhMVnFE?=
 =?utf-8?B?T1ZvcDIreEpZSTNRMkhFMko2Z0Mvc2lSdVBBcURpaVlVcit6RlRVOWtCSE1z?=
 =?utf-8?B?K2lvYklSY0tsVXdGRk5hUXJYUEZYM2xid0ZKNEVHRTBwcUpDNEw3YWZqT3N1?=
 =?utf-8?B?ankyYmwwUUFCNi9qSDY5TUpvWDJiYThqM3Z4ME1FMlZjSk95bXVxZVQxSE1R?=
 =?utf-8?B?TFEvM0d2dURLNHpoTXVublEzQXVkYVkvL2Y2b29ldmtiZHh4UWVucjhRNk5Q?=
 =?utf-8?B?VVkzWUR5REErbkFBRzBHQUJ6RU5rNG5YVGpmT1NmK1NsNHlDZzcvYjJzbGFt?=
 =?utf-8?B?a3AvYk5sd2R0ZzVDR2JSMDVqVUFlMVIrWXQySWZMMUVHMGZ0Mk96aHpXamQ3?=
 =?utf-8?B?UElhdFgrOEtnTGtIUW9XZzFHOGhhSTA5aHZmL0ZqQjJzNWV4RUg2bkFqelc1?=
 =?utf-8?B?eDJVbXhEc1cwSjlnTWZ5bCthM0EwaEZHMnFGTjRkbStUU0I5WVFONWYzU0FC?=
 =?utf-8?B?em5rbkp0MHVmanZvNXFHaXlmWU5YWEw3ODZMZWo5bVdlcDhORUVvYmVYeDRm?=
 =?utf-8?Q?Fuj4W89WbwsoNBGP9sqmkvFrKd7hBNr8AtdHk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3a119f6-a4bd-4407-9916-08df5cda3ba9
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:40:48.5374
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ikpyr8XTKHfqqgBDMHrRCi7Y8o56u9zqxFlEhOaRXyNBv2Jjuho2nwTwFlZ7GpZ7hXcX788d7Yg94XyUrICQz2PsCNqOZg39BsIC45jfeYuJjG9XbuvORYINloAssnzD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11325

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

