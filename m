Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579646;
	b=3iv0lm1YZWrLN/I9AnbV/nj8IxwoUV8GEg27mC5EGj0Hz4kJcHaY84YiglHmcVGOAllQ
	 vnlq7mZybpcgdeQRXU8SjCI1wscvf8h8/Lmld7d3emCHLlS1Dym0KkE28LpuMtmjsylw2
	 lN5LhJZICE94gmSMafYgquSz28cutR5xxl3+j8AgH3JpTIOUH3PXSuLEtacnLjeT4a6qY
	 px1T4R4zt4WWwnKWCI2gYtnysgHY6ZBz4C+1UT9wVxCaVPQL5Ssk6bZjL4j+/q3umhp+K
	 g5+pxi1eyxnbVRmMk8XVZdECEG0ZAam4O1Naz0zFsefQah2rOjdqiytBXh7w4aiK/sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579646;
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
	bh=dHBTN4iOaysc4xEaIS/cxbYjwXDnZ/VntktRkyjhZ4c=;
	b=X4iTS4k3FOJKtNRnmroB+lFzMuegO39x7ictEbAm/oNe92wZ5Oes9iFrHJvXEK2zIt5b
	 XjC0VdP4dvD+LUNjYowusUymwQ9GFp+yCKFyN+C+MeiQTkbq0H8spFICtWCM+DPO0IcU9
	 l8lIGW12iGA8jFbEZ0wa7ta1WJOokJuRv7/s8hBJFrVB16WC0wd4FWOSSglwdiuqK7JdC
	 4xklHAVSRUOWLf3rZwWtVHc0QHoSdJJCg1/aj6wo70z/jPe+uzhFuRUcm4Et4ww+HIZO0
	 qXOhwntrqWl+HQI/xVUQZwrPQ+R1n1Ri1GJrXJg5TAOymlhJQu8srwCje/nSfSnWD0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TJQu4pjl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.24
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011024.outbound.protection.outlook.com [52.101.65.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DE2606A32E
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 07:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DE2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TJQu4pjl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cmH+fn9LdXEBWlDI+N1GT4WNRthiQYZE1nkmbH96R+XWABK5RA455zk4uTDhcStxncgRP7ogVqoUC250MHlAMNtxIImSLDd3FW2Eob3w+X6IaqwShvbyuHsXRrLRsXQBG/NXyr2nC85xsPZm8G6wnsruW3jZRzyOOtVVg4LDr1TfEum1ASSsM5nB1+3Rqoh3l5fphlmUb6e+cDYt2nzpDKg07lTptjPGlDIY803buBJGh2lwvMREBKKAy+85JLdKzrxsU70dKd03aFZVSdtUBMJW9JHG3nHIdQGo2e94E4yhnm8LKRELv8sgVPHBSVgSiBwQZKgQ9BbrDwGevaN22Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dHBTN4iOaysc4xEaIS/cxbYjwXDnZ/VntktRkyjhZ4c=;
 b=W82kPZJRR9x1wJTYrZpJ6bZiwwt5xxtIAAem7zUZngeId7CFH7y+DoghZ5FvgCZvSPNd0YURNG6IJD+q7Iy/SoGbCmGc6zlDEO41jYIYWb1Pslb7E2mx1Qt0qHT+fkwmSGYajis+6hcyVo0PIqTfKo4iSToLCvaLut4HDRuOACB+Kc2owMI3I9229PscxIbeL8kKkS8S/7ON7sGGHqaJwp8ejj+2GaZai7ePYQICmoZ3sAU5JV452JNfrLQECs3PYlRzkYOC+6aaMEKqXcy9bdhOSdfi+7+pwHLv2M13oQVUxmtBV3XXampKyQZXmPW/yTaJBC+T0sOrzIQcbwIuOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dHBTN4iOaysc4xEaIS/cxbYjwXDnZ/VntktRkyjhZ4c=;
 b=TJQu4pjlz6IFksdZxal9ksFoENNNJxgXdy3tZcbldUfJsXsVwAKz93Vo9j8KOvF1GqY9msxJHsH8wGw8x3yPEhOez2IB+6XH/c/uPgzu/WcsJEsZwLpwzY5BPgJ0+M6wTK7S6w0dJRCF5+fyCY7Qz3Oczre4yN+kZcHMtkfGGON5yoa9zsM0fve002koqQtMrm3MXAdVlNE1ce2GQ37db6JncskDzbocSLdiYHuwgFOmwKTDYEgg61BcTl2uN+8Y4tagv9/niCVxCrfEHJVmFGN2gY6fWzVixy9TNwAITfNOweZeKR/g1pWhHoIehEL9CAh+3GOR92TqXKtO3UGHZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PA6PR04MB11885.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:40:42 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:40:42 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 18 Dec 2026 15:36:01 +0800
Subject: [PATCH v2 1/4] regmap: mmio: use cleanup API to simplify code
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-regmap-misc-v2-1-1ab2fc65b3ae@nxp.com>
References: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
In-Reply-To: <20261218-regmap-misc-v2-0-1ab2fc65b3ae@nxp.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2P153CA0045.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::14)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PA6PR04MB11885:EE_
X-MS-PublicTrafficType: Email
client-request-id: 865579f2-a88a-47e4-a9bb-0458794a9815
request-id: 87553f54-2ced-4aa3-8cf4-08df5cda37bd
X-MS-Office365-Filtering-Correlation-Id: 87553f54-2ced-4aa3-8cf4-08df5cda37bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261009223027099003|261021123027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	GsRbxsZVcfSm8qY9GQ3jC/FUz8xERV6DVDJdahh6UkKOQf6nVaIDDsPCtX/eaaTon7saXkTI1cHM7fqDkMUT0/lVbe+1rrC/WVOXUaVEJII1917LFT9Ecv3OnkevdeO37VNFDjI7QvwT4Trri/jdokLdkvLuWZ+/Df1eLTTtsCT2H9MHUlZmdr2uEGe7o4hpYCRquF7+6DPeU2NiUscToSB1OLpHOgTxKat1lCDtFJ/2JZNt37ci1YgjmesK+hZO2UhnP+zcPEqf2x6xvBCg+AZuPw3xEF+RqyCqSxlkpMS4DUq8mutoUFWP1SbcdXA35nSpJogEzUl9rsVaW2qTHVidgkl3f/gEeMJY5oPbwbh0A2QrpMxK+tQ2NvaYzt4Vc+oi1MdkgibpoVdY1S11dq3OTSMLEDStmabIa/O5ALm1fh2lYNbjtOT7KFN1EwjyvhY85BlztmIaXcCriBebju41eeVwJTgYWL/sIC+5CwnvNxyHhtw5mVv1WpR6ktylrQ+HDXQHQgOAxEx0oIPewca+KyOfNnUP+fe0xIIEjkNmlDgkFO/wxuKnR6Gr8yxH2LdBC1idbqmC1LLbTsHY03E8Om/Gb3a6titk5zk429oPXEnPpDyWGS4Td0UP5PBUpZzihKREjmVf52lM16JTdt6NVFOIEBIqg41H4F5RJW4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261009223027099003)(261021123027099003)(261021121427099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WGFCaGdLVlErMW1DcUREUFpoVTl4aHNaVE5ITlZEbGRwTzBYTUpEZVNsVDlv?=
 =?utf-8?B?ZlBjQ2VTekU1eW0xWWg4MTQxSGQ4UHVFNXdXeWx2SWllOTg1cTdmRVZGL2lP?=
 =?utf-8?B?UmZsL29Sd0hDSlFZdVl4YmtPb1VMejVhVXZyK3pqbGxLazRKcjFIQk9ML2do?=
 =?utf-8?B?UFdkdFlSMHU2bVpMZEFQM0s3dmRVK0FRQThrKzQ4NFpRYlBHSWtGUE9TbXdr?=
 =?utf-8?B?REo3RjF5OVZocCsvODVZK3BmQksxQk9XaGg1Ym9xMUg0RmQycDg5ektGZkV2?=
 =?utf-8?B?SmE5dUNaS3dKSGRFMk1acEl1YlZXQlpscHgrb2E5Vk15bzUxRXlJdHdiSmVZ?=
 =?utf-8?B?MlZYRUtoTW1EOVdBbUcxaUtYd3VBUndRSm1BRGdXa3l2bFV5MWd5VSsyRjJk?=
 =?utf-8?B?azhQQ0NEaUY0V1krNzFiK0plODFyMWJuT2hFcmliM1p5SWVTUkZtZEpwYXFG?=
 =?utf-8?B?eDRXRitWV1ZqZjFvOXpXZFVPS0JRRkZFRWY1RjlNRG9hT0JKa1dYb1FoVlpS?=
 =?utf-8?B?cmJiazBOckRSTjhRdUV2RjRaNjRqU2FhOEpvbjRqOFZlSU1kSGt3bDVQakw5?=
 =?utf-8?B?aW1rZXJyQ0MvSElFa1o4QllCbzBVeXUrcGFOd2UxN1ZSdUN1bVloaUtIb0xs?=
 =?utf-8?B?OHFkL0FEcWhhSWR1VlR6eUZUa0hTUzFTOW5sL3pLZFpYSUwxVEo1NEFzMlBJ?=
 =?utf-8?B?RG1lTUdGSUpaNkxIN25rTy9wZDJkNDJyYTNqRHRXTU02SU42NnFYSWRzdGt6?=
 =?utf-8?B?NG1SQkYxdWFXS0lLS243blVmSlphbmFyVUU2SlQrK2VJVHB2ZG1BQ3IxeWlP?=
 =?utf-8?B?L2VoclNyZEpnLzRWUGJtcVVtTDhmNXBLTFhXVUVMSmlMbVhyU1dPS0Y4d3Jr?=
 =?utf-8?B?K3diaGNzQ2lyeG9WRkpMZk00ZFRidGNYbVh5RENGOUVrVm1hZlJ0aDIrU3I2?=
 =?utf-8?B?YVdHbEZ6NzRRK3dQejNudVBCMGN5bUljZWpVK3lPcXNEMDZvOEpSYm1EenJl?=
 =?utf-8?B?NE1xajZMOW85RW53WjlETnBNR0p2YVVvY1BQdlAram16dUJGdzBES205dVZB?=
 =?utf-8?B?dFFSSDF4ZzI3bVhrZ3ZxSFhldnpYeEdNaDM1Szh3TUpTMFlCRTNrRUozNmcw?=
 =?utf-8?B?QlV2aElEL1JZR2syYUdMV3FSekFXaStFNTJzekFXWUNTdFZYOGpCU1JaNmJi?=
 =?utf-8?B?YUVkN1grMVV4N3Z4cDB6RThzVzM4Q25oK0Y5dnlneHFsK2Z5UzVYL0tLM1Y4?=
 =?utf-8?B?dGxLM1NBS3N1eUhWNG52d3N1Zm84SThGZHVOWDBCWWNsSEhLdlA3SjNTZ01J?=
 =?utf-8?B?QjQyazgySEFodmdhNXhTM0srNVYyUnVNdndrL0NGR2ZCTjBJM1MvL1QvUWt4?=
 =?utf-8?B?SXJQNEFONUdmaVFQMXpyRkhpWGFqQVpmS09wLzZjM0JUbFZVTWZqNHZMN20w?=
 =?utf-8?B?Z25nc2doQW5KYks3a1lhUDlvQ21TeVJ2MXhZRGxVck11Y3lrZndIcWZ5NFVR?=
 =?utf-8?B?Vi9YME0xZWNacDlCTUs1TVdlOVVlb09FSytSM1FNV1pYT1Q0dW4yeUh4cFo5?=
 =?utf-8?B?UmdwTGhyR1puY2xNSUh6VHpkaUlUWE9jTlFrNnE1YVlGa3dhcFZSMFpMZGhY?=
 =?utf-8?B?cFVxME13a3VoN21uOU9seU1xMUVNTEo2TTBmdUYraXl0am8xN2R5UDYxKzZa?=
 =?utf-8?B?ZHc5bUJqV0RJV084QUUyN29KZmZOUmtrZ0NiVHhPMlNFeUdwMlZWTDJwS2Qy?=
 =?utf-8?B?S1U0QkNHMVRUbVl3QTdoOE56K0FKRm42Y3ZJOE4yYW9QakhEejNtbmV5YTBX?=
 =?utf-8?B?bVIrNnFHbEpJalYrbHZuZnFRSHNtMUxBb004ZXdxcWEzN0lJZlcvVmxKNmFE?=
 =?utf-8?B?eWZkYVZBWWhYMmUrQmtpamRNTmZ1VGkvVWdNSldJRFE4RjlOM1BEc3FCTGtL?=
 =?utf-8?B?ZHFSUmhWVlJwUDRLR2xCREw2ZjFuSGlEanVrMXMxT0ZmcUI2ZDlGUENmUkRH?=
 =?utf-8?B?VDlVQnNNSWROMmtNVVE2Zi9uT1B1UGdUeUY3bHRxc2hrRnBrKzF2U2Iwak9S?=
 =?utf-8?B?TFhmSXgzSHptL3dmRHQ3WkxHN25VRUJ6ZG5qTXZOdU1YekNnZTgyQWt5d2ZO?=
 =?utf-8?B?dnRWMDNPcEZ3RkRoYUVFWUtBTDNIakxtSEJXeU1yK0trVEdTa0l4allzMm9I?=
 =?utf-8?B?RFlmVDM5SG03U1ZFQzVBMkk3WC90NVBXS0trMDh2bUFEN3pneUdHZS8yU2hG?=
 =?utf-8?B?TVQ5aG5DcU8zVlc2UTBHZHY5cEJtRDBPeEJQZmYvVVNzaDliRXUrSmNGOTdT?=
 =?utf-8?B?akJ4K1VkcklkbkxKOUxhd1ErenZLdHB5dGs1Z1ZvSmNlZW1sSGRlNUdrWVBM?=
 =?utf-8?Q?mVmm0KZpm039N22Nvrr5FzP3NV0fBIGoKVPId?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87553f54-2ced-4aa3-8cf4-08df5cda37bd
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:40:41.9428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m/YkUrbCjn/o+RfK0m+NQxAAmYV5MDlnDo3S3T4/5J9tHxMUMXMjUbhXYiXiq/fKjbOYc4iCCPlWHnlfnZevjEhEHx/KGEQiGc2diSTJqUQZCW+L+guDN/DzcQSPipEg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR04MB11885

From: Peng Fan <peng.fan@nxp.com>

The regmap_mmio_context is allocated with a __free(kfree) scope so it
is freed automatically on every error path. Remove the err_free label
and its explicit kfree() call.

return_ptr() transfers ownership of the context to the caller on
success.

The no-clock success path returns the context directly, so the
scope-based cleanup frees it before the caller can use it. Use
return_ptr() on this path as well to transfer ownership to the caller.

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

