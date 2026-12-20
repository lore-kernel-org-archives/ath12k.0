Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF4C606A334
	for <ath12k@archiver.kernel.org>; Sun, 20 Dec 2026 03:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d8bTz46y;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IJzbnf5N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dksqSXFEX11waGZ3Hryo6fuqLYKYgPgaacizSCIQsy4=; b=d8bTz46yxMMmaJTVheGjPmZGZs
	u4q+FCuvbkukWz5JdB37qprP9xtzNOB+3Xyh1FV7PjK4w/kgSgjKNpuIU8+yr/ubCOiLYdrdyvIWl
	f3xKHUD60V7BAviEVayn+/2fZ7fP7o+hFThe5oIwWm/IoalVJQV7IiWrTv0HAQikoUkEe5JQhS3L+
	nhXSv1xCeHyHqF43zXTcieyLM77tC1XodK9xKBCS3JHFhwkpXxDGrue6drZLS+Mw707Z0JZn4fk+g
	60dm41BXY0brrq0ioc+uJc1Vw2K+vU9y4j0Gd/oG8kjftiIF6qIoaJARZxfdtGlgjca8XJc5rWDkX
	SH6W8ySw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7Sb-00000005eYW-1fkd;
	Sun, 20 Dec 2026 03:19:45 +0000
Received: from mgamail.intel.com ([198.175.65.21])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7SY-00000005eYB-0Gn7
	for ath12k@lists.infradead.org;
	Sun, 20 Dec 2026 03:19:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797736782; x=1829272782;
  h=date:from:to:cc:subject:message-id;
  bh=dksqSXFEX11waGZ3Hryo6fuqLYKYgPgaacizSCIQsy4=;
  b=IJzbnf5NGbd47X156ZAbA09Adl4x+PxOA3KNtUDC818RoKb6uiK2q7z3
   0PK/88/MlYLfKCPbwCvpsIX6nnobomLRY7t/1ONptZMKy1p5u9E3LqBiM
   S+SyTgEVtN9sXPQis5Woog10vL6TPhU3NGyQkin4TckqUN4BrC7IeKoXp
   9Sf8RLKuVsUKEqDbYoljFGPCTiIYbgpkvTtx+vxyk4ZsmqYudq9VjGWrB
   83fUmx/rS3EvXImLtzJ8GFe8pJ2Wcx9m2I8tLKR3DoaHDzQ7uUPWPFvrK
   oIRQSZV0ZzEUx1ft4GhjqqZk0VFlP85VhXxohOE1oW64Itrid6yodalV5
   Q==;
X-CSE-ConnectionGUID: PJcYmEFTQmmc2P0AMQFSIg==
X-CSE-MsgGUID: quej9qgZRCys6xoX3AK/zg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6987589"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6987589"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 19:19:35 -0800
X-CSE-ConnectionGUID: R+mCzAwmTW+ABBSdz2vBfg==
X-CSE-MsgGUID: yo+zAhvVTVyBQZD3223RGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18293408"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 19 Dec 2026 19:19:34 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf7SN-00000000ULv-2Hov;
	Sun, 20 Dec 2026 03:19:31 +0000
Date: Sun, 20 Dec 2026 11:19:27 +0800
From: kernel test robot <lkp@intel.com>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: ath12k@lists.infradead.org
Subject: [ath:pending] BUILD SUCCESS
 8a7ca42e0879e0952bf059a917cad4f5360ad3f1
