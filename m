Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B6340800F
	for <criu@lists.linux.dev>; Tue, 21 Jul 2026 08:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.214.174
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1784621147; cv=pass; b=rHz+QYTkKG484IIS8iSerYKe6lSBMQrnDAsOe5Nv4XFJ58C7kpiOuinso4kQHL33861KBJKav28qcnusysIrMyqfGYmKaVyBocyc5gpsr1wq+r61cKWIRtqGT8VTEFWYvnU/z2MFcs2yeyUiUdLUoDz0bTu5d6YsFPPafPE5qWk=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1784621147; c=relaxed/simple;
	bh=jKrSaofWMtPqu/gABuDLDusj80Y5J9NE3HjjridGQkk=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=KgbiPZQ/SHkVQzJwRDBe8dL+X6P8I80yqN4+M2ShUbB7bSPGHB+Hd7b27oFfJlbPJb2Yt254O0H0A0HQsXGUJF/1Rv9pPnKj2L8Sf8XNTX+4mE6B5D/GKPCqxtDxFfpLvSM1UXd0uITVkGs+vIv1BKrsCDYJJk5/65AlmWokxbc=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com; spf=pass smtp.mailfrom=mihalicyn.com; dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b=Z6yswxLm; arc=pass smtp.client-ip=209.85.214.174
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.b="Z6yswxLm"
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2cc73e322dbso128896515ad.1
        for <criu@lists.linux.dev>; Tue, 21 Jul 2026 01:05:45 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1784621145; cv=none;
        d=google.com; s=arc-20260327;
        b=WF+1y2Y6FfILwL3KceDpeEWSgpZkjoXAp3KVsgJchVE04VGkJG8b+44RXyZc0vOadZ
         8C1pm4S0t5ZfSTzNfIQQpMV9LGSepAkclS7toWKnBd+ZFr/mh2niN09NT3Zeaf49DEvn
         cneZZNzEUUL+6vYoBWQaaXubV8Bvi9LIGU66dYxbfu85ioiuWh6iK9OziLrqJ3UwO+3k
         3Mm3jVn+QoAkRIKLqqzEuZmvg+vh3dDJ9/aHMWTJuHUrkrDMKG/JgthRJxE08x/YE0RZ
         zeQysFeV+HXYQVl6wXs7HDysi1NRxivpHP16acKdstltub1FQJF1p3WQsrjtxUvDpf/6
         s02A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jKrSaofWMtPqu/gABuDLDusj80Y5J9NE3HjjridGQkk=;
        fh=7ikekvsLWv0ypxjxODngFW0noBKPHONXSym+5upCKss=;
        b=geJTUvhtM5BBRsFqWlItekhOIE+Xh86pTvcR2S1y4GfY/Mj4IHZTMbyMoeBhp9Vi7Z
         XJAfSv66ws1poeuBmn7/NMBc4JCHrNwUtGxLoXUY7y9xXxhQv+K09Qcgjgc3tlxBRghV
         brLgAZr45/M73GsQnTlhTuyOIOxOqUUo42Z9DaRh8nJ4GUg0AopR4jzFWknNl4bcwi2X
         VlJ9iCJMiVHrJkxTIXRSB3M2qjIfYkwV5jTDTDB3QLSmX02+l6gOs/VtXB8kbxAOl44J
         fcLMBdGJiHKr+OQIbFs8aAyHlUkH9q1+iE5xV6ynL4CEzk+ZhcIrXZRFBPUqnsjPZSRG
         kyxw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1784621145; x=1785225945; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jKrSaofWMtPqu/gABuDLDusj80Y5J9NE3HjjridGQkk=;
        b=Z6yswxLmcdTTTw7QVQldh3gbg1oaEA+DcDGtMyykzXbqetuIlorzA1pE0iGAJyOI6w
         dOMOzvD9n+xTBKELAFn1WGF/H8qhLFPm8wakutD1XD2B3kkDafUp4Py+LTqL9/TxIa8r
         +b4ZDZZHeY/uyfEY8Y5zyay4XMQats7JkeGU0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1784621145; x=1785225945;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKrSaofWMtPqu/gABuDLDusj80Y5J9NE3HjjridGQkk=;
        b=FA18R5l8PR4Bh+j6ngn0mRMkj9jL2MIQM0EWF4wg1GEdIeB2Mbe/QLN5nvuttpapoG
         1TZo4Fl4gie0/dr3Dz5JP7ijYQknONeQsRyrkI4hH0oF+1f0bAdlagCTRka5FJ4AGl5C
         yqcozRfgKZLrxCcRR7ElzcD3xhu2dmsHNCMtRGKwKj/OhnEWgTS7PCuPNuF9DGrrn0ze
         O7DDeQlZ8R9qBRGUDeA7U/jJ4FJ+/TC3c7vSGef9zTHFxV98v/BwaXYq88HGcMu4bd8P
         rJO/cqSgQSsSQ2iiOsgiLDhmgwLZZh410uRpvPL7eiZpXZWp1vaq9hVRfTrD66UzU0Ce
         lgrw==
X-Gm-Message-State: AOJu0Yw0TSpWmQIB3kOonIGt6quS7gLtrhBuGxckY5gMLIgxhtMYiYsX
	RnRI+oWrzX9uTvla846Au8CTU1iCU/mzS68g7K2+AmEKe12ekDNMexwAjhNPHf18K0ch2mdy3z1
	bBHmgT2wHiqTOM6+OBubNPL4U00bo+8XeLzQH2oiAVTrMe6LCZjpyWuM=
X-Gm-Gg: AfdE7cnkcyZuZXgkerjDgNCoBwG1weX42hX8nDF/eaRqpOIuZPhGE1rZ69KeFF8UT+K
	72YpOt2sDBROgCaKA8vXS9+I756OlKIY7ZUG0c/0z70wAg0+LZrb9WeiysiUiH/p9gJdeR9XltV
	ekQ66seLH6Pa0iewOHJebVHDAtnGXdTWntDGnkZo5j3+47qXBs/5b0eY76KU6C9EeVv3YHW4uCd
	1Q9NkLLUW4ykJaskClHA2K9kDlBVTs1v1lFBQIKWxMMg50HVwuKspGpI83FYqlrgaoCiL9iQef3
	6HPl7H6YVxCVsi637w==
X-Received: by 2002:a05:6a21:103:b0:3c3:8315:80b7 with SMTP id
 adf61e73a8af0-3c3ad677c0dmr17751676637.9.1784621144792; Tue, 21 Jul 2026
 01:05:44 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Tue, 21 Jul 2026 10:05:32 +0200
X-Gm-Features: AUfX_mws43QNkxYMUX1BkoPzgkgfSU8bvdb9r6aqjwyJ1jXOdOVP6LwvVg2VMUE
Message-ID: <CAJqdLrrkE3pti1DPJLwGONpf7=yccESJzkhRWrvBVw4mODs9Gw@mail.gmail.com>
Subject: criu: Version 4.2.1
To: criu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

This release of CRIU (4.2.1) delivers a bunch of bugfixes we've
accumulated over the last year.

It should also simplify packaging work for downstreams, because it
also backports patches from
https://src.fedoraproject.org/rpms/criu/tree/rawhide and
https://salsa.debian.org/debian/criu/-/tree/master/debian/patches

Full changelog:
https://github.com/checkpoint-restore/criu/compare/v4.2...v4.2.1

We kindly request all distribution package maintainers to update CRIU
packages as soon as possible.

https://github.com/checkpoint-restore/criu/releases/tag/v4.2.1
