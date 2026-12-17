Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476017;
	b=ffR9gNHlAjpC8WBVmcn9a/+WN7IsgwA/dyVpI1wJerQm5ldwbhYyFtco3va/A4U86P7x
	 OUG5NjzS/P38JxYeu+7hiGqfhKt9VqnazapAzrywdfptHS2QtUTFS810zbRc4F2SkVqVN
	 7CpWHdMk4oPgljTlElpm8O1QtltjVHQVl9XpVkuRn7EGgY+vfa07jAJvHZFOp8lrho6qj
	 d4rTFtTv04u+uf2rDXstCxLxU/MbvmekNs7BYrZXkBT+YsVoI6r1rKZBhQS/Ptu18nDhw
	 xMmso/i0whUlWbyyrvf/B3m0mnGrX5cWB5zFebAh7AB0zwEroFa7H1xGk4KIO0RgmDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476017;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RA64aX7Im6oSTAA8Gec6HB/A0sVyeQG3/o9AGE1KDLA=;
	b=xFuU2Pr02EGDpQRiYAJLgT7fRdGX1ECsnA21NCzC0Lzw4MLJccZMaPxx1Eq8UQhcKuA1
	 rPz0FUMdilqqeonbzYI5/O5qoa0Eu3fHU2ZiwlderDJj5VLVSKhg125y+AbJEp1VSJK9d
	 9aBABqr5ibKh5TRUK9UfTnUdMe3Qs8mzWVDOhl2qgPpe6y+Xqa9DPkLsqmHzJO4NB8kB/
	 tdOXLc20bbwANm/Q4adtVCwZlXPx8tIbrb05vJzAS9Ka987C3gxT3Qie2P+LxysWHRqAy
	 w427gArDOmmIe0hX9b5eGoFDRluMRgWGnq36n2rj7AohgDyeULbdUZ+j9ktD8GRo34A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ublFKezc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.25
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011025.outbound.protection.outlook.com [40.107.130.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0324606A320
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 02:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0324606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ublFKezc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QgLw3/fD+tbvPtb4MHH6/TjF82iaPHg59YLbRcrJps5HA0yz/cWWk53gnLAtWXG7FTxyPB+p1jI41wKrDDXnuQxAAew6VPVigTNYCKzrI3R3GI2uI1OpgSmK/UNrMtRt1coo2pHZwzq7gS7IPZfXbk+7uMh2i3UgssVarp4TcMpAlLnepdYaSZkkoRBlDeiLMZlqDa7jFKOPJzUiindcpJ4WHIju9p1EY2ElZvMVq11JTC6/395JCJfAYFF5vG5P5/NT1teOnO78qlSlQ5q1F0C9ji5m2Fdyzw4r2A9LX/dD8mjui2stx1pLkdv7NLrPgbiW+dzdozHNm0pvMFq0qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RA64aX7Im6oSTAA8Gec6HB/A0sVyeQG3/o9AGE1KDLA=;
 b=TXvW0abhY3uxJXCTrRD6Z7xcOhlQ/qXq2jrKlwLPfUUjbOe0yf/HlwEB+8eWnZOvrb9WfEq0LBnV2OOgFTpfniEoXEN2Fp1Z5kBJD8WjXIW9xhWp5NkT8x5/IlUzE8MykuInMV6JSJCa7CuhBHDVyDHmFzsw2OuUZ2Ox03cUgkDn1pwBw8VXfLclDFjA0ZFD6x8WLyLcgrahe/lE/X1j0gFzQEspzMuygDe9LifRWw5jIWWfoolS0NsgtL1BQeTfIlpaIFD1a/iJUwr4SvbIrbz/W/+ZTIe7e1j4qCcsheuYp+X5+cqi6DLjKd8HrLLjlg+qO4MeUo76wFBmXb23Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RA64aX7Im6oSTAA8Gec6HB/A0sVyeQG3/o9AGE1KDLA=;
 b=ublFKezcs9Xlga8iLeW5OuxeReb36sbDBbeILo1MNP0XKryP6DE5k2ePwz+jktpx/sgQPe8/6Qv8+DYDeMY1L6BWAJDbWVt5R33rWNkJcf2Rch2Veut3e/oy27sg6GAjOCFVthJY0LZwI0n2srZ9JsoFuADI4+AryDe0aBBYeh4d6T093Rfa8QKg9OzrLdoJcZztGrwkYJaz+5JVeELUnW5HHgzYEM4iIX9YtdGuK2dgnboRC3xIuPb2JJWn2luXTk/AmacvSE9gVPXtsCYW4WVawMmgIn+2bKYGX707pUsP1/z6YEaa7BG/WAe2dqYf4KvuIc8kN1Q/5ypXRZfJKg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DBBPR04MB7691.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 02:53:33 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 02:53:32 +0000
Date: Thu, 17 Dec 2026 10:49:46 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 1/4] regmap: mmio: use cleanup API to simplify code
Message-ID: <ayNNypLXN-43-k1w@nxa18884-linux-1.ap.freescale.net>
References: <20261217-regmap-misc-v1-0-ed065201eee7@nxp.com>
 <20261217-regmap-misc-v1-1-ed065201eee7@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-regmap-misc-v1-1-ed065201eee7@nxp.com>
