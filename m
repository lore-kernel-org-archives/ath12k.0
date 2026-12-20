Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99B4606A31A
	for <ath12k@archiver.kernel.org>; Mon, 21 Dec 2026 00:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ciK7kuBS;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M/4qaKYj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=T5hqr0YPoXmdcsaO6Fb5XjpVshAhN3sb/7W4kw9z+GU=; b=ciK7kuBSUQSy2e1TOOEf9OdO0G
	l7D9aC9aG9hCiUAxqtMVanlvbr3/g4IrMLvtiVBoEE6tRuky9pVJcHcdN+YYP+o9YYVGit1yO5n9K
	BJ5IjSBdZsN8q6ovvjiI3IVXQJx3RHN2uetn1VYyCrhdcMowl2ZqYLQs1QAHfpaZRrAU9K92JhCEt
	g5ng3cV+dB6BOeO4pAkQMgkh+A+W7d+3TuZ+QKe0BwbZKRIfhNT/TpMxDGWDb19zdzSDmVw2qZbd4
	8vAPkqMVxFvTWmq09O1DMQDhrLNojGvId3uXNc1xcZ2DYb2PClfFwGSnjwUUIaydiARrZdeIcLedS
	HvYA4FSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQpm-00000006ww6-3k6T;
	Mon, 21 Dec 2026 00:00:58 +0000
