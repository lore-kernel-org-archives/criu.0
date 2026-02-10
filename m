Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DA532A3FF
	for <criu@lists.linux.dev>; Tue, 10 Feb 2026 20:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.128.174
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770755869; cv=pass; b=lZ+UZLwRJXznw+Uoi9Cxd0kbv7SATUYgCxH49O0I7FohvA2BStx0BlPrKe+FpvzI0LW/dPyugmN+SxuNUR1ZB/1NY6QoMNqUPXLCPK5sJL1uRoQCIyBFwWgpxaCjMjss76/PJDUJA1aZtzrxXtVoAb6IS5SVhVNaraw/hAlFEz0=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770755869; c=relaxed/simple;
	bh=ttYIFJDDeP7EMLnxlLPVz52qkQlsuyLNc483J3nXZV0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=D6ZOVyWBAOyJmAhl+ofEt//gF5BpVrEOEKCGtTHQvF/DWU9muvISLKfpz3RFpkyS47INnC6CvOJtOSFseOvtkhK1zfzPEptlEaorm68VUIqNncWOA/stcu9Z/6oEshh7pMCmIkyjNfWo7J0sCyKCuwvkt0gM1bIW99zY+sY+PAM=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=YcrYdagl; arc=pass smtp.client-ip=209.85.128.174
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="YcrYdagl"
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-79639c2d2b5so33832157b3.2
        for <criu@lists.linux.dev>; Tue, 10 Feb 2026 12:37:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1770755867; cv=none;
        d=google.com; s=arc-20240605;
        b=MEdbUDJYuO3rTPFH7i8epxvwjsJAZ+JBSVoKXE2RAzomQhaI+LniDg4E6NPd9Iqvrt
         NQd+RQha6uOKge88PkF5HJg6EgUG8iG/0dcweWwk56kmI0bbBX3Ri1gNu49BRh7lz7C7
         AFYTVhLWrkX/vatQFF3muPxvwSd4nonSwkSmqb2sgmjMVWbrLbyr+Azmdi8oTgI7pd0Q
         d3ZdIvKqOaEseFUY7TCslh0sbPRerHrIIe9guIiGpiu+hR3UN/g0NQcMACk4Dl5hbOyR
         By9j+9ADvfd0whs9JbZMvvpE7Ry6Aqm2CivlR7OX+8Y/x+x+vmGn+WbfLJwSQmHX31jM
         Nc2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qlZ4xyzf/Ip4fodbzXtwn4FA9xAkiKblH6NpEXTYsSQ=;
        fh=R5Dv6rq2JX7cmsgs50mci8D+KPcQ+FNPBMskeaIhGvg=;
        b=EiIzkIhbk9yTlU1xaT7Yw+1fITm1lpspZOrprED+s3CbkuRnyc14DJrkGYWhBhIOc9
         QvWsEXbuAlmzIZBC1gqAGkOKm95P1jnx0GzQX/REH9S9uzqyXYPPUxesOEVcDJMt+ASG
         n4ZQmsqnxlkdsLw7IS8iskO2I4Of/hV5/PPvn+WKfOEGNlTJ1oFtw81dy+SCYofP7keY
         oF1qnkkVyWhSzXZnTFH6mdS3XG33jHiTLDMnXkmqM0WMe9y+6RmUcPSR55x68odOWrGg
         AOLumiyuO03NRgSVZE2lQ+BZiA5vFKtxMn5g5ZUyA/QEsYU4JpmyA4+jJlL8rUYYWMJ+
         1/TA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1770755867; x=1771360667; darn=lists.linux.dev;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=qlZ4xyzf/Ip4fodbzXtwn4FA9xAkiKblH6NpEXTYsSQ=;
        b=YcrYdagl0WPKHLmBAFx1VSOWQcliUUp8DvHv1IukfNb2v5p7V7aySMVK/0Jn+kaMqK
         SSWRgJLjKDTk+q2b08gQRyBT3Y/JScUb0D7uRCa5B6mf9gdEhTaFN8zD5SqEh2ADZuwm
         kKp1oODLtgFaJh3iRRgZA3Xqg6NzwiMIeck5k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770755867; x=1771360667;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=qlZ4xyzf/Ip4fodbzXtwn4FA9xAkiKblH6NpEXTYsSQ=;
        b=Tw42kdC4cmABTHt2ORouzxoNqt23zEIOJQyOC0vP/zUiKewJ9wwEIqSA5MVm7IBz1x
         ADOifu+0g3FMvF/RshKmkSW1x3pbVfG/5n4akHYsalPEihrI9V1wPqISDfKsAL9wpMUQ
         L0FoUpAIHqUcK//iIRcsJapNhaTQ68uEJcKDwqwcAYfEw4hDKG1q1O1Z6xaEQurIf2cg
         7SjSzxzwaXuiPv5dOilqMghLAU1WxeFrrMErDgCbo/HKYnRZOsVMWiTmauP3fI+1NuRe
         RT2hvTIV4g4MJ5tXdYwLoGcgj0ACaB+d9eZahG2PxDbvraQHK0nZwJawOILZCQo3IFOD
         JJqw==