X-ClientProxiedBy: SI1PR02CA0032.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::12) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DBBPR04MB7691:EE_
X-MS-PublicTrafficType: Email
client-request-id: d2a19098-5330-4385-9c88-455ec2a55f3b
request-id: df05587f-ff8a-4882-3072-08df5be8f00f
X-MS-Office365-Filtering-Correlation-Id: df05587f-ff8a-4882-3072-08df5be8f00f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	w45xLVRbzLYq4AaoH9n+2yIv4cEM6fGaIKndN2xcYXeZIZSffcHb6tQTZ2TZdknzViCSSOp+HGkM9xjHY3J1GRLpHj+dbiaj02b2C93z4Dsrc4QW1Gc7Yy5i4ozyMJE89cnEKFirD6vcdRWF3u5bcFazkInhIhi8e6+mFqauhRsmWA1RJRQ9EqoFf6jBdaRwP1cNajuCwK4WJbZx39B6fKaHeA7//uQrFSmKRn3Ion592cyk0bLS0I4O3xwvq1KNvRDCscrbt93wCgx0A47zG+fTigjcw2RXcyOay4cGgTHWDUji3gBLzdhv+y5ft3UBNhmt8EodqbCFsCMVYXKzRQIJVC3WeTS+HI6Rm6SWwEi4kGkZwpZMJ+szZ0GuIibs5ZuBfF7+D+QpN/AaEsRdNeirXWncQTUI88PLKcg5taCRcOe1z9ISN+9SQHqfrtNT+TQMfyJuaLuUIYw1VnSA5F7jAzo6L6qmoUfjTqt2YfkefcKA1Q3T/+HCiDBWSxqB2JmKmcWMz8pUoj0N0mi9hpYpi/J3ZQmJy1C6FnJ1uyQlLd/RUolJDugZgGkuUKHJEODfI8w66fYH8t91/YSbmpILIwwRAAiB760XbfSuitEb9dHSuSoqOw6rwvTteFtV7ZJuGreLG3YHE9iMjbK8NOsusw2Rn2gYfZAQkWovQ7A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ivA1xVeVklzIaOlrhSA7enAi9QILXxp/epeLFwMa9rZN+p4Z1J06jOQ6wlsd?=
 =?us-ascii?Q?A3vVQnDgn9w5a3o97Tq9fPNUKl1loohbN0fsy6LodBk+GZFsY9PLvUM/HGy+?=
 =?us-ascii?Q?NK/qjTnP6RNpH9rIzFUD9U9Aj4AO2abJm413PaEgFRW5bvctlfvtg04OU65u?=
 =?us-ascii?Q?sE/893DO9mm1JVPfHJQPRtTkB+H34CDt9VeT/eRW18QgwCfSlXoVdeE3xQ5n?=
 =?us-ascii?Q?CS3u5gqzxnkr0JV1BQqTUzx3v6Aot/Y1MnnVDCbKqfGZf5VuUTJpwBCMHAHn?=
 =?us-ascii?Q?wbO0PqULs4OlLtFyLEuYVady3uNLfS41X9/aF7EHFGZzAw2BihdSSuqGRYGO?=
 =?us-ascii?Q?0BOgl3lfj3QjhFV5jCddyYl+w9hWjKA6zHMaLiG9oYhd3fuqV92CghC2kHgC?=
 =?us-ascii?Q?6EluoyGomCffo3kvEZA7CRDk1KR+627fb5jimyn9/SnmGJDlnkX6tfm1l4n+?=
 =?us-ascii?Q?eOZAWKg+QOu7NSk+u78XClQf0got7qH5Cyfg4B66182W9lFxGw9tecmh6u6d?=
 =?us-ascii?Q?cdjb4clAN3WP9Tfe3ec+Em+3tNC7l9eBoMxquPPshB4b4csa5d8vr0i327f0?=
 =?us-ascii?Q?6heVKDjpOtRpCsQsr4Y7jvQylpW8duekllYTtdYAeFOphpr9s1+GEHkaj0Ll?=
 =?us-ascii?Q?J576I9asQjb2A0/YKLUInEG5s6rKUBC9f8pNayzyTa0pUp8Jh8XFce5FIJBh?=
 =?us-ascii?Q?y8nyjtIPOjGVCuQcTqo5VkqfLyF8leMGxTzZZMHsCbZMBjmA5DKGK8cj4Y6N?=
 =?us-ascii?Q?BP0dNGFWKRdJgSqs3301i0QVMciQbf734Rf9srpveVxyauRvtFNnxi75qOW8?=
 =?us-ascii?Q?EZkMbgrKdr41vblj7n81ZyeI1RfklmnpjCEBbBKYC1fsuGVxdBrrj0+nNsT+?=
 =?us-ascii?Q?vpZ+Zoy0AqjvYLi4m+X7/HmuIZyb0F1S4EOIV1VkiIOCLedbGiIskf357gDR?=
 =?us-ascii?Q?bE/31G3oEv1TNLgXI4xrsp+tnZ352zNHFqRdvQ/O1/lhcmIrN2RQsZZT4v/Z?=
 =?us-ascii?Q?zzplPZfFOnmjq7guPnqrbRrzEh69SyjWqpsOSNC11BoCui/QgVXEX1o8MfBF?=
 =?us-ascii?Q?4DYJkJ+NuFB9FTvc2mdC37py9M14uNfBnrYkFWn8+0WRJzE7saOD95At42U7?=
 =?us-ascii?Q?CY6W3Wv4603w3dKMY5AP5eXpZAdIMb/+8SZMKAjA21YFFt7Vm6YIxmPMAuNZ?=
 =?us-ascii?Q?S4hmTXSot6h5g1+0HtQg94e854B8TeZtqRrTYlE9XC8C08zEq/cVMpb6bx9x?=
 =?us-ascii?Q?K/hoENcD26uf/Yio9O8aEtY0hHnYDds4GL+t3aaEwVe2eXxdBnWM7aKAFi+z?=
 =?us-ascii?Q?UVN6/1CvDQyIO3X+UgiartgYSyglZ0HwWSujWBTQhpI6uGacoyG+XcZDgArS?=
 =?us-ascii?Q?RDKWuc5X368n+0ODG9w2gjUcxNLCtGwwMhnKENUUgXR3u6y4ofhG932cE7pd?=
 =?us-ascii?Q?99PWaF5l/o4LWsJVbc/WBa0c+CAuAU80fH8XgSj729UKwjJJpDTrtQqFxCF1?=
 =?us-ascii?Q?ud0rCl5oKwEJWmREBMolzRZuN3DIzChFTmWvIovqcozyIfNCz4S9m1cZrSrX?=
 =?us-ascii?Q?7YAwJ7hKGYZLfE7bfNfUh3lTsQaIgAkq8tYkWT4VXcvBff223ZDfEckm/ZKg?=
 =?us-ascii?Q?NLMIpEplliEwf95P0wjVm4Q2Xz9ZpN/jDEG5JMxCkBfVGSwTNYo+UCsJT5YI?=
 =?us-ascii?Q?y0dl7D23cvvGTXp//4t7jbAoLcVLJYZF601A2a6hG+wLA/teAVlZKPiyvvOb?=
 =?us-ascii?Q?eDu/E8EglHI/92eaC7WG1GItMYOa7Q/PGQQkjYlWZ+8AQ+6qOiHU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df05587f-ff8a-4882-3072-08df5be8f00f
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 02:53:32.9242
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oxEPP6ORpep2ZSuRgIF2cyLiwgQm7cZ4B/ZOuPsBYdMHqk/yo+Mhkk8kYiFbQK+TWWzG+poGa06hBVbe0MfO4MzslVfqV28ZjIiQxzQBgPclZA7TTiJSCpD5hXhKbi6N
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7691

On Thu, Dec 17, 2026 at 09:55:13AM +0800, Peng Fan (OSS) wrote:
>From: Peng Fan <peng.fan@nxp.com>
>
>The regmap_mmio_context is allocated with a __free(kfree) scope so it
>is freed automatically on every error path. Remove the err_free label
>and its explicit kfree() call.
>
>return_ptr() transfers ownership of the context to the caller on
>success.
>
>No functional change.
>
>Signed-off-by: Peng Fan <peng.fan@nxp.com>
>---
> drivers/base/regmap/regmap-mmio.c | 23 +++++++----------------
> 1 file changed, 7 insertions(+), 16 deletions(-)
> 		}
> 		break;
> 	default:
>-		ret = -EINVAL;
>-		goto err_free;
>+		return ERR_PTR(-EINVAL);
> 	}
> 
> 	if (clk_id == NULL)

"return_ptr(ctx);" should be added here. I will fix in v2.

Regards
Peng