Received: from mgamail.intel.com ([192.198.163.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQpc-00000006wuj-0mAf
	for ath12k@lists.infradead.org;
	Mon, 21 Dec 2026 00:00:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797811248; x=1829347248;
  h=date:from:to:cc:subject:message-id;
  bh=br37W2F0BlQR+LPP5Xfar+TfiujOkZwdDOHvIFjtW6E=;
  b=M/4qaKYjdqS3CnP2pCfGIAwh5xJt1Bo9bYYo3RR7kdnA8/CTxMBu+sbq
   x8eWm/uQFKL/Y7R+DsBZkRl396Bt+CVFqZAojvoqIrZNEo37Qf1lnbbUC
   a3n7JwEgZJRPs8fG8mHRae9hYGu9fVq1Jl7TzwHfH1eQrzLiMV6ReXMqJ
   NbONORV8sns4EPTdf5ppUGMppZPm+M9Kbw2vzriS9bBJRK7JfwJOGITQ7
   JV/YvjPeErnmjssQyeYPm61LmV0fTeZT3kakr7bQZDI1L+tOhCCCxojKj
   9RDV2pg84+duZI9T/xNzvDEWF1Wii5DZALCaED4VWHtudlHiUf39s2S70
   w==;
X-CSE-ConnectionGUID: gJmTwK/VRyqcvDwsqABThg==
X-CSE-MsgGUID: Aci3PVRcT5akr2CVUg5vvg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="1650906"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="1650906"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 16:00:45 -0800
X-CSE-ConnectionGUID: O8XODNZzR6KWGndWNF+VaQ==
X-CSE-MsgGUID: 9bHCKWgvRbCH0xlktohTnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="19289579"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 20 Dec 2026 16:00:44 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfQpV-0000000015n-48hc;
	Mon, 21 Dec 2026 00:00:41 +0000
Date: Mon, 21 Dec 2026 07:59:56 +0800
From: kernel test robot <lkp@intel.com>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: ath12k@lists.infradead.org
Subject: [ath:main-pending] BUILD SUCCESS
 aa4e1d7d94686187eb296b0803aaec3962e23352
Message-ID: <20261221075956.0yG0xeDq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_160048_259870_B9D2C1CF 
X-CRM114-Status: UNSURE (   3.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git main-pending
branch HEAD: aa4e1d7d94686187eb296b0803aaec3962e23352  Merge branch 'pending' into main-pending

elapsed time: 2980m

configs tested: 185
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261219    gcc-15.3.0
alpha        randconfig-2001-20261219    gcc-13.5.0
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2111-20261219    gcc-10.5.0 cocci
alpha       randconfig-r2302-20261219    gcc-9.5.0  sparse
alpha       randconfig-r2305-20261219    gcc-8.5.0  sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261219    gcc-11.5.0
arc          randconfig-2001-20261219    gcc-8.5.0
arc          randconfig-2002-20261219    gcc-11.5.0
arc          randconfig-2003-20261219    gcc-9.5.0
arc          randconfig-2004-20261219    gcc-11.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261219    gcc-11.5.0
arc          randconfig-2007-20261219    gcc-9.5.0
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc         randconfig-r2306-20261219    gcc-8.5.0  sparse
arc            vdk_hs38_smp_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm               multi_v4t_defconfig    clang-24
arm               omap2plus_defconfig    gcc-16.2.0
arm          randconfig-2003-20261219    gcc-11.5.0
arm          randconfig-2004-20261219    gcc-13.5.0
arm          randconfig-2005-20261219    clang-24
arm          randconfig-2006-20261219    gcc-8.5.0
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm                   sama7_defconfig    clang-20
arm64                    alldefconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2110-20261219    clang-18   cocci
arm64       randconfig-r2301-20261219    gcc-16.2.0 sparse
arm64       randconfig-r2308-20261219    clang-24   sparse
arm64       randconfig-r2311-20261219    clang-24   sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-11.5.0
csky         randconfig-2001-20261219    gcc-16.2.0
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2108-20261219    gcc-14.4.0 cocci
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261219    clang-24
hexagon      randconfig-2001-20261219    clang-24
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2106-20261219    clang-17   cocci
hexagon     randconfig-r2109-20261219    clang-19   cocci
hexagon     randconfig-r2110-20261219    clang-17   cocci
i386                        defconfig    clang-23
i386         randconfig-2000-20261219    gcc-14
i386         randconfig-2001-20261219    clang-23
i386         randconfig-2002-20261219    gcc-14
i386         randconfig-2003-20261219    clang-23
i386         randconfig-2004-20261219    clang-23
i386         randconfig-2005-20261219    gcc-14
i386         randconfig-2006-20261219    clang-23
i386         randconfig-2007-20261219    gcc-14
i386         randconfig-2008-20261219    clang-23
i386         randconfig-2009-20261219    clang-23
i386         randconfig-2010-20261219    clang-23
i386         randconfig-2011-20261219    gcc-14
i386         randconfig-2012-20261219    clang-23
i386         randconfig-2100-20261219    gcc-14     cocci
i386         randconfig-2101-20261219    gcc-14     cocci
i386         randconfig-2102-20261219    gcc-12     cocci
i386         randconfig-2103-20261219    gcc-14     cocci
i386         randconfig-2104-20261219    clang-23   cocci
i386         randconfig-2105-20261219    gcc-14     cocci
i386         randconfig-2300-20261219    clang-23   sparse
i386         randconfig-2301-20261219    clang-23   sparse
i386         randconfig-2302-20261219    gcc-14     sparse
i386        randconfig-r2301-20261219    clang-23   sparse
loongarch    randconfig-2000-20261219    gcc-16.2.0
loongarch    randconfig-2001-20261219    clang-24
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2107-20261219    clang-19   cocci
loongarch   randconfig-r2302-20261219    gcc-16.2.0 sparse
loongarch   randconfig-r2303-20261219    clang-18   sparse
m68k         randconfig-2000-20261219    gcc-14.4.0
m68k         randconfig-2001-20261219    gcc-8.5.0
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
microblaze   randconfig-2000-20261219    gcc-11.5.0
microblaze   randconfig-2001-20261219    gcc-13.5.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2300-20261219    gcc-9.5.0  sparse
mips                  ath79_defconfig    gcc-16.2.0
mips         randconfig-2000-20261219    gcc-13.5.0
mips         randconfig-2001-20261219    clang-24
mips         randconfig-2002-20261219    gcc-9.5.0
mips         randconfig-2200-20261219    gcc-8.5.0  smatch
mips        randconfig-r2111-20261219    gcc-9.5.0  cocci
nios2        randconfig-2000-20261219    gcc-8.5.0
nios2        randconfig-2001-20261219    gcc-8.5.0
nios2       randconfig-r2308-20261219    gcc-11.5.0 sparse
nios2       randconfig-r2310-20261219    gcc-8.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261219    gcc-16.2.0
openrisc     randconfig-2001-20261219    gcc-16.2.0
openrisc     randconfig-2002-20261219    gcc-11.5.0
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc    randconfig-r2307-20261219    gcc-12.5.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261219    gcc-9.5.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261219    gcc-9.5.0
parisc       randconfig-2003-20261219    gcc-15.3.0
parisc      randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc         canyonlands_defconfig    clang-24
powerpc           lite5200b_defconfig    clang-17
powerpc              ppc64e_defconfig    gcc-16.2.0
powerpc              ppc6xx_defconfig    gcc-16.2.0
powerpc      randconfig-2003-20261219    clang-17
powerpc      randconfig-2004-20261219    gcc-14.4.0
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc     randconfig-r2309-20261219    gcc-12.5.0 sparse
powerpc             tqm8540_defconfig    gcc-16.2.0
powerpc64    randconfig-2003-20261219    gcc-14.4.0
powerpc64    randconfig-2004-20261219    clang-23
powerpc64    randconfig-2200-20261219    clang-21   smatch
powerpc64   randconfig-r2107-20261219    clang-24   cocci
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261219    clang-24
riscv        randconfig-2001-20261219    clang-24
riscv        randconfig-2002-20261219    gcc-14.4.0
riscv        randconfig-2003-20261219    clang-17
riscv        randconfig-2004-20261219    clang-24
riscv        randconfig-2005-20261219    gcc-16.2.0
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv       randconfig-r2109-20261219    clang-24   cocci
s390                        defconfig    clang-23
s390         randconfig-2000-20261219    gcc-14.4.0
s390         randconfig-2001-20261219    clang-19
s390         randconfig-2002-20261219    gcc-14.4.0
s390         randconfig-2003-20261219    clang-24
s390         randconfig-2004-20261219    clang-17
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2303-20261219    gcc-8.5.0  sparse
s390        randconfig-r2306-20261219    gcc-16.2.0 sparse
s390        randconfig-r2311-20261219    gcc-9.5.0  sparse
sh                       alldefconfig    gcc-16.2.0
sh           randconfig-2000-20261219    gcc-11.5.0
sh           randconfig-2001-20261219    gcc-9.5.0
sh           randconfig-2002-20261219    gcc-16.2.0
sh           randconfig-2003-20261219    gcc-16.2.0
sh           randconfig-2004-20261219    gcc-15.3.0
sh           randconfig-2005-20261219    gcc-16.2.0
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2108-20261219    gcc-11.5.0 cocci
sh          randconfig-r2304-20261219    gcc-9.5.0  sparse
sh          randconfig-r2310-20261219    gcc-16.2.0 sparse
sh                      ul2_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261219    gcc-15.3.0
sparc        randconfig-2001-20261219    gcc-8.5.0
sparc        randconfig-2200-20261219    gcc-16.2.0 smatch
sparc       randconfig-r2106-20261219    gcc-8.5.0  cocci
sparc64      randconfig-2000-20261219    clang-24
sparc64      randconfig-2001-20261219    clang-23
sparc64      randconfig-2200-20261219    clang-24   smatch
um           randconfig-2000-20261219    clang-24
um           randconfig-2001-20261219    gcc-14
um           randconfig-2200-20261219    gcc-14     smatch
um          randconfig-r2305-20261219    clang-24   sparse
um          randconfig-r2309-20261219    gcc-13     sparse
x86_64       randconfig-2000-20261219    gcc-14
x86_64       randconfig-2001-20261219    gcc-14
x86_64       randconfig-2002-20261219    clang-23
x86_64       randconfig-2003-20261219    clang-23
x86_64       randconfig-2004-20261219    clang-23
x86_64       randconfig-2005-20261219    gcc-14
x86_64       randconfig-2006-20261219    clang-23
x86_64       randconfig-2007-20261219    gcc-14
x86_64       randconfig-2008-20261219    clang-23
x86_64       randconfig-2009-20261219    clang-23
x86_64       randconfig-2010-20261219    gcc-14
x86_64       randconfig-2011-20261219    gcc-14
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2300-20261219    gcc-14     sparse
x86_64       randconfig-2301-20261219    gcc-12     sparse
x86_64       randconfig-2302-20261219    gcc-14     sparse
x86_64      randconfig-r2304-20261219    clang-23   sparse
xtensa       randconfig-2000-20261219    gcc-9.5.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2300-20261219    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