Message-ID: <20261220111927.CG4SMjjs-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_191942_191761_F5D465B3 
X-CRM114-Status: UNSURE (   3.35  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.7 (-----)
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git pending
branch HEAD: 8a7ca42e0879e0952bf059a917cad4f5360ad3f1  wifi: ath12k: Avoid unnecessary reference of hw object from ath12k radio object

elapsed time: 1739m

configs tested: 343
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261219    gcc-13.5.0
alpha        randconfig-2001-20261219    gcc-13.5.0
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2103-20261219    clang-24   cocci
alpha       randconfig-r2108-20261219    gcc-13.5.0 cocci
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                  axs103_defconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc          randconfig-2000-20261219    gcc-13.5.0
arc          randconfig-2001-20261219    gcc-13.5.0
arc          randconfig-2002-20261219    gcc-13.5.0
arc          randconfig-2003-20261219    gcc-13.5.0
arc          randconfig-2004-20261219    gcc-13.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261219    gcc-8.5.0
arc          randconfig-2007-20261219    gcc-8.5.0
arc          randconfig-2200-20261219    gcc-13.5.0 smatch
arc         randconfig-r2103-20261219    clang-17   cocci
arc         randconfig-r2303-20261219    gcc-8.5.0  sparse
arc         randconfig-r2306-20261219    gcc-14     sparse
arc         randconfig-r2309-20261219    gcc-8.5.0  sparse
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm                multi_v7_defconfig    gcc-16.2.0
arm          randconfig-2000-20261219    gcc-16.2.0
arm          randconfig-2001-20261219    gcc-16.2.0
arm          randconfig-2002-20261219    gcc-16.2.0
arm          randconfig-2003-20261219    gcc-8.5.0
arm          randconfig-2004-20261219    gcc-8.5.0
arm          randconfig-2005-20261219    gcc-8.5.0
arm          randconfig-2006-20261219    gcc-8.5.0
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm         randconfig-r2106-20261219    gcc-13.5.0 cocci
arm         randconfig-r2304-20261219    gcc-10.5.0 sparse
arm                   u8500_defconfig    gcc-16.2.0
arm                vexpress_defconfig    gcc-16.2.0
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261219    gcc-16.2.0
arm64        randconfig-2001-20261219    gcc-16.2.0
arm64        randconfig-2002-20261219    gcc-16.2.0
arm64        randconfig-2003-20261219    gcc-9.5.0
arm64        randconfig-2004-20261219    gcc-9.5.0
arm64        randconfig-2005-20261219    gcc-9.5.0
arm64        randconfig-2006-20261219    gcc-9.5.0
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2102-20261219    clang-24   cocci
arm64       randconfig-r2109-20261219    gcc-13.5.0 cocci
arm64       randconfig-r2111-20261219    gcc-13.5.0 cocci
arm64       randconfig-r2301-20261219    gcc-8.5.0  sparse
arm64       randconfig-r2306-20261219    clang-24   sparse
arm64       randconfig-r2307-20261219    clang-24   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261219    gcc-15.3.0
csky         randconfig-2001-20261219    gcc-15.3.0
csky         randconfig-2002-20261219    gcc-9.5.0
csky         randconfig-2003-20261219    gcc-9.5.0
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2105-20261219    clang-24   cocci
csky        randconfig-r2305-20261219    gcc-8.5.0  sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261219    gcc-15.3.0
hexagon      randconfig-2001-20261219    gcc-15.3.0
hexagon      randconfig-2002-20261219    gcc-8.5.0
hexagon      randconfig-2003-20261219    gcc-8.5.0
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2101-20261219    clang-24   cocci
hexagon     randconfig-r2300-20261219    gcc-8.5.0  sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-1000-20261219    gcc-12
i386         randconfig-1001-20261219    gcc-12
i386         randconfig-1002-20261219    gcc-12
i386         randconfig-1003-20261219    gcc-12
i386         randconfig-2000-20261219    gcc-14
i386         randconfig-2001-20261219    gcc-14
i386         randconfig-2002-20261219    gcc-14
i386         randconfig-2003-20261219    gcc-14
i386         randconfig-2004-20261219    gcc-14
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
i386         randconfig-2102-20261219    gcc-14     cocci
i386         randconfig-2103-20261219    gcc-14     cocci
i386         randconfig-2104-20261219    gcc-14     cocci
i386         randconfig-2105-20261219    gcc-14     cocci
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2300-20261219    gcc-14     sparse
i386         randconfig-2301-20261219    gcc-14     sparse
i386         randconfig-2302-20261219    gcc-14     sparse
i386        randconfig-r2104-20261219    clang-17   cocci
i386        randconfig-r2105-20261219    clang-17   cocci
i386        randconfig-r2110-20261219    gcc-14.4.0 cocci
i386        randconfig-r2306-20261219    gcc-8.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2002-20261219    gcc-8.5.0
loongarch    randconfig-2003-20261219    gcc-8.5.0
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2106-20261219    gcc-14.4.0 cocci
loongarch   randconfig-r2109-20261219    gcc-14.4.0 cocci
loongarch   randconfig-r2303-20261219    gcc-13.5.0 sparse
loongarch   randconfig-r2311-20261219    gcc-8.5.0  sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                  hp300_defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261219    gcc-13.5.0
m68k         randconfig-2001-20261219    gcc-13.5.0
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k        randconfig-r2100-20261219    clang-17   cocci
m68k        randconfig-r2100-20261219    clang-24   cocci
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261219    gcc-13.5.0
microblaze   randconfig-2001-20261219    gcc-13.5.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2106-20261219    gcc-14.4.0 cocci
microblaze  randconfig-r2109-20261219    gcc-14.4.0 cocci
microblaze  randconfig-r2308-20261219    gcc-8.5.0  sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                   ci20_defconfig    gcc-16.2.0
mips                   ip22_defconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips            maltaup_xpa_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261219    gcc-11.5.0
mips         randconfig-2001-20261219    gcc-11.5.0
mips         randconfig-2002-20261219    gcc-11.5.0
mips         randconfig-2200-20261219    gcc-8.5.0  smatch
mips        randconfig-r2102-20261219    clang-24   cocci
mips        randconfig-r2104-20261219    clang-24   cocci
mips        randconfig-r2111-20261219    gcc-14.4.0 cocci
mips        randconfig-r2303-20261219    gcc-10.5.0 sparse
mips        randconfig-r2304-20261219    gcc-13.5.0 sparse
mips        randconfig-r2311-20261219    gcc-14     sparse
nios2                    allmodconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2002-20261219    gcc-8.5.0
nios2        randconfig-2003-20261219    gcc-8.5.0
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2       randconfig-r2107-20261219    gcc-13.5.0 cocci
nios2       randconfig-r2301-20261219    gcc-13.5.0 sparse
nios2       randconfig-r2307-20261219    gcc-14     sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261219    gcc-11.5.0
openrisc     randconfig-2001-20261219    gcc-11.5.0
openrisc     randconfig-2002-20261219    gcc-11.5.0
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
parisc                   allmodconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261219    gcc-9.5.0
parisc       randconfig-2003-20261219    gcc-15.3.0
parisc       randconfig-2200-20261219    gcc-15.3.0 smatch
parisc64                    defconfig    gcc-16.2.0
powerpc            adder875_defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc            ge_imp3a_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261219    clang-24
powerpc      randconfig-2001-20261219    clang-24
powerpc      randconfig-2002-20261219    clang-24
powerpc      randconfig-2003-20261219    clang-17
powerpc      randconfig-2004-20261219    gcc-14.4.0
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc     randconfig-r2111-20261219    gcc-14.4.0 cocci
powerpc     randconfig-r2305-20261219    gcc-10.5.0 sparse
powerpc     randconfig-r2307-20261219    gcc-8.5.0  sparse
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261219    clang-24
powerpc64    randconfig-2001-20261219    clang-24
powerpc64    randconfig-2002-20261219    clang-24
powerpc64    randconfig-2003-20261219    gcc-14.4.0
powerpc64    randconfig-2004-20261219    clang-23
powerpc64    randconfig-2200-20261219    clang-21   smatch
powerpc64   randconfig-r2100-20261219    clang-24   cocci
powerpc64   randconfig-r2110-20261219    gcc-14.4.0 cocci
powerpc64   randconfig-r2301-20261219    gcc-10.5.0 sparse
powerpc64   randconfig-r2304-20261219    gcc-8.5.0  sparse
riscv                    allmodconfig    clang-24
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261219    gcc-16.2.0
riscv        randconfig-2001-20261219    gcc-16.2.0
riscv        randconfig-2002-20261219    gcc-16.2.0
riscv        randconfig-2003-20261219    gcc-16.2.0
riscv        randconfig-2004-20261219    gcc-16.2.0
riscv        randconfig-2005-20261219    gcc-16.2.0
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
riscv       randconfig-r2102-20261219    clang-17   cocci
riscv       randconfig-r2107-20261219    gcc-14.4.0 cocci
s390                     allmodconfig    clang-24
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261219    gcc-14.4.0
s390         randconfig-2001-20261219    clang-19
s390         randconfig-2002-20261219    gcc-14.4.0
s390         randconfig-2003-20261219    clang-24
s390         randconfig-2004-20261219    clang-17
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2101-20261219    clang-17   cocci
s390        randconfig-r2108-20261219    gcc-14.4.0 cocci
s390        randconfig-r2110-20261219    gcc-13.5.0 cocci
s390        randconfig-r2309-20261219    clang-24   sparse
s390        randconfig-r2309-20261219    gcc-14     sparse
s390        randconfig-r2310-20261219    clang-24   sparse
s390        randconfig-r2310-20261219    gcc-14     sparse
sh                       allmodconfig    gcc-14
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh                  r7780mp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261219    gcc-16.2.0
sh           randconfig-2001-20261219    gcc-16.2.0
sh           randconfig-2002-20261219    gcc-16.2.0
sh           randconfig-2003-20261219    gcc-16.2.0
sh           randconfig-2004-20261219    gcc-16.2.0
sh           randconfig-2005-20261219    gcc-16.2.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2101-20261219    clang-24   cocci
sh          randconfig-r2103-20261219    clang-24   cocci
sh          randconfig-r2302-20261219    gcc-10.5.0 sparse
sh          randconfig-r2302-20261219    gcc-13.5.0 sparse
sh                  rsk7269_defconfig    gcc-16.2.0
sh                  sdk7780_defconfig    gcc-16.2.0
sparc                    alldefconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261219    gcc-14
sparc        randconfig-2001-20261219    gcc-14
sparc        randconfig-2002-20261219    gcc-15.3.0
sparc        randconfig-2003-20261219    gcc-15.3.0
sparc        randconfig-2200-20261219    gcc-16.2.0 smatch
sparc       randconfig-r2300-20261219    gcc-13.5.0 sparse
sparc       randconfig-r2310-20261219    gcc-8.5.0  sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261219    gcc-14
sparc64      randconfig-2001-20261219    gcc-14
sparc64      randconfig-2002-20261219    gcc-15.3.0
sparc64      randconfig-2003-20261219    gcc-15.3.0
sparc64      randconfig-2200-20261219    clang-24   smatch
sparc64     randconfig-r2302-20261219    gcc-8.5.0  sparse
um                       allmodconfig    clang-24
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261219    gcc-14
um           randconfig-2001-20261219    gcc-14
um           randconfig-2002-20261219    gcc-15.3.0
um           randconfig-2003-20261219    gcc-15.3.0
um           randconfig-2200-20261219    gcc-14     smatch
um          randconfig-r2104-20261219    clang-24   cocci
um          randconfig-r2105-20261219    clang-24   cocci
um          randconfig-r2308-20261219    gcc-14     sparse
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    gcc-14
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261219    gcc-14
x86_64       randconfig-2001-20261219    gcc-14
x86_64       randconfig-2002-20261219    gcc-14
x86_64       randconfig-2003-20261219    gcc-14
x86_64       randconfig-2004-20261219    gcc-14
x86_64       randconfig-2005-20261219    gcc-14
x86_64       randconfig-2006-20261219    gcc-14
x86_64       randconfig-2007-20261219    gcc-14
x86_64       randconfig-2008-20261219    gcc-14
x86_64       randconfig-2009-20261219    gcc-14
x86_64       randconfig-2010-20261219    gcc-14
x86_64       randconfig-2011-20261219    gcc-14
x86_64       randconfig-2100-20261219    gcc-14     cocci
x86_64       randconfig-2101-20261219    gcc-14     cocci
x86_64       randconfig-2102-20261219    gcc-14     cocci
x86_64       randconfig-2103-20261219    gcc-14     cocci
x86_64       randconfig-2104-20261219    gcc-14     cocci
x86_64       randconfig-2105-20261219    gcc-14     cocci
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2300-20261219    gcc-14     sparse
x86_64       randconfig-2301-20261219    gcc-14     sparse
x86_64       randconfig-2302-20261219    gcc-14     sparse
x86_64      randconfig-r2305-20261219    gcc-13.5.0 sparse
x86_64      randconfig-r2308-20261219    clang-24   sparse
x86_64      randconfig-r2311-20261219    clang-24   sparse
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                   allyesconfig    gcc-16.2.0
xtensa          nommu_kc705_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2002-20261219    gcc-15.3.0
xtensa       randconfig-2003-20261219    gcc-15.3.0
xtensa       randconfig-2200-20261219    gcc-8.5.0  smatch
xtensa      randconfig-r2300-20261219    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