X-Forwarded-Encrypted: i=1; AJvYcCVFEMcHDz82kMAX1vt6bGk4ba7hwww9w8ngJYiWS/UaYz255jdcmWoyY+dT6YjIbQ1zN7an@lists.linux.dev
X-Gm-Message-State: AOJu0Yz3tp+v80zzyen/UzXgNvkjW8K9iIk0/8TSHEeZYNzuDt2E5n0i
	EGVboqW2WxGKS2sSEuqVZJ0ozjb0EVaskYv3+VDJ9TGyHTA4HD7FefdHSIy3RV97IjFM0RYlRB6
	YxD4UpQLKhZXModLQGQXr4Nv3kgQM1X/i1fm3aF3Yag==
X-Gm-Gg: AZuq6aId5Kx1GB2FzR2+imbn+9Ht27GCPXvRhFAYsUdSrS42No5seoX5Gp1kCDHMvx9
	LaXn//Jor5nHqO+J+jgsMRRoUq5EzqDEq6hNLOvHK/6qqsPrSWnNkXS5LyDFOxkknO7oJX2odAk
	m73ejTk4BA9519sc3lscAg1Vf3OGYLRPZjutD6SXAPncj2RH0LGDI2Gf8oGxCbym4SlyAoDrkjK
	U1hKUD0nSXiPjX6H2fqMobCAj21aCtLSGs0nSKeQTUMxC5xz8w7aP489O5bfB4p9k8FXDcs5D0g
	LBWcjv9pEBNbjiFjI4L6b6JVdsZLxbfmT4JqXFg=
X-Received: by 2002:a05:690c:c50c:b0:794:c679:1d1d with SMTP id
 00721157ae682-7965efaa2camr29027447b3.24.1770755867381; Tue, 10 Feb 2026
 12:37:47 -0800 (PST)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260209190605.1564597-1-avagin@google.com> <20260209190605.1564597-5-avagin@google.com>
In-Reply-To: <20260209190605.1564597-5-avagin@google.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Tue, 10 Feb 2026 21:37:34 +0100
X-Gm-Features: AZwV_Qh72JA-cEZtTCmkRnGPAQAW0gnIwzAXo_f1l64-sLCqrTNi2ouzycVcpIs
Message-ID: <CAJqdLrow_EEda3Gw8Q9E2VF9pWxa7COUu88fZZiP1-=Mk00DqA@mail.gmail.com>
Subject: Re: [PATCH 4/4] selftests/exec: add test for HWCAP inheritance
To: Andrei Vagin <avagin@google.com>
Cc: Kees Cook <kees@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Mike Rapoport <rppt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Chen Ridong <chenridong@huawei.com>, Christian Brauner <brauner@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Eric Biederman <ebiederm@xmission.com>, 
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, Michal Koutny <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"

Am Mo., 9. Feb. 2026 um 20:06 Uhr schrieb Andrei Vagin <avagin@google.com>:
>
> Verify that HWCAPs are correctly inherited/preserved across execve() when
> modified via prctl(PR_SET_MM_AUXV).
>
> The test performs the following steps:
> * reads the current AUXV using prctl(PR_GET_AUXV);
> * finds an HWCAP entry and toggles its most significant bit;
> * replaces the AUXV of the current process with the modified one using
>   prctl(PR_SET_MM, PR_SET_MM_AUXV);
> * executes itself to verify that the new program sees the modified HWCAP
>   value.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>

Reviewed-by: Alexander Mikhalitsyn <aleksandr.mikhalitsyn@futurfusion.io>

