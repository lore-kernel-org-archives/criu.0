Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4380C23DE
	for <criu@lists.linux.dev>; Tue, 29 Jul 2025 17:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.160.50
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1753810784; cv=none; b=R3mUtDv+i1YzPusUB/vK+eCZn0b3oHhuhCHvBp72O+CShdHf17lYD8bEZ5sBQapHtlZffuX1oL2cizbLtmFgcJHFX8J4wGZaMQZ8WEdnNH1x8nt1pGdLfaVcQvhD2yjHtH2DDVisi9e7izjsxpO4ivx2fegXwGOOpr7UmjcGYt8=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1753810784; c=relaxed/simple;
	bh=JkERBMOCVOk6YIQ7Ok7YlbnFXx865N1tyAm3oWYhHCU=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=rMB4wpBJ+dMlQPK89ijbGPwlpWr1jR5KEG1Tld+OQPmHimneu8SkHAfwtprKwytTLr+65xyE/VTED0zvifgw4HidfSM5wC3+zUw5ivmArgqoqVNysKzboBJmNFidnWjRXDPBMM3Z4THW4Br5RCbsnU5ZWkG8ZM93g2pNrUmepAo=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=nBZYZE/g; arc=none smtp.client-ip=209.85.160.50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="nBZYZE/g"
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-2cc89c59cc0so89841fac.0
        for <criu@lists.linux.dev>; Tue, 29 Jul 2025 10:39:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1753810781; x=1754415581; darn=lists.linux.dev;
        h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=JkERBMOCVOk6YIQ7Ok7YlbnFXx865N1tyAm3oWYhHCU=;
        b=nBZYZE/gh6WTk5+78cexW5JGYgwWCQgsAfQGV4peQ6ZnSTSnymlAb4Cl1NHWVsv/oQ
         cPuTy9DAe2c36f5hrdTaLOzNaXmL9uomN//zmrSg/zb52+sVP3bFH9ka+lfIDyNZhQQf
         pSbjRgBY/1BpSmakzSWw15DUrBJDKjD5Z9v9XkcoIjhactltFKqc1bKEdxaqiYgMaPkw
         V+1WoYgGsdn2HvwApyRRW+qG+gwCCma5fClswWifaFz02gv73uH23t7fyicrv6lYqs6v
         9/0lHCrH7ebpVp502ud4sYZZq5XnDtNWG28fB0xuo0jiPq2gdDxy8JyN4dIV5ceFWrkp
         Ikyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1753810781; x=1754415581;
        h=to:subject:message-id:date:from:mime-version:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=JkERBMOCVOk6YIQ7Ok7YlbnFXx865N1tyAm3oWYhHCU=;
        b=WomY+Q77ZNIZGjnkXERnsqp2diFkOQ09boCZFnjVCqmqPhha2TGqf47fiJ0lW7hESF
         PEt8r0sepP9cv5G9qGaDJVbFcE2q2+esbgUW6w94Ofj9y9IXSGbFmCSdTVfkS+yiy9MY
         coRIumMCaKYD3ps+HjvUjT4nRtKQWaDgt5PGPhlI1ksprULcEsqGCvjQD7BqbyFnTGW6
         e+s7euTZPMmC2iaS5fuc8i9uNOlwvT/NUf2q8y+a7JAsGJgs10uAilWxB8nL/evg4lky
         tnUSN9DVmMPgxGzmh4fF021St2kZj2KB6/Q2iVhGxCdtT/dhBZz/RrGuML/j0/a0ugg1
         vuNQ==
X-Gm-Message-State: AOJu0Yywwz3snWsOxvnmO+GgeBQ36q8DyyKVohmoHpPGy5hQN6YeJfQ6
	P2LQedRIZYkXhV1aqYPB77rG/J8KXWVio2RwrnetCrG5APBVDcW1i/6XnESwSwXE9+W54nV3qEM
	ozpO+CrwhEtMV0IXpRiVAf+XHL9UwxSh4D91g
X-Gm-Gg: ASbGncvLX7bYoIcSWsqAvrvkggIrJbiQHt/LYpZM0EVLmiIm61ebwwqOpwcHtuKCjoZ
	kfF8aKYUyfY1hNgroKYVwV5AerwI2LvhaQhxoqKHo/8GCVIY2s2khIiIAvNSCG64K8EcA46KJm+
	0gfmVWw/VruunE3QytmAdLB7cTGWPhFI+335M7KYZQxinAnMie0J8aTOiOLFgYPKrtahIe4MVCb
	sD0ewI4
X-Google-Smtp-Source: AGHT+IGXVy+8BCM+4YRex3V8VTgHokec8aLqTt/ePVtTw8StC4zOL2TnpoXE6ZZyz3NerZIiJA6lcpl19Cb8SQ7ywIk=
X-Received: by 2002:a05:6870:45a9:b0:2d9:7a9e:99ef with SMTP id
 586e51a60fabf-30766b090f8mr2990281fac.1.1753810780967; Tue, 29 Jul 2025
 10:39:40 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Andrei Vagin <avagin@gmail.com>
Date: Tue, 29 Jul 2025 10:39:28 -0700
X-Gm-Features: Ac12FXw0_cxfcElR41JYDhBke5VHYuz8eTHBVtUyYVHZTrKK3CsV3S9pE0tzki8
Message-ID: <CANaxB-yQDEuC6WJMJP6h7Aw7tWKM0kHFhtPZFYasNx_6g-Qg-w@mail.gmail.com>
Subject: criu: Version 4.1.1
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

This release of CRIU (4.1.1) addresses a critical compatibility issue
introduced in the Linux kernel and back-ported to all stable releases.

The kernel commit (12f147ddd6de "do_change_type(): refuse to operate on
unmounted/not ours mounts") addressed the security issue introduced
almost 20 years ago. Unfortunately, this change inadvertently broke the
restore functionality of mount namespaces within CRIU. Users attempting
to restore a container on updated kernels would encounter the error:
"mnt-v2: Failed to make mount 476 slave: Invalid argument."

This release contains the necessary adjustments to CRIU, allowing it to
work seamlessly with kernels incorporating this security change.

We kindly request all distribution package maintainers to update CRIU
packages as soon as possible.

https://github.com/checkpoint-restore/criu/releases/tag/v4.1.1
