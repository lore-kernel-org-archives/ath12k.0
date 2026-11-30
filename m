Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66338606A33C
	for <ath12k@archiver.kernel.org>; Mon, 30 Nov 2026 09:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AI7bQspW;
	dkim=pass (2048-bit key, unprotected) header.d=westermo.com header.i=@westermo.com header.a=rsa-sha256 header.s=270620241 header.b=W7aEZGRa;
	dkim=pass (1024-bit key, unprotected) header.d=beijerelectronicsab.onmicrosoft.com header.i=@beijerelectronicsab.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-beijerelectronicsab-onmicrosoft-com header.b=gSeXPZ6/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DV/Fk0PigJjo0zOCZyfKMIBadiREw8syjeDITBXQl5E=; b=AI7bQspWIwctWMyoxmqOTkKK0f
	1nW0+bc8CrDwV4nP+wwiF32V3AzrIdeMlFannLDbtRj/JUKDqBVsq2CcAcK/aowf9cXrOIaPrZ0pP
	d5TiywJndCMtyPJYmj1dQw4GjxyylbCXHDvooNxCvnt9YBG/FFznExh78ytvbp6sVc2E+as16cRfT
	odwq0K572D1NCI46bI8x/MwhOua+gCfu0yCxZOMcLLgxXcJrKOZ0a+ejvKnZ2jetIlRVVYzqqFP4X
	7C79394zP/HpCUXeIUadFLibr6snOZcLm7UvH1b3X3AbJ7nixfpE3ERZhKZCTzS1s2eaJ9ltfGjPD
	44MwkPTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxmj-00000003wjp-1Qv2;
	Mon, 30 Nov 2026 09:34:57 +0000
