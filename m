Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BC8606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dvcSHTJN;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOpy7iK5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SzFetAbnxdnEHjaRDnr+GSfp2aeVJH1QpRHsJcrY14w=; b=dvcSHTJNEunDAhxe9EmUUDikCR
	QJy0umOwspXa3uOD7T6xWVDEIuouhJY3tI2aK8+zA8Ip3nRw0nsSY2YgS2JkYfoXd8EwxLz31BzXF
	1LjgdSgEDy97SBUKzn7iHdgPW6z3JKxvn1prR8IkVgVNabcDKnrD2zlSABWALQRBx5f/xPzx9tdOx
	W3cpMdMv/cj9dnkLY1+pnRH0wvyfvOfUny2GqNs+mWsVx5pYPuBOi9xkd/sebXIgPbd+XSlqHWyPT
	e7YuE4aXGM2cpE7qgSErgfOAG37wjCvOKRuj1CSwWwDYMwYfkSqyLIq/Y5AkmdSxe+0vPIHPVPE0H
	ABaTSf2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWTN-00000002G4o-0I3P;
	Fri, 18 Dec 2026 11:50:05 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWTK-00000002G3X-0eeZ
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:50:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797594602; x=1829130602;
  h=date:from:to:cc:subject:message-id;
  bh=SzFetAbnxdnEHjaRDnr+GSfp2aeVJH1QpRHsJcrY14w=;
  b=kOpy7iK5uKjTc4rHyqvDxPTt5o0IXlPMwt2HXZz4i00hp1yO9NDjn6A4
   6kxspB6qkiuWwiCHTOydTbNznhIkTi0A5Of6lj7ruiMj9DlgpwXjVBIso
   iWbq8ZFwpfb6nlSNvYRePSg2RDDy/TNfTFIOKh0gmk7xqBEt4aO38fnnF
   //O+IbeUzn3GoDGijJjdQ/HWxek2eWYTOuGwO/6RTYqLwhBdf0l2i/fw3
   XcNmppBg8NUdZAQs5TlVhnqETEw2nGHw+04hV0p5TUr+4WvSMMXEkvi1J
   rQ6Ez30KO8RqTI/QLMAI42DFGcCMc1FxUYJB2xmu6rvDlR1sdIK9/sY/s
   Q==;
X-CSE-ConnectionGUID: zjGPSY0jQCWq8wDi7WzbyQ==
X-CSE-MsgGUID: uR3Q1BfES+SRDmy4n+QcsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6792116"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6792116"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:50:02 -0800
X-CSE-ConnectionGUID: gchkmiZfRRe5H3e6uohZiQ==
X-CSE-MsgGUID: sc8wQbPxTyepZwjH8FiPhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18486455"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 03:50:00 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeWTF-00000000QhD-1a2j;
	Fri, 18 Dec 2026 11:49:57 +0000
Date: Fri, 18 Dec 2026 19:49:41 +0800
From: kernel test robot <lkp@intel.com>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: ath12k@lists.infradead.org
Subject: [ath:main] BUILD SUCCESS
 79916aecb9f36c8213f7ef1024a59fb930a11839
