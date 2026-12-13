Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58980606A338
	for <ath12k@archiver.kernel.org>; Sun, 13 Dec 2026 05:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJ2x4G4M;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S6ItGy4g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HBz10MqQTEoSMUBM1o0bUpsQS3F0RlqomrnmwoDdPes=; b=lJ2x4G4MT/ry0o+Ds61RVm91w+
	GwPzhfx1SLBOPAyEAKSiG62ZqkVHHqCCcIwqWVsmwSKbrNYiBVuGdGuxcDfF71CxdPphvCsckPbPy
	kHBAYeGp3UcJHBgbT/1hPrETVGRdZHutDcm0aCgB2odjWIE8JeZW1HCx9WwJGimrrgwZTuLdIBxNv
	uEfHqdi3WkSkzglPwrl8GItOLGAw4fJ/n5Z0TFNLzprxuOn5FqOiGBtYVUAVvo/gMYLe8EbGTwcwQ
	V+1fOhU3Jbj+2KVp6r5OXXLYfl2LrJ2GQu76D4ihGoZo83FBgIBTMF4bqkT//T5ALWJAQQEPkrp7+
	HEg+8QsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcbna-00000003yOO-0pVI;
	Sun, 13 Dec 2026 05:07:02 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcbnX-00000003yO4-47V8
	for ath12k@lists.infradead.org;
	Sun, 13 Dec 2026 05:07:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797138420; x=1828674420;
  h=date:from:to:cc:subject:message-id;
  bh=HBz10MqQTEoSMUBM1o0bUpsQS3F0RlqomrnmwoDdPes=;
  b=S6ItGy4gijpq8synrndZ7bk3BCrr7CzLhxlvlP77SgdtIjOS7uCbM84q
   Dw7lVv9ikZztpblNcdGallE+GtPLniTHU34LXx7VyIsqZgKr9ke5ptXbb
   VfE4pPDClk4LtR3m2HY1Z0UTQygkIuWANIrHIy7tQdvZvjV5TMI/IOSQC
   zuAOZwvak//4t+710kIBNQWrt1nHoZZSOVFxYCoILimDctHXvJxlmnfKm
   Cmby9FklYC9NN6Fw1RS/B4H3KrL3RwShx4iHcbV9FPobyDsl8F1//hujR
   8fbJ1I+GkElKJB5mhCz2athiPq7yn0ETe+xEE5R75NHGhgVUil6eSMAx8
   A==;
X-CSE-ConnectionGUID: PdZvXjPlRhmSHdu7KRDSvQ==
X-CSE-MsgGUID: mKbO2EO6QNKm2m6sj4iGIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6159854"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6159854"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 21:06:59 -0800
X-CSE-ConnectionGUID: oMTxdAIQQT+912CuZPgyNw==
X-CSE-MsgGUID: xjIBgZEzQFC8Ji7eVCx7YA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16096234"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 12 Dec 2026 21:06:57 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcbnT-00000000EB7-22Yq;
	Sun, 13 Dec 2026 05:06:55 +0000
Date: Sun, 13 Dec 2026 13:06:54 +0800
From: kernel test robot <lkp@intel.com>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: ath12k@lists.infradead.org
Subject: [ath:ath-next] BUILD SUCCESS
 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