Received: from mx08-0057a101.pphosted.com ([185.183.31.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxmg-00000003wj7-0Whu
	for ath12k@lists.infradead.org;
	Mon, 30 Nov 2026 09:34:55 +0000
Received: from pps.filterd (m0214196.ppops.net [127.0.0.1])
	by mx07-0057a101.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6AU6IBhw2008138;
	Mon, 30 Nov 2026 10:34:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=westermo.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	270620241; bh=DV/Fk0PigJjo0zOCZyfKMIBadiREw8syjeDITBXQl5E=; b=W7
	aEZGRabT7DAeMCYh58UMHr9kKFXPMDpj5ctjQt0mcwe0oJhkfk+2kR3wFYsQHwwi
	f/UYAnFLtJH05pejvRka4jpD5rbZFdCEgmKmIIfz4S9SBneREQo1bs2DJvq4jMZ0
	x2EJT4IHEI5XaIo8NyxmjqzcM1K5HU8ay0zqgXgso5v6pjwQp9iXRi93TbGFtJIc
	4n8wpm3SPTp7oNZHst1nyZkUWTQ+k8F2zSX0jGms7IBzvNDLR9pWG5jH7a6mqmWm
	IMnWBzDjQZQNHra0zOjgIZdnU5t1XHtq06QPLqid3gtBVhSq5VHYLNasdpX/u+mN
	zg4rziH9D8JAUOPHcKXA==
Received: from pa4pr04cu001.outbound.protection.outlook.com (mail-francecentralazon11023099.outbound.protection.outlook.com [40.107.162.99])
	by mx07-0057a101.pphosted.com (PPS) with ESMTPS id 4j92w487gn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Mon, 30 Nov 2026 10:34:25 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nnmSCjlCfetlkRpuQoT3oSbJ0PYqU4WsNSeX5LjC2uwgDJMc0VL/jfCQ9cyptna8kSP8C9oA0OTrdipIDE2X0IbPTZkAx2Q6kxXa1CE6K1yi9eUQilx7jqfxU40CAAolh9jDcv7nn6FC01rnTiYfYWLgDSZ750nkqZFzePxf4/doGJaNYSyX4CeRKXjrp415eO7I7eXuVwnEy7Wzm0XPZUJ+2RGK4eHycaYg5H96J0MCI5/jytxFbhMXTS2DNkYyvYoE9tOlk2QjGUVadk04PjaSvRTxIXLD2PpKev/yYV0z6WVTuiXp1G5sSnstcnRlXR7U58m80/Y6nESq163MWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DV/Fk0PigJjo0zOCZyfKMIBadiREw8syjeDITBXQl5E=;
 b=XX/8jOzEQrzAmhZdEIxdbO7hsNbhMw5K3rCuD8n72cN0afdqxUdRZ1gCOlgP3l+rGauHXM4yqVZdBWKAQ4KkMqSmNdPpIZShAumFmVM4E5NaI2ZYjf5xgCqrXDOoxnF/T+SGtFBXVshzsrpNzZpZ8rVXnrsKZP2BjdoGSkpj4KgAP+zzjydniiX6Rp9FlqSYR8QTpz3Lb9uZOKxP5SWk8zIGHR+HPC2qIa4QmfxvqTEBanzoS8JvDO+OY1wXMjgUEN9QjsTiLosWlwff7GCbXcpRzMFBBSlUhzRQCybf3bJdfA0MkC+pbcBrjXzz7CZJkNttn3A8hx6DlK3yIi+kQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=westermo.com; dmarc=pass action=none header.from=westermo.com;
 dkim=pass header.d=westermo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=beijerelectronicsab.onmicrosoft.com;
 s=selector1-beijerelectronicsab-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DV/Fk0PigJjo0zOCZyfKMIBadiREw8syjeDITBXQl5E=;
 b=gSeXPZ6/f4plp3DPqd0and2AXAdEzEKBtTcU4pM1uFqZ5wpg3whQ4z1giOeNVMVi0LBN3Ewm+8h3Fvo8A4DNnHSsmWcYZAZmG9NbeEirJT8Ut+PHJdCBRc16aLXA6QOsjDpPX8zPxzJ9khp6pbIOjdufc3emTVqgkMVyJhdtsUU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=westermo.com;
Received: from DB9P192MB3090.EURP192.PROD.OUTLOOK.COM (2603:10a6:10:5e2::11)
 by PR3P192MB0603.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:4a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:34:22 +0000
Received: from DB9P192MB3090.EURP192.PROD.OUTLOOK.COM
 ([fe80::656d:42d4:bdce:a46b]) by DB9P192MB3090.EURP192.PROD.OUTLOOK.COM
 ([fe80::656d:42d4:bdce:a46b%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:34:21 +0000
Date: Mon, 30 Nov 2026 10:34:15 +0100
From: Alexander Wilhelm <alexander.wilhelm@westermo.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org
Subject: ath12k: QCN9274 firmware WDOG bite after QMI set mode (-110) on boot
Message-ID: <aw1DF6j6OIK33g-I@fue-alewi-linux>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.2.13 (2024-03-09)
X-ClientProxiedBy: GV3P280CA0074.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:a::34) To DB9P192MB3090.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:10:5e2::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB9P192MB3090:EE_|PR3P192MB0603:EE_
X-MS-Office365-Filtering-Correlation-Id: 5546df64-e376-4394-d7e1-08df4ec51d52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|18092099006|6133799003;
X-Microsoft-Antispam-Message-Info: /K/b1Zq1jVZu6ru5JUp+Bg1+6tvvE9hSXX7Wp6Db+ZKW6MPDozRZaH6qOhytXD2XhxX1H6NGeHjyxCS7by05QZcIPnmOJ2pIYxXGWVpOvCCWdJcSynSLMkvzRthYZ0rJ1GrgGIyyfwGkyJbj9dVelAQfdtxRjxj4SY3L00OEwCekviuZ/MtXRxOBGGkV9e7YVnKfZuDAUVkIwmD9zgmO8PMmhp8tyMG/WDQSlyQBnh80w37oelQPkaPOEQNGs3pSsmbDch+UdvLwqU/CA0QSVBSxbHhLDL4FEdNJzhaHxzDJ8Xdqhzxea3rU41jgVx/PpZgqN8Jp7vYQd6EFNQErzP8dxpmyWJfNGnCX0DO1ZZ2agQxPSc9QN0t2Oqm3p/LIAZkQInqt3sN4N5kwTZndQZPY74TEn4+GZffrnnplyb1T9hVTJnTBOH+4xGZ0bBS12MpuNRSekTAxh8awQ5QkaTwtlFcOgy61GQbbtQHh4vgYtD7E6/rlvpn7cZlopWIwgeF7df3ByeT4NVBssiZcQQxPZyKzADt5JJu4BCa5XA14Oo3SAvrVy0wP1ososiMk+XKXBdeLGwH8LIKCYAZNKkCHdTbN85HRCdX+NTG+s7WMjbPK6AWmsdNE5KXdyehkXFMyWfIBnOpLXOWEySd4Jgshh0lNdY+5aRQA9OPQZ3Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB9P192MB3090.EURP192.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(18092099006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q+XjWLXSSXAPhYNhqui3/HX88urQshypg6qPwUX5SAszjm6pJZOpgluRzmPs?=
 =?us-ascii?Q?GvC8V+nfspw7WP4Udo/6KskhXfbGSGB8oI8hhvVcB5A+Q0rsCGfLc+7F6HcQ?=
 =?us-ascii?Q?9mCkoChZMJytvbZrb1xvhWq9ViLot6idDZoFNodMCSrHFgbMkucs2BaPFpK+?=
 =?us-ascii?Q?ehAx4i98zyTreXnPapN7L/1Icuz2UBMAfxX859VJHeF0wZEZ85Ckrtiratmg?=
 =?us-ascii?Q?MUAYlcPXugVY0tRndNIxyDYshpQ2MPwpxYgXskAAhWLFRkjukCf3uTQ8OqO+?=
 =?us-ascii?Q?JV1pjqHu8xFT3tTHhRw9m5Ny0S1O0jWiscdlzHa09H2WqSEla9hKK1bw7HMu?=
 =?us-ascii?Q?GUSetpTisStKyUdSvfQbg1ccc+txC09sNLy7gyr8JWdW1KoQ3r09yudY/rkr?=
 =?us-ascii?Q?LZtk7YFn4ioQJSHdQWrcgfenRddV/aqG5qKpvPeGrUNCBIhtZNq/XmQowES5?=
 =?us-ascii?Q?vpYOKjdDWCJryx7C8iD6sF1ObXkvQmXmj2hDKHKvkTJcfXS0iHhFc64lMXNX?=
 =?us-ascii?Q?EJ6tEseNWKeTmuWyytgqXKU1TacwxMijw0bzg4jfXPZfkgaF0rsNoegLsXPX?=
 =?us-ascii?Q?L8wf+Irm/J0rY6Q4tO7AzmTBVf1EZa4RJCWYBcHqiFjscZm/Aa2L3DmUpBnK?=
 =?us-ascii?Q?LgCTEkGtS0HdzFlomfLd0J1/dFI/OsMDn6m5m82wL8mUddU16iInK1MOKQ99?=
 =?us-ascii?Q?Ps8c4godZ7IECTJet+b/dLD/sjd4uuCDcDE36n4CFj0kXKa+/tNXsIhWMDoZ?=
 =?us-ascii?Q?sRNtnhvI0+iLs11/5rmL+EbEWMZcvvpDKSyqcZVlPcvnyp15Mrx06wUxNpO2?=
 =?us-ascii?Q?muw6rzxMFdnnRgYq65kEL7HpOzJRQHt2iGVB8UwBxDIy7y50t8f5cQxGblwg?=
 =?us-ascii?Q?DEVy2ZBka6xVl9dOunmzbL/sAyh6TxOy5iQZ9baQ0BNO9aO83sLi1//OjdX6?=
 =?us-ascii?Q?m6SwMw9PJwtGcuBCPdmeL9OLTDcEkp1Tz7NmnxaJ/F6mSL6PVT3XPKyqHqZO?=
 =?us-ascii?Q?QEaFkRmJpRjQ/ph1D8UeEU1qR8BTMD/TbSu9mrlAdin/ynNvRz7s0MUOu84n?=
 =?us-ascii?Q?M7pDaZ+Grt9XURptvlvgEyZngrQRVKL0vrJhL+rNkpGx9nyMifGDb1r8ywOE?=
 =?us-ascii?Q?qXA1/UJP2HJNrrLiHxvlf7drUNlqUvnwd/BYWK9mM5xXeU/+5kQ82OSgARAa?=
 =?us-ascii?Q?wPQ+SC6liSTjhc77ceGnkp9VwQw8yT2Hb8EiNERWdED7A8AvZOyM1Z7jXWbA?=
 =?us-ascii?Q?sDPPSulT1qKB2Eu5Llg7d3jm0JiSJz1OHjIaDyLxxDQGTQZ9QdA1v5ANnK3c?=
 =?us-ascii?Q?yqGSuYdzFqel+ALBlGBwCo3spHycsjT2A/Gq7sCWKMkq5zEXn69B1CrzjZph?=
 =?us-ascii?Q?haGV8PLUtW6YOCl7hBcU6XWw+n6RAmCx+paXASsSx0z94/jNt/GGUTvd6MjM?=
 =?us-ascii?Q?tyq+5+T3jNwzgEjJdrvqrTdwYVT3KZFWKArRJlMoLFsTyYrnOSxbdtSaN+kZ?=
 =?us-ascii?Q?iQ5H59cmvB7wl2tTZJs4Ti+X9I7qqWhV93C0S0Wwe9gDt4U88hPl99fng8KH?=
 =?us-ascii?Q?GztPK5739HJT9h4d5FlWUdI+oDePrBo2U8+RL5e11gJPgUF8ArK4huG8Swji?=
 =?us-ascii?Q?vJEGIMo2yCBi0o2g4AvJ18wWdCHzimC3caC4TavfxFGYWpaiMcSkgrGziWua?=
 =?us-ascii?Q?c+cLRS/TDIEoZXBR6bokxApfZYqDU4Bzge6FlQohz/RpbblwiA1hkgDvlLhA?=
 =?us-ascii?Q?0rzKqAj/IA=3D=3D?=
X-Exchange-RoutingPolicyChecked: nUVMr5tbWQYgalYOoj09yDUdXrdV5Sw3gjJqswl3IaeuSuwlRQi8NAbbsj9dvVFVNVjDm3DThvf7Ep+FGSZiDFoKHAOEevOEs9xBwmOqnl6jPArHtGcDvuOo2HmRh0rpfpJfCn/VXBJW3xCe93PcFCctKKPRqWpoRR3IEU+Y/Bhjz6jV+5XGzkC5ZnM32vRS/kCkvhAmuXlCmT6HqVsLv3QYtSH10OB9Q4D1zCGrniHkXLQ/cQ3E1LgJwUbm/76GbiYcVc/kQ2fN2XABM1bsT4tljj93IThTOMf3qjXO2YopW6eJoTZy2IgAVhT12GOvFWt+xehXRB9EbraaEENHPA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: zH7kpa7GkRNqvjxkALzvXMliXlqxYehi65aa1d3CG7cifkxfDQ8IgBq5i4pz8dFomOrwn+808iCQuQIyTXpYnjr9a7tXLPxmuRvSWYRRGbMTojbHp55k7/xOxq7B9v+SVElvT3yDybHKRVh7rerhs1CnEZl7OBl4dRQEMIu7R87RRkbZsqExYnen2zmm8uZHXALGxnF00rnP2ZVwQF/AI81XWsR3lGJjBfWxpLtAlmTRoBx2i6+PfgpPWhwstsGKPMrVqeCIVSxEbSO5NadyIdx33cXMOhmIbYjCEYkBTfriEd1Pm5mwWi6yByTFNIyZXm7KoK24vN59liZ3aHR546gP0u56qzlJkyTXki67Tw8eVoMB3RH/4p591wO6kxM0+sBAfFK2iw+RwxmBjoDSO8MQGduWYs92H/hevkS7xeY0IifKt6EvKCcFeeGgRVBlpfzkLwE1jzz95PflET0A12cOD5ATRJMz/PsWS3ca161NuOH58Q/A6zS6NbJVVVas884BVXNzUDkRSKTMyLhY2tvZSG38QfXAFq6d04Idr1uaau6NZFMBrUh/ITzR3igEdW78HfLpoyjvXkAnEYfgl2b4s8DYWAFnpPXefhE33fglY1flN4BL+LoHqJDkzKc3
X-OriginatorOrg: westermo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5546df64-e376-4394-d7e1-08df4ec51d52
X-MS-Exchange-CrossTenant-AuthSource: DB9P192MB3090.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:34:21.8832
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4b2e9b91-de77-4ca7-8130-c80faee67059
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OfeLph86QzEfmWWQCo55pTz3bKRLUwLuUPHZQF7EWQaVN79owqyH0npEOxZTL25jcpk3FJ4GndRAe4OdNSBnUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P192MB0603
X-MS-Exchange-CrossPremises-AuthSource: DB9P192MB3090.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossPremises-AuthAs: Internal
X-MS-Exchange-CrossPremises-AuthMechanism: 14
X-MS-Exchange-CrossPremises-Mapi-Admin-Submission: 
X-MS-Exchange-CrossPremises-MessageSource: StoreDriver
X-MS-Exchange-CrossPremises-BCC: 
X-MS-Exchange-CrossPremises-OriginalClientIPAddress: 104.151.95.196
X-MS-Exchange-CrossPremises-TransportTrafficType: Email
X-MS-Exchange-CrossPremises-Antispam-ScanContext: DIR:Originating;SFV:NSPM;SKIP:0;
X-MS-Exchange-CrossPremises-SCL: 1
X-MS-Exchange-CrossPremises-Processed-By-Journaling: Journal Agent
X-OrganizationHeadersPreserved: PR3P192MB0603.EURP192.PROD.OUTLOOK.COM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXz3ZDO7uOeEaW
 Ssb6CZCEhP+QtY9/LOQy6X6507E6fKHHIZrBzza9wxk41dXUuE6euScXPrQWesU1imPqP7EVCb5
 GkzxBiUPlLDNwag/PizZw1V4BfOLsQFyXpbffZjDqoKYAkfrSBglXIL/lKxl90vNa/48lCCjL2z
 1sMikDVMaODQOuumvCDIVBUm1/SO1z1WrrtFDlkFOptdHSjItqlMy5gQMTA1om9XXMRE8y5crIY
 FFLpFt8OBZUHDiWh1A/4EqUHXCqJVO+qp1oF3om3pK4PdIZwkJWEpuOchLbzK9VULIF4CQuuN/c
 zsFRBW2nWuScaXmuGWVWXUYBfNE9tHz6UGFcHSXkleYeJedFlZ8NqnwNxWo4hcRmFDuVoQ8bUDC
 ivKv9yRBviBaUb58YPxALa340On0uG+7ZoZOBzmDoskJa4eGuIlZC0Nw0H0MNabrEtXhg4+r5zB
 36LOdawMzhczeEOP98Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXwNGQkGz9GLov
 bg2PMFFROtJIvhJl/3H2xdQEX8Vq57uFOW2uFuEgheRO5GGcklOldEgLQnDjjXdvSlZ8C0/znsc
 0jSprxfXJJtVCpomr/gxiPy5xyxtfnA=
X-Proofpoint-ORIG-GUID: LWD6Heext_fnWCy7YlA5YkEPxq37DZN_
X-Proofpoint-GUID: LWD6Heext_fnWCy7YlA5YkEPxq37DZN_
X-Authority-Analysis: v=2.4 cv=eJqGH3p1 c=1 sm=1 tr=0 ts=6b0d4321 cx=c_pps
 a=sTjh9TOlGLJbX7Ttu8xsNw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=8gLI3H-aZtYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tr3XZvuDWTETL0Uaxejn:22 a=WQ4YJ39tjzx_Hbm9pN5v:22
 a=VwQbUJbxAAAA:8 a=JwwmkZ2jI4bZXJwQ_mgA:9 a=CjuIK1q_8ugA:10
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_013454_491431_2477F344 
X-CRM114-Status: GOOD (  10.32  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Jeff,

I see a sporadic firmware crash of a QCN9274 during boot. The firmware
reports "firmware ready", the host sends the QMI wlan mode request (mode 0)
and the firmware hits a watchdog bite about one second later. The request
then times out, ath12k ignores the RDDM event because
ATH12K_FLAG_QMI_FW_READY_COMPLETE is not yet set, and the card stays dead
until the next reboot.

Setup:
* Host: NXP QorIQ T1023 (e5500, powerpc64, big endian), 1 GB RAM, no IOMMU,
  1 MSI vector per device, PCIe Gen2 x1
* Kernel 6.12.112 with backports 6.18.55 (OpenWrt)
* QCN9274 hw2.0, board_id 0x1005, dual mac firmware
* FW WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1 (fw_version 0x160484db, build
  2025-12-09), image variant 9224.wlanfw.eval_v2_2macQ
* No CMA available, so the 28 MB HOST_DDR region is always allocated in
  2 MB chunks ("will try later with small size"), also in good boots.

Reproduction: reboot loop, check after each boot.
* Two QCN9274 cards: 2 failures in 33 boots, always the first card.
* Second PCIe controller disabled, one card only: 1 failure in 13 boots and
  1 failure in 28 boots.
* A colleague sees the same on another device, also always on the first
  card.

dmesg (debug_mask 0x60), one card only:

    ath12k_pci 0001:01:00.0: qmi firmware ready
    ath12k_pci 0001:01:00.0: mhi notify status reason MHI_CB_EE_RDDM
    ath12k_pci 0001:01:00.0: ignore reset dev flags 0x12
    ath12k_pci 0001:01:00.0: mhi notify status reason MHI_CB_EE_RDDM
    ath12k_pci 0001:01:00.0: do not queue again for consecutive RDDM event
    ath12k_pci 0001:01:00.0: qmi failed set mode request, mode: 0, err = -110
    ath12k_pci 0001:01:00.0: qmi failed to send wlan fw mode:-110
    ath12k_pci 0001:01:00.0: failed to send firmware start: -110
    ath12k_pci 0001:01:00.0: failed to start firmware: -110

With two cards the RDDM event came later, about 7 s after the timeout, but
the QMI part was identical.

To get the RDDM dump I enabled ATH12K_COREDUMP and called
ath12k_coredump_collect() in ath12k_core_reset() before the
ATH12K_FLAG_QMI_FW_READY_COMPLETE check returns. The crash summary at the
start of the RDDM segment says:

    QC Image Version: QC_IMAGE_VERSION_STRING=WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
    Image Variant : IMAGE_VARIANT_STRING=9224.wlanfw.eval_v2_2macQ
    Target crashed due to a WDOG BITE or WDOG/Q6 NMI. Error handler at
    target didn't run. WLAON_SOC_RESET_CAUSE_REG: 0x8

The full devcoredump (64 MB, 5.5 MB gzipped) is available, I can send it
off-list or upload it wherever you prefer. Is this a known issue of
WBE.1.6-01243, and is there a newer firmware with a fix? This may be
related to bugzilla.kernel.org bug 221431 (same firmware, same "-110" on
set mode, firmware crash before the timeout), although that one fails on
every boot.


Best regards
Alexander Wilhelm