Message-ID: <20261218194941.T2PQ3Ayx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035002_354391_3CE8544E 
X-CRM114-Status: UNSURE (   3.72  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.3 (-----)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git main
branch HEAD: 79916aecb9f36c8213f7ef1024a59fb930a11839  drm/amd/display: use include guards instead of #pragma once in Core 2 headers

elapsed time: 2034m

configs tested: 478
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    clang-17
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261217    gcc-8.5.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261217    gcc-8.5.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha       randconfig-r2102-20261218    clang-17   cocci
alpha       randconfig-r2106-20261217    gcc-11.5.0 cocci
alpha       randconfig-r2302-20261217    clang-23   sparse
alpha       randconfig-r2302-20261217    gcc-10.5.0 sparse
alpha       randconfig-r2303-20261217    clang-20   sparse
alpha       randconfig-r2306-20261217    gcc-8.5.0  sparse
alpha       randconfig-r2309-20261217    gcc-8.5.0  sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261217    gcc-11.5.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2001-20261217    gcc-11.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2002-20261217    gcc-11.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2004-20261217    gcc-11.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2006-20261217    clang-24
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261217    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2101-20261217    gcc-10.5.0 cocci
arc         randconfig-r2104-20261218    clang-17   cocci
arc         randconfig-r2106-20261217    gcc-16.2.0 cocci
arc         randconfig-r2107-20261217    gcc-8.5.0  cocci
arc         randconfig-r2110-20261217    gcc-13.5.0 cocci
arc         randconfig-r2111-20261217    clang-17   cocci
arc         randconfig-r2305-20261217    clang-20   sparse
arc                   tb10x_defconfig    clang-24
arc                vdk_hs38_defconfig    gcc-16.2.0
arc            vdk_hs38_smp_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm                  ep93xx_defconfig    clang-24
arm              jornada720_defconfig    clang-24
arm                 lpc32xx_defconfig    clang-17
arm                mvebu_v7_defconfig    clang-24
arm                 nhk8815_defconfig    clang-24
arm          randconfig-2000-20261217    clang-17
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261217    clang-17
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261217    clang-17
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261217    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm         randconfig-r2100-20261217    gcc-10.5.0 cocci
arm         randconfig-r2101-20261217    clang-24   cocci
arm         randconfig-r2105-20261217    gcc-10.5.0 cocci
arm                   sama5_defconfig    clang-24
arm                 socfpga_defconfig    clang-24
arm                 socfpga_defconfig    gcc-16.2.0
arm                 wpcm450_defconfig    clang-24
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261217    clang-17
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261217    clang-17
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2003-20261217    gcc-16.2.0
arm64        randconfig-2004-20261217    gcc-16.2.0
arm64        randconfig-2005-20261217    gcc-16.2.0
arm64        randconfig-2006-20261217    gcc-16.2.0
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64       randconfig-r2102-20261217    clang-24   cocci
arm64       randconfig-r2103-20261217    gcc-8.5.0  cocci
arm64       randconfig-r2106-20261217    gcc-14.4.0 cocci
arm64       randconfig-r2106-20261218    clang-24   cocci
arm64       randconfig-r2107-20261217    clang-17   cocci
arm64       randconfig-r2108-20261217    gcc-11.5.0 cocci
arm64       randconfig-r2108-20261218    clang-24   cocci
arm64       randconfig-r2109-20261217    clang-17   cocci
arm64       randconfig-r2300-20261217    clang-20   sparse
arm64       randconfig-r2301-20261217    clang-23   sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2001-20261217    gcc-13.5.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky        randconfig-r2109-20261218    clang-24   cocci
csky        randconfig-r2110-20261217    clang-17   cocci
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261217    gcc-13.5.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261217    gcc-13.5.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261217    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261217    clang-24   smatch
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon     randconfig-r2101-20261218    clang-17   cocci
hexagon     randconfig-r2102-20261217    gcc-10.5.0 cocci
hexagon     randconfig-r2109-20261217    gcc-14.4.0 cocci
hexagon     randconfig-r2301-20261217    clang-20   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261217    gcc-14
i386         randconfig-2001-20261217    gcc-14
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2003-20261217    gcc-14
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2006-20261217    gcc-14
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261217    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261217    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261217    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261217    gcc-14     cocci
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261217    gcc-14     cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261217    gcc-14     cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261217    gcc-14     cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261217    gcc-14     cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2302-20261217    gcc-14     sparse
i386        randconfig-r2104-20261217    clang-24   cocci
i386        randconfig-r2110-20261217    gcc-16.2.0 cocci
i386        randconfig-r2110-20261218    clang-24   cocci
i386        randconfig-r2303-20261217    gcc-10.5.0 sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261217    gcc-8.5.0
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261217    gcc-8.5.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261217    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch   randconfig-r2100-20261217    clang-24   cocci
loongarch   randconfig-r2108-20261217    gcc-8.5.0  cocci
loongarch   randconfig-r2109-20261217    gcc-16.2.0 cocci
loongarch   randconfig-r2109-20261217    gcc-8.5.0  cocci
loongarch   randconfig-r2305-20261217    clang-24   sparse
loongarch   randconfig-r2306-20261217    gcc-13     sparse
m68k                     alldefconfig    clang-24
m68k                 amcore_defconfig    gcc-16.2.0
m68k                  amiga_defconfig    clang-17
m68k                  atari_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k               m5208evb_defconfig    gcc-16.2.0
m68k                    q40_defconfig    clang-24
m68k         randconfig-2000-20261217    gcc-8.5.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k        randconfig-r2101-20261217    clang-24   cocci
m68k        randconfig-r2106-20261217    gcc-13.5.0 cocci
m68k        randconfig-r2111-20261218    clang-24   cocci
m68k        randconfig-r2300-20261217    clang-23   sparse
m68k        randconfig-r2304-20261217    clang-23   sparse
m68k        randconfig-r2304-20261217    gcc-10.5.0 sparse
m68k                   virt_defconfig    clang-17
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261217    gcc-8.5.0
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2100-20261218    clang-17   cocci
microblaze  randconfig-r2104-20261217    gcc-8.5.0  cocci
microblaze  randconfig-r2111-20261217    gcc-13.5.0 cocci
microblaze  randconfig-r2307-20261217    gcc-8.5.0  sparse
microblaze  randconfig-r2310-20261217    gcc-8.5.0  sparse
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                   ip27_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips         randconfig-2000-20261217    gcc-9.5.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261217    gcc-9.5.0
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261217    clang-24   smatch
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2103-20261218    clang-17   cocci
mips        randconfig-r2104-20261217    clang-24   cocci
mips        randconfig-r2110-20261217    gcc-14.4.0 cocci
mips        randconfig-r2307-20261217    gcc-13     sparse
mips                  rb532_defconfig    gcc-16.2.0
mips               rbtx49xx_defconfig    clang-24
nios2                     allnoconfig    clang-19
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261217    gcc-8.5.0
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2002-20261217    clang-24
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261217    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2       randconfig-r2305-20261217    clang-23   sparse
openrisc                  allnoconfig    clang-19
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261217    gcc-9.5.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261217    gcc-9.5.0
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc    randconfig-r2108-20261217    clang-17   cocci
openrisc    randconfig-r2305-20261217    gcc-10.5.0 sparse
parisc                    allnoconfig    clang-19
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2002-20261217    clang-24
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261217    clang-24
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc      randconfig-r2100-20261217    gcc-8.5.0  cocci
parisc      randconfig-r2103-20261217    gcc-10.5.0 cocci
parisc      randconfig-r2110-20261217    gcc-11.5.0 cocci
parisc      randconfig-r2111-20261217    gcc-14.4.0 cocci
parisc      randconfig-r2304-20261217    clang-24   sparse
parisc      randconfig-r2311-20261217    gcc-8.5.0  sparse
parisc64                    defconfig    clang-22
powerpc             akebono_defconfig    clang-17
powerpc                   allnoconfig    clang-19
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc          mpc885_ads_defconfig    clang-24
powerpc            mvme5100_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261217    clang-17
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261217    clang-17
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261217    clang-24
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261217    clang-24
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc     randconfig-r2102-20261217    gcc-8.5.0  cocci
powerpc     randconfig-r2103-20261217    clang-24   cocci
powerpc     randconfig-r2109-20261217    gcc-11.5.0 cocci
powerpc     randconfig-r2300-20261217    gcc-10.5.0 sparse
powerpc             stx_gp3_defconfig    clang-17
powerpc             taishan_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-24
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261217    clang-17
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261217    clang-24
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64   randconfig-r2103-20261217    clang-24   cocci
powerpc64   randconfig-r2106-20261217    clang-17   cocci
powerpc64   randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261217    gcc-13.5.0 cocci
powerpc64   randconfig-r2110-20261217    gcc-8.5.0  cocci
riscv                    alldefconfig    gcc-16.2.0
riscv                     allnoconfig    clang-19
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261217    gcc-8.5.0
riscv        randconfig-2001-20261217    gcc-8.5.0
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2004-20261217    gcc-8.5.0
riscv        randconfig-2005-20261217    gcc-8.5.0
riscv        randconfig-2006-20261217    clang-21
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2200-20261217    clang-21   smatch
riscv        randconfig-2200-20261218    clang-17   smatch
riscv       randconfig-r2107-20261217    gcc-14.4.0 cocci
s390                      allnoconfig    clang-19
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261217    gcc-8.5.0
s390         randconfig-2001-20261217    gcc-8.5.0
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2003-20261217    gcc-8.5.0
s390         randconfig-2004-20261217    gcc-8.5.0
s390         randconfig-2005-20261217    gcc-8.5.0
s390         randconfig-2006-20261217    clang-21
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2007-20261217    clang-21
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2200-20261217    gcc-10.5.0 smatch
s390         randconfig-2200-20261218    clang-17   smatch
s390        randconfig-r2105-20261217    clang-24   cocci
s390        randconfig-r2111-20261217    gcc-8.5.0  cocci
s390        randconfig-r2303-20261217    clang-24   sparse
sh                        allnoconfig    clang-19
sh                          defconfig    gcc-14
sh                    migor_defconfig    clang-24
sh           randconfig-2000-20261217    gcc-9.5.0
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261217    gcc-9.5.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2002-20261217    gcc-9.5.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2003-20261217    gcc-9.5.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261217    gcc-9.5.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2006-20261217    clang-21
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2007-20261217    clang-21
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh          randconfig-r2102-20261217    clang-24   cocci
sh          randconfig-r2108-20261217    gcc-16.2.0 cocci
sh          randconfig-r2308-20261217    gcc-13     sparse
sh              rts7751r2d1_defconfig    clang-24
sh           sh7770_generic_defconfig    gcc-16.2.0
sparc                     allnoconfig    clang-19
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261217    clang-24
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2001-20261217    clang-24
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2002-20261217    gcc-14
sparc        randconfig-2003-20261217    gcc-14
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2107-20261217    gcc-13.5.0 cocci
sparc       randconfig-r2108-20261217    gcc-14.4.0 cocci
sparc       randconfig-r2310-20261217    gcc-13     sparse
sparc               sparc32_defconfig    clang-17
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2001-20261217    clang-24
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2002-20261217    gcc-14
sparc64      randconfig-2003-20261217    gcc-14
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64     randconfig-r2105-20261217    gcc-8.5.0  cocci
sparc64     randconfig-r2108-20261217    gcc-13.5.0 cocci
sparc64     randconfig-r2111-20261217    gcc-11.5.0 cocci
sparc64     randconfig-r2301-20261217    gcc-10.5.0 sparse
sparc64     randconfig-r2302-20261217    clang-20   sparse
sparc64     randconfig-r2311-20261217    gcc-13     sparse
um                        allnoconfig    clang-19
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261217    clang-24
um           randconfig-2000-20261218    clang-22
um           randconfig-2001-20261217    clang-24
um           randconfig-2001-20261218    clang-22
um           randconfig-2002-20261217    gcc-14
um           randconfig-2003-20261217    gcc-14
um           randconfig-2200-20261217    gcc-14     smatch
um           randconfig-2200-20261218    clang-17   smatch
um          randconfig-r2100-20261217    clang-24   cocci
um          randconfig-r2101-20261217    gcc-8.5.0  cocci
um          randconfig-r2104-20261217    gcc-10.5.0 cocci
um          randconfig-r2107-20261217    gcc-11.5.0 cocci
um          randconfig-r2107-20261217    gcc-16.2.0 cocci
um          randconfig-r2107-20261218    clang-24   cocci
um          randconfig-r2300-20261217    clang-24   sparse
um          randconfig-r2301-20261217    clang-24   sparse
um          randconfig-r2302-20261217    clang-24   sparse
um          randconfig-r2309-20261217    gcc-13     sparse
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-19
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2002-20261217    clang-23
x86_64       randconfig-2003-20261217    clang-23
x86_64       randconfig-2004-20261217    clang-23
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2006-20261217    gcc-14
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261217    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261217    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261217    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261217    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2011-20261217    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2100-20261217    gcc-12     cocci
x86_64       randconfig-2101-20261217    gcc-12     cocci
x86_64       randconfig-2102-20261217    gcc-12     cocci
x86_64       randconfig-2103-20261217    gcc-12     cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261217    gcc-12     cocci
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2300-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261217    gcc-14     sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64      randconfig-r2105-20261218    clang-17   cocci
x86_64      randconfig-r2111-20261217    gcc-16.2.0 cocci
x86_64      randconfig-r2303-20261217    clang-23   sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                   alldefconfig    clang-24
xtensa                    allnoconfig    clang-19
xtensa       randconfig-2000-20261217    gcc-13.5.0
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261217    gcc-13.5.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2002-20261217    gcc-14
xtensa       randconfig-2003-20261217    gcc-14
xtensa       randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa      randconfig-r2304-20261217    clang-20   sparse
xtensa      randconfig-r2308-20261217    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