> ---
>  tools/testing/selftests/exec/.gitignore      |   1 +
>  tools/testing/selftests/exec/Makefile        |   1 +
>  tools/testing/selftests/exec/hwcap_inherit.c | 105 +++++++++++++++++++
>  3 files changed, 107 insertions(+)
>  create mode 100644 tools/testing/selftests/exec/hwcap_inherit.c
>
> diff --git a/tools/testing/selftests/exec/.gitignore b/tools/testing/selftests/exec/.gitignore
> index 7f3d1ae762ec..2ff245fd0ba6 100644
> --- a/tools/testing/selftests/exec/.gitignore
> +++ b/tools/testing/selftests/exec/.gitignore
> @@ -19,3 +19,4 @@ null-argv
>  xxxxxxxx*
>  pipe
>  S_I*.test
> +hwcap_inherit
> \ No newline at end of file
> diff --git a/tools/testing/selftests/exec/Makefile b/tools/testing/selftests/exec/Makefile
> index 45a3cfc435cf..e73005965e05 100644
> --- a/tools/testing/selftests/exec/Makefile
> +++ b/tools/testing/selftests/exec/Makefile
> @@ -20,6 +20,7 @@ TEST_FILES := Makefile
>  TEST_GEN_PROGS += recursion-depth
>  TEST_GEN_PROGS += null-argv
>  TEST_GEN_PROGS += check-exec
> +TEST_GEN_PROGS += hwcap_inherit
>
>  EXTRA_CLEAN := $(OUTPUT)/subdir.moved $(OUTPUT)/execveat.moved $(OUTPUT)/xxxxx*        \
>                $(OUTPUT)/S_I*.test
> diff --git a/tools/testing/selftests/exec/hwcap_inherit.c b/tools/testing/selftests/exec/hwcap_inherit.c
> new file mode 100644
> index 000000000000..1b43b2dbb1d0
> --- /dev/null
> +++ b/tools/testing/selftests/exec/hwcap_inherit.c
> @@ -0,0 +1,105 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#define _GNU_SOURCE
> +#include <sys/auxv.h>
> +#include <sys/prctl.h>
> +#include <sys/wait.h>
> +#include <linux/prctl.h>
> +#include <unistd.h>
> +#include <stdlib.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <errno.h>
> +#include <elf.h>
> +#include <linux/auxvec.h>
> +
> +#include "../kselftest.h"
> +
> +static int find_msb(unsigned long v)
> +{
> +       return sizeof(v)*8 - __builtin_clzl(v) - 1;
> +}
> +
> +int main(int argc, char *argv[])
> +{
> +       unsigned long auxv[1024], hwcap, new_hwcap, hwcap_idx;
> +       int size, hwcap_type = 0, hwcap_feature, count, status;
> +       char hwcap_str[32], hwcap_type_str[32];
> +       pid_t pid;
> +
> +       if (argc > 1 && strcmp(argv[1], "verify") == 0) {
> +               unsigned long type = strtoul(argv[2], NULL, 16);
> +               unsigned long expected = strtoul(argv[3], NULL, 16);
> +               unsigned long hwcap = getauxval(type);
> +
> +               if (hwcap != expected) {
> +                       ksft_print_msg("HWCAP mismatch: type %lx, expected %lx, got %lx\n",
> +                                       type, expected, hwcap);
> +                       return 1;
> +               }
> +               ksft_print_msg("HWCAP matched: %lx\n", hwcap);
> +               return 0;
> +       }
> +
> +       ksft_print_header();
> +       ksft_set_plan(1);
> +
> +       size = prctl(PR_GET_AUXV, auxv, sizeof(auxv), 0, 0);
> +       if (size == -1)
> +               ksft_exit_fail_perror("prctl(PR_GET_AUXV)");
> +
> +       count = size / sizeof(unsigned long);
> +
> +       /* Find the "latest" feature and try to mask it out. */
> +       for (int i = 0; i < count - 1; i += 2) {
> +               hwcap = auxv[i + 1];
> +               if (hwcap == 0)
> +                       continue;
> +               switch (auxv[i]) {
> +               case AT_HWCAP4:
> +               case AT_HWCAP3:
> +               case AT_HWCAP2:
> +               case AT_HWCAP:
> +                       hwcap_type = auxv[i];
> +                       hwcap_feature = find_msb(hwcap);
> +                       hwcap_idx = i + 1;
> +                       break;
> +               default:
> +                       continue;
> +               }
> +       }
> +       if (hwcap_type == 0)
> +               ksft_exit_skip("No features found, skipping test\n");
> +       hwcap = auxv[hwcap_idx];
> +       new_hwcap = hwcap ^ (1UL << hwcap_feature);
> +       auxv[hwcap_idx] = new_hwcap;
> +
> +       if (prctl(PR_SET_MM, PR_SET_MM_AUXV, auxv, size, 0) < 0) {
> +               if (errno == EPERM)
> +                       ksft_exit_skip("prctl(PR_SET_MM_AUXV) requires CAP_SYS_RESOURCE\n");
> +               ksft_exit_fail_perror("prctl(PR_SET_MM_AUXV)");
> +       }
> +
> +       pid = fork();
> +       if (pid < 0)
> +               ksft_exit_fail_perror("fork");
> +       if (pid == 0) {
> +               char *new_argv[] = { argv[0], "verify", hwcap_type_str, hwcap_str, NULL };
> +
> +               snprintf(hwcap_str, sizeof(hwcap_str), "%lx", new_hwcap);
> +               snprintf(hwcap_type_str, sizeof(hwcap_type_str), "%x", hwcap_type);
> +
> +               execv(argv[0], new_argv);
> +               perror("execv");
> +               exit(1);
> +       }
> +
> +       if (waitpid(pid, &status, 0) == -1)
> +               ksft_exit_fail_perror("waitpid");
> +       if (status != 0)
> +               ksft_exit_fail_msg("HWCAP inheritance failed (status %d)\n", status);
> +
> +       ksft_test_result_pass("HWCAP inheritance succeeded\n");
> +       ksft_exit_pass();
> +       return 0;
> +}
> --
> 2.53.0.239.g8d8fc8a987-goog
>