Message-ID: <20261213130654.37Aa63oy-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_210700_070968_1EA290F9 
X-CRM114-Status: UNSURE (   3.26  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git ath-next
branch HEAD: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325  wifi: ath11k: read a station's TX rate and durations under base_lock

elapsed time: 2922m

configs tested: 259
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-14.4.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
arc          randconfig-2000-20261211    gcc-11.5.0
arc          randconfig-2001-20261211    gcc-13.5.0
arc          randconfig-2002-20261211    gcc-8.5.0
arc          randconfig-2003-20261211    gcc-8.5.0
arc          randconfig-2004-20261211    gcc-8.5.0
arc          randconfig-2005-20261211    gcc-8.5.0
arc          randconfig-2006-20261212    gcc-16.2.0
arc          randconfig-2007-20261212    gcc-14.4.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arm                  ixp4xx_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    clang-24
arm                neponset_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm          randconfig-2003-20261212    gcc-16.2.0
arm          randconfig-2004-20261212    gcc-10.5.0
arm          randconfig-2005-20261212    clang-23
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2200-20261212    clang-24   smatch
arm         randconfig-r2103-20261211    clang-24   cocci
arm                shmobile_defconfig    gcc-16.2.0
arm64        randconfig-2003-20261211    gcc-8.5.0
arm64        randconfig-2003-20261212    gcc-9.5.0
arm64        randconfig-2004-20261211    clang-19
arm64        randconfig-2004-20261211    clang-24
arm64        randconfig-2004-20261212    gcc-15.3.0
arm64        randconfig-2005-20261211    clang-24
arm64        randconfig-2005-20261212    gcc-13.5.0
arm64        randconfig-2006-20261211    gcc-12.5.0
arm64        randconfig-2006-20261212    gcc-11.5.0
arm64       randconfig-r2100-20261211    gcc-8.5.0  cocci
csky         randconfig-2000-20261211    gcc-11.5.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2001-20261211    gcc-9.5.0
csky         randconfig-2001-20261212    gcc-10.5.0
csky         randconfig-2002-20261211    gcc-11.5.0
csky         randconfig-2002-20261212    gcc-16.2.0
csky         randconfig-2003-20261211    gcc-9.5.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky        randconfig-r2103-20261212    gcc-11.5.0 cocci
csky        randconfig-r2105-20261212    gcc-16.2.0 cocci
hexagon      randconfig-2000-20261211    clang-19
hexagon      randconfig-2000-20261212    clang-24
hexagon      randconfig-2001-20261211    clang-24
hexagon      randconfig-2001-20261212    clang-24
hexagon      randconfig-2002-20261211    clang-24
hexagon      randconfig-2003-20261211    clang-21
hexagon     randconfig-r2101-20261211    clang-24   cocci
i386         randconfig-2100-20261211    gcc-14     cocci
i386         randconfig-2100-20261212    gcc-14     cocci
i386         randconfig-2101-20261211    clang-22   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2102-20261211    clang-22   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2103-20261211    clang-22   cocci
i386         randconfig-2103-20261212    gcc-14     cocci
i386         randconfig-2104-20261211    gcc-14     cocci
i386         randconfig-2104-20261212    gcc-14     cocci
i386         randconfig-2105-20261211    clang-22   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2300-20261212    gcc-14     sparse
i386         randconfig-2301-20261212    clang-23   sparse
i386         randconfig-2302-20261212    clang-23   sparse
i386        randconfig-r2102-20261211    clang-22   cocci
i386        randconfig-r2102-20261212    gcc-14     cocci
i386        randconfig-r2308-20261212    clang-23   sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261211    clang-24
loongarch    randconfig-2000-20261212    gcc-16.2.0
loongarch    randconfig-2001-20261211    gcc-16.2.0
loongarch    randconfig-2001-20261212    gcc-13.5.0
loongarch    randconfig-2002-20261211    gcc-16.2.0
loongarch    randconfig-2003-20261211    gcc-16.2.0
loongarch    randconfig-2200-20261212    clang-24   smatch
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-13.5.0
m68k         randconfig-2001-20261212    gcc-11.5.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261212    gcc-12.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2107-20261212    gcc-10.5.0 cocci
mips        econet_en751221_defconfig    gcc-16.2.0
mips              loongson1_defconfig    gcc-16.2.0
mips         randconfig-2000-20261211    gcc-13.5.0
mips         randconfig-2000-20261212    clang-17
mips         randconfig-2001-20261211    gcc-15.3.0
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261211    gcc-13.5.0
mips         randconfig-2002-20261212    gcc-14.4.0
mips         randconfig-2200-20261212    clang-19   smatch
mips        randconfig-r2104-20261212    clang-24   cocci
mips        randconfig-r2311-20261212    clang-24   sparse
mips                  rb532_defconfig    clang-24
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261211    gcc-11.5.0
nios2        randconfig-2000-20261212    gcc-11.5.0
nios2        randconfig-2001-20261211    gcc-8.5.0
nios2        randconfig-2001-20261212    gcc-11.5.0
nios2        randconfig-2002-20261211    gcc-8.5.0
nios2        randconfig-2003-20261211    gcc-9.5.0
nios2       randconfig-r2101-20261212    gcc-11.5.0 cocci
nios2       randconfig-r2105-20261211    gcc-11.5.0 cocci
nios2       randconfig-r2111-20261212    gcc-8.5.0  cocci
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261211    gcc-15.3.0
openrisc     randconfig-2000-20261212    gcc-16.2.0
openrisc     randconfig-2001-20261211    gcc-16.2.0
openrisc     randconfig-2001-20261212    gcc-10.5.0
openrisc     randconfig-2002-20261211    gcc-15.3.0
openrisc     randconfig-2002-20261212    gcc-16.2.0
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2104-20261211    gcc-16.2.0 cocci
openrisc    randconfig-r2310-20261212    gcc-14.4.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261211    gcc-9.5.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261211    gcc-8.5.0
parisc       randconfig-2001-20261212    gcc-8.5.0
parisc       randconfig-2002-20261211    gcc-13.5.0
parisc       randconfig-2002-20261212    gcc-10.5.0
parisc       randconfig-2003-20261211    gcc-11.5.0
parisc       randconfig-2003-20261212    gcc-16.2.0
parisc64                    defconfig    gcc-16.2.0
powerpc             akebono_defconfig    clang-24
powerpc              arches_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    clang-17
powerpc             mpc512x_defconfig    clang-24
powerpc       mpc834x_itxgp_defconfig    clang-24
powerpc             mpc83xx_defconfig    clang-24
powerpc             ppa8548_defconfig    gcc-16.2.0
powerpc              ppc44x_defconfig    clang-17
powerpc      randconfig-2000-20261212    clang-20
powerpc      randconfig-2001-20261212    clang-24
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261211    clang-17
powerpc      randconfig-2003-20261212    gcc-8.5.0
powerpc      randconfig-2004-20261211    gcc-8.5.0
powerpc      randconfig-2004-20261212    gcc-8.5.0
powerpc      randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc     randconfig-r2307-20261212    gcc-11.5.0 sparse
powerpc64    randconfig-2000-20261212    gcc-11.5.0
powerpc64    randconfig-2001-20261212    gcc-10.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261211    gcc-10.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2004-20261211    gcc-8.5.0
powerpc64    randconfig-2004-20261212    gcc-11.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
riscv                    alldefconfig    gcc-16.2.0
riscv                       defconfig    clang-24
riscv        randconfig-2000-20261211    gcc-8.5.0
riscv        randconfig-2000-20261212    gcc-8.5.0
riscv        randconfig-2001-20261211    clang-24
riscv        randconfig-2001-20261212    clang-18
riscv        randconfig-2002-20261211    clang-24
riscv        randconfig-2002-20261212    clang-17
riscv        randconfig-2003-20261211    clang-24
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2004-20261211    gcc-8.5.0
riscv        randconfig-2004-20261212    clang-24
riscv        randconfig-2005-20261211    clang-24
riscv        randconfig-2005-20261212    gcc-8.5.0
riscv        randconfig-2006-20261212    gcc-13.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261211    gcc-12.5.0 smatch
s390                        defconfig    clang-18
s390         randconfig-2006-20261212    gcc-9.5.0
s390         randconfig-2007-20261212    gcc-8.5.0
s390         randconfig-2200-20261211    gcc-8.5.0  smatch
s390        randconfig-r2109-20261212    gcc-15.3.0 cocci
sh                          defconfig    gcc-16.2.0
sh                dreamcast_defconfig    gcc-16.2.0
sh           randconfig-2000-20261211    gcc-15.3.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2001-20261211    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-10.5.0
sh           randconfig-2002-20261211    gcc-11.5.0
sh           randconfig-2002-20261212    gcc-12.5.0
sh           randconfig-2003-20261211    gcc-9.5.0
sh           randconfig-2003-20261212    gcc-14.4.0
sh           randconfig-2004-20261211    gcc-16.2.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2005-20261211    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-10.5.0
sh           randconfig-2006-20261212    gcc-16.2.0
sh           randconfig-2007-20261212    gcc-16.2.0
sh                  rsk7203_defconfig    gcc-16.2.0
sh              rts7751r2d1_defconfig    gcc-16.2.0
sh                  sdk7780_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-16.2.0
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261212    gcc-16.2.0
sparc        randconfig-2003-20261212    gcc-16.2.0
sparc        randconfig-2200-20261211    gcc-13.5.0 smatch
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc       randconfig-r2309-20261212    gcc-16.2.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261212    gcc-11.5.0
sparc64      randconfig-2002-20261212    gcc-13.5.0
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64     randconfig-r2106-20261212    gcc-8.5.0  cocci
sparc64     randconfig-r2108-20261212    gcc-13.5.0 cocci
sparc64     randconfig-r2110-20261212    gcc-10.5.0 cocci
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    clang-24
um           randconfig-2001-20261212    clang-17
um           randconfig-2002-20261212    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261211    gcc-14     smatch
um          randconfig-r2306-20261212    clang-18   sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2006-20261211    clang-22
x86_64       randconfig-2006-20261211    clang-23
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2007-20261211    clang-22
x86_64       randconfig-2007-20261211    clang-23
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2008-20261211    gcc-14
x86_64       randconfig-2008-20261212    gcc-14
x86_64       randconfig-2009-20261211    clang-22
x86_64       randconfig-2009-20261211    clang-23
x86_64       randconfig-2009-20261212    gcc-14
x86_64       randconfig-2010-20261211    clang-22
x86_64       randconfig-2010-20261211    clang-23
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2011-20261211    gcc-12
x86_64       randconfig-2011-20261212    gcc-14
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2103-20261212    gcc-14     cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2105-20261212    gcc-14     cocci
x86_64       randconfig-2200-20261211    gcc-14     smatch
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2300-20261212    gcc-14     sparse
x86_64       randconfig-2301-20261212    clang-23   sparse
x86_64       randconfig-2302-20261212    gcc-13     sparse
x86_64      randconfig-r2100-20261212    clang-23   cocci
xtensa       randconfig-2000-20261211    gcc-8.5.0
xtensa       randconfig-2000-20261212    gcc-14.4.0
xtensa       randconfig-2001-20261211    gcc-11.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2002-20261212    gcc-14.4.0
xtensa       randconfig-2003-20261212    gcc-16.2.0
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa                 virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

